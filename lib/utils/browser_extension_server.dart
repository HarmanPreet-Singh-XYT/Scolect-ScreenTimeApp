import 'dart:async';
import 'package:screentime/sections/controller/category_catalog.dart';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../sections/controller/app_data_controller.dart';
import '../sections/controller/categories_controller.dart';
import '../sections/controller/focus_mode_controller.dart';
import '../sections/controller/settings_data_controller.dart';
import 'extension_auth.dart';
import 'privacy_filters.dart';
import '../sections/controller/services/guardian_service.dart';
import 'app_profile.dart';

/// Lightweight server on port 46000 for the Scolect browser extension.
///
/// HTTP routes (unchanged for backwards compat):
///   GET  /ping   → health check + focus state summary
///   POST /usage  → ingest domain-level usage data from the extension
///   GET  /focus  → full focus state for the extension's blocker
///
/// WebSocket route:
///   GET  /ws     → upgrade to WebSocket; desktop pushes focus_state on connect
///                  and on every timer state change; extension pushes usage data
///                  every 5 s instead of polling once per minute.
class BrowserExtensionServer {
  static const int defaultPort = kDefaultBrowserServerPort;
  static const String _version = '1.0';

  static HttpServer? _server;
  static int _currentPort = defaultPort;
  static final AppDataStore _dataStore = AppDataStore();

  // Timestamp of the last successfully ingested usage push (HTTP or WS), so
  // the UI can show "last synced" / warn when the extension has gone quiet.
  static DateTime? _lastUsageSyncAt;
  static DateTime? get lastUsageSyncAt => _lastUsageSyncAt;

  // ─── WebSocket state ─────────────────────────────────────────────────────
  static final Set<WebSocket> _clients = {};
  static final Map<WebSocket, String> _clientBrowserIds = {};

  /// Browser id each socket authenticated as. Messages claiming another id
  /// are dropped. Empty when approval isn't required.
  static final Map<WebSocket, String> _wsAuthIds = {};
  static StreamSubscription<TimerUpdate>? _timerSubscription;
  static TimerState? _lastBroadcastState;
  static bool? _lastBroadcastRunning;

  static int get currentPort => _currentPort;

  /// Whether the server is currently listening.
  static bool get isRunning => _server != null;

  /// Why the last [startServer] failed, or null if it didn't.
  static String? lastBindError;

  /// Returns `true` if the server bound successfully, `false` if the port
  /// could not be bound (e.g. already in use) — callers should surface this
  /// to the user rather than letting the UI silently claim "enabled".
  static Future<bool> startServer({int port = defaultPort}) async {
    _currentPort = port;
    lastBindError = null;
    await ExtensionAuth.instance.load();
    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, _currentPort);
      debugPrint('✅ Extension server started on port $_currentPort');
      _server!.listen(_handleRequest, onError: (e) {
        debugPrint('⚠️ Extension server error: $e');
      });

      // Push focus_state to extension whenever the timer transitions state.
      // Only broadcast on actual transitions, not every second tick.
      _timerSubscription =
          PomodoroTimerService.instance.timerUpdates.listen((update) {
        final stateChanged = update.state != _lastBroadcastState;
        final runningChanged = update.isRunning != _lastBroadcastRunning;
        if (stateChanged || runningChanged) {
          _lastBroadcastState = update.state;
          _lastBroadcastRunning = update.isRunning;
          broadcastFocusState();
        }
      });
      return true;
    } catch (e) {
      debugPrint('⚠️ Extension server bind failed (port $_currentPort in use?): $e');
      lastBindError = '$e';
      _server = null;
      return false;
    }
  }

  static Future<bool> restartWithPort(int port) async {
    await dispose();
    return startServer(port: port);
  }

  static Future<void> dispose() async {
    await _timerSubscription?.cancel();
    _timerSubscription = null;
    _lastBroadcastState = null;
    _lastBroadcastRunning = null;
    _lastUsageSyncAt = null;

    for (final ws in List.of(_clients)) {
      await ws.close(WebSocketStatus.goingAway).catchError((_) {});
    }
    _clients.clear();
    _wsAuthIds.clear();

    await _server?.close(force: true);
    _server = null;
    debugPrint('🛑 Extension server closed');
  }

  // ─── Request dispatcher ──────────────────────────────────────────────────

  static Future<void> _handleRequest(HttpRequest req) async {
    final origin = req.headers.value('origin') ?? '';
    final isExtension = _isExtensionOrigin(origin);

    if (!isExtension && req.method != 'OPTIONS') {
      if (origin.isNotEmpty) {
        req.response.statusCode = HttpStatus.forbidden;
        req.response.write(jsonEncode({'error': 'Forbidden: extension-only endpoint'}));
        await req.response.close();
        return;
      }
    }

    _setCors(req.response, origin);

    if (req.method == 'OPTIONS') {
      req.response.statusCode = HttpStatus.noContent;
      await req.response.close();
      return;
    }

    try {
      final route = '${req.method} ${req.uri.path}';

      // /ping stays open as a liveness probe (and reports auth status when
      // credentials are supplied); every other route needs an approved browser.
      String? authedBrowserId;
      if (route != 'GET /ping') {
        final status = _authenticate(req);
        if (status != AuthStatus.approved) {
          await _sendAuthError(req, status);
          return;
        }
        authedBrowserId = _credentials(req).id;
      }

      switch (route) {
        case 'GET /ping':
          await _handlePing(req);
        case 'GET /ws':
          await _handleWsUpgrade(req, authedBrowserId);
        case 'POST /usage':
        case 'POST /api/browser-sync':
          await _handleUsage(req, authedBrowserId);
        case 'POST /clear-web-data':
          await _handleClearWebData(req);
        case 'GET /focus':
          await _handleFocus(req);
        default:
          await _sendJson(req.response, HttpStatus.notFound, {'error': 'Not found'});
      }
    } catch (e) {
      debugPrint('⚠️ Extension server handler error: $e');
      await _sendJson(req.response, HttpStatus.internalServerError, {'error': '$e'});
    }
  }

  // ─── Authentication ──────────────────────────────────────────────────────

  /// Browser id and token from `Authorization: Bearer` / `X-Scolect-Browser`
  /// headers, or the `browserId`/`token` query parameters (WebSocket upgrades
  /// can't set headers from a browser).
  static ({String? id, String? token}) _credentials(HttpRequest req) {
    final auth = req.headers.value(HttpHeaders.authorizationHeader);
    final bearer = (auth != null && auth.startsWith('Bearer '))
        ? auth.substring(7).trim()
        : null;
    return (
      id: req.headers.value('x-scolect-browser') ??
          req.uri.queryParameters['browserId'],
      token: bearer ?? req.uri.queryParameters['token'],
    );
  }

  static AuthStatus _authenticate(HttpRequest req) {
    final c = _credentials(req);
    return ExtensionAuth.instance.check(
      c.id,
      c.token,
      browserName: req.headers.value('x-scolect-browser-name') ??
          req.uri.queryParameters['browserName'],
    );
  }

  static Future<void> _sendAuthError(HttpRequest req, AuthStatus status) async {
    final code = status == AuthStatus.denied
        ? HttpStatus.forbidden
        : HttpStatus.unauthorized;
    await _sendJson(req.response, code, {
      'error': 'unauthorized',
      'pairing': status.name,
    });
  }

  // ─── GET /ping ───────────────────────────────────────────────────────────

  static Future<void> _handlePing(HttpRequest req) async {
    final timer = PomodoroTimerService.instance;
    final hasCreds = _credentials(req).id != null;
    await _sendJson(req.response, HttpStatus.ok, {
      'ok': true,
      'version': _version,
      'focusActive': timer.isRunning && timer.currentState != TimerState.idle,
      // Only present when credentials were sent, so the extension can show
      // "waiting for approval" without hitting a data endpoint.
      if (hasCreds) 'pairing': _authenticate(req).name,
      'authRequired': ExtensionAuth.instance.isRequired,
    });
  }

  // ─── POST /clear-web-data ────────────────────────────────────────────────

  static Future<void> _handleClearWebData(HttpRequest req) async {
    if (!GuardianService.instance.allowsLoosening) {
      GuardianService.instance.check('clear_web_data');
      await _sendJson(req.response, HttpStatus.forbidden,
          {'error': 'guardian_locked'});
      return;
    }
    await _dataStore.clearWebData();
    await _sendJson(req.response, HttpStatus.ok, {'ok': true});
  }

  // ─── GET /ws  (WebSocket upgrade) ────────────────────────────────────────

  static Future<void> _handleWsUpgrade(
      HttpRequest req, String? authedBrowserId) async {
    WebSocket ws;
    try {
      ws = await WebSocketTransformer.upgrade(req);
    } catch (e) {
      debugPrint('⚠️ WS upgrade failed: $e');
      return;
    }

    _clients.add(ws);
    if (ExtensionAuth.instance.isRequired && authedBrowserId != null) {
      _wsAuthIds[ws] = authedBrowserId;
    }
    debugPrint('🔌 WS client connected (${_clients.length} total)');

    // Immediately push current focus state so the extension is in sync.
    broadcastFocusState(target: ws);

    ws.listen(
      (data) => _handleWsMessage(ws, data),
      onDone: () {
        _clients.remove(ws);
        _clientBrowserIds.remove(ws);
        _wsAuthIds.remove(ws);
        debugPrint('🔌 WS client disconnected (${_clients.length} remaining)');
      },
      onError: (e) {
        _clients.remove(ws);
        _clientBrowserIds.remove(ws);
        _wsAuthIds.remove(ws);
        debugPrint('⚠️ WS client error: $e');
      },
      cancelOnError: true,
    );
  }

  // ─── WebSocket incoming message handler ──────────────────────────────────

  static Future<void> _handleWsMessage(WebSocket ws, dynamic data) async {
    try {
      final msg = jsonDecode(data as String) as Map<String, dynamic>;

      // An authenticated socket may only speak for its own browser.
      final authId = _wsAuthIds[ws];
      final claimed = msg['browserId'] as String?;
      if (authId != null && claimed != null && claimed != authId) {
        debugPrint('⚠️ WS message rejected: browserId does not match auth');
        return;
      }

      if (msg['type'] == 'usage') {
        final dateStr = msg['date'] as String?;
        final domains = msg['domains'] as List<dynamic>?;
        if (dateStr == null || domains == null) return;
        final date = DateTime.tryParse(dateStr);
        if (date == null) return;
        final browserId = msg['browserId'] as String?;
        final browserName = msg['browserName'] as String?;
        final displayName = msg['displayName'] as String?;
        final nameUpdatedAt = (msg['nameUpdatedAt'] as num?)?.toInt() ?? 0;
        if (browserId != null && browserId.isNotEmpty) {
          _clientBrowserIds[ws] = browserId;
        }
        await _ingestDomains(
          date,
          domains,
          browserId: browserId,
          browserName: browserName,
          displayName: displayName,
          nameUpdatedAt: nameUpdatedAt,
        );
        broadcastFocusState(target: ws);
        return;
      }

      if (msg['type'] == 'rename_browser') {
        final browserId = msg['browserId'] as String?;
        final displayName = msg['displayName'] as String? ?? '';
        final nameUpdatedAt = (msg['nameUpdatedAt'] as num?)?.toInt();
        if (browserId != null && browserId.isNotEmpty) {
          _clientBrowserIds[ws] = browserId;
          await _dataStore.renameBrowserSource(
            browserId,
            displayName,
            updatedAt: nameUpdatedAt,
          );
        }
        return;
      }

      if (msg['type'] == 'register') {
        final browserId = msg['browserId'] as String?;
        final browserName = msg['browserName'] as String? ?? 'Unknown';
        final displayName = msg['displayName'] as String?;
        final nameUpdatedAt = (msg['nameUpdatedAt'] as num?)?.toInt() ?? 0;
        if (browserId == null || browserId.isEmpty) return;
        _clientBrowserIds[ws] = browserId;
        await _dataStore.upsertBrowserSource(
          browserId,
          browserName,
          displayName: displayName,
          nameUpdatedAt: nameUpdatedAt,
        );
        final source = _dataStore.getBrowserSource(browserId);
        try {
          ws.add(jsonEncode({
            'type': 'registered',
            'browserId': browserId,
            'sourceIndex': source?.sourceIndex ?? 1,
            'displayName': source?.displayName ?? '',
            'nameUpdatedAt': source?.nameUpdatedAt ?? 0,
            'label': source?.label ?? '',
          }));
        } catch (_) {}
        broadcastFocusState(target: ws);
        return;
      }

      if (msg['type'] == 'focus_control') {
        final action = msg['action'] as String?;
        final timer = PomodoroTimerService.instance;
        switch (action) {
          case 'start':
            timer.startWorkSession();
          case 'pause':
            timer.pauseTimer();
          case 'resume':
            timer.resumeTimer();
          case 'reset':
            timer.resetTimer();
          case 'skip_forward':
            timer.navigateForward();
          case 'skip_backward':
            timer.navigateBackward();
          case 'phase_work':
            timer.resetTimer();
            timer.startWorkSession();
          case 'phase_shortBreak':
            timer.resetTimer();
            timer.startShortBreak();
          case 'phase_longBreak':
            timer.resetTimer();
            timer.startLongBreak();
        }
        // Push updated state back to all clients immediately so the popup
        // reflects the new timer state without waiting for the next tick.
        broadcastFocusState();
      }
    } catch (e) {
      debugPrint('⚠️ WS message error: $e');
    }
  }

  // ─── POST /usage ─────────────────────────────────────────────────────────

  static Future<void> _handleUsage(
      HttpRequest req, String? authedBrowserId) async {
    final body = await _readBody(req);
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      await _sendJson(req.response, HttpStatus.badRequest, {'error': 'Invalid JSON'});
      return;
    }

    final dateStr = json['date'] as String?;
    final domains = json['domains'] as List<dynamic>?;

    if (dateStr == null || domains == null) {
      await _sendJson(req.response, HttpStatus.badRequest, {'error': 'Missing date or domains'});
      return;
    }

    final date = DateTime.tryParse(dateStr);
    if (date == null) {
      await _sendJson(req.response, HttpStatus.badRequest, {'error': 'Invalid date'});
      return;
    }

    final claimedId = json['browserId'] as String?;
    if (ExtensionAuth.instance.isRequired &&
        authedBrowserId != null &&
        claimedId != null &&
        claimedId != authedBrowserId) {
      await _sendJson(req.response, HttpStatus.forbidden,
          {'error': 'browserId does not match credentials'});
      return;
    }
    final browserId = claimedId ?? authedBrowserId;
    final browserName = json['browserName'] as String?;
    final displayName = json['displayName'] as String?;
    final nameUpdatedAt = (json['nameUpdatedAt'] as num?)?.toInt() ?? 0;
    await _ingestDomains(
      date,
      domains,
      browserId: browserId,
      browserName: browserName,
      displayName: displayName,
      nameUpdatedAt: nameUpdatedAt,
    );
    final source = (browserId != null && browserId.isNotEmpty)
        ? _dataStore.getBrowserSource(browserId)
        : null;
    await _sendJson(req.response, HttpStatus.ok, {
      'ok': true,
      if (source != null) ...{
        'displayName': source.displayName,
        'nameUpdatedAt': source.nameUpdatedAt,
        'label': source.label,
      },
    });
  }

  // ─── Shared domain ingestion (used by both HTTP and WebSocket paths) ──────

  // The extension always reports a literal calendar date (no concept of the
  // desktop's configurable day-reset hour), so [reportedDate] is only used
  // to reject malformed payloads. Bucketing always uses the desktop's own
  // logical date so it agrees with how the UI reads usage back out via
  // SettingsManager().getLogicalDate() — otherwise usage synced during the
  // reset-hour window lands under a date key the UI never queries.
  //
  // [browserId] identifies which browser extension sent this payload (see
  // web/background.js getBrowserId()) — usage TIME is stored per-source
  // ('web:$domain::$browserId') so the desktop can filter/break down by
  // browser, but metadata (category/limits/tracking) stays keyed by plain
  // domain ('web:$domain') since categorization is a property of the site,
  // not of which browser visited it. Payloads without a browserId (should
  // not happen with the current extension, but kept for robustness) fall
  // back to the legacy plain-domain usage key.
  // The extension re-sends its own limits on every sync. If one of them would
  // loosen a rule on a managed device it is refused, and that must not pop up
  // the PIN prompt or fill the log every few seconds.
  static Future<void> _ingestDomains(
          DateTime reportedDate, List<dynamic> domains,
          {String? browserId,
          String? browserName,
          String? displayName,
          int nameUpdatedAt = 0}) =>
      GuardianService.runQuiet(() => _ingestDomainsImpl(reportedDate, domains,
          browserId: browserId,
          browserName: browserName,
          displayName: displayName,
          nameUpdatedAt: nameUpdatedAt));

  static Future<void> _ingestDomainsImpl(
      DateTime reportedDate, List<dynamic> domains,
      {String? browserId, String? browserName, String? displayName, int nameUpdatedAt = 0}) async {
    _lastUsageSyncAt = DateTime.now();
    final date = SettingsManager().getLogicalDate(DateTime.now());

    if (browserId != null && browserId.isNotEmpty) {
      await _dataStore.upsertBrowserSource(
        browserId,
        browserName ?? 'Unknown',
        displayName: displayName,
        nameUpdatedAt: nameUpdatedAt,
      );
    }

    // Apply the user's privacy rules before anything is recorded.
    for (final entry in PrivacyFilters.instance.filterDomainEntries(domains)) {
      final domain = entry['domain'] as String?;
      final seconds = (entry['seconds'] as num?)?.toInt() ?? 0;
      final visits = (entry['visits'] as num?)?.toInt() ?? 0;
      final siteName = entry['siteName'] as String? ?? '';

      final extLimitSecs = (entry['dailyLimitSeconds'] as num?)?.toInt();
      final extIsTracking = entry['isTracking'] as bool?;
      final extIsProductive = entry['isProductive'] as bool?;
      final extIsPrivate = entry['isPrivate'] as bool?;
      final extCategory = entry['category'] as String?;
      final extUpdatedAt = (entry['updatedAt'] as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch;

      if (domain == null || domain.isEmpty || seconds < 0) continue;

      final appName = 'web:$domain';
      final usageAppName = (browserId != null && browserId.isNotEmpty)
          ? '$appName::$browserId'
          : appName;
      final timeSpent = Duration(seconds: seconds);
      final now = DateTime.now();

      final existingUsage = _dataStore.getAppUsage(usageAppName, date);
      // The extension sends every site it has settings for, visited or not.
      // Storing those would add thousands of empty records a day.
      final shouldUpdate = existingUsage == null
          ? seconds > 0 || visits > 0
          : timeSpent > existingUsage.timeSpent;

      if (shouldUpdate) {
        final existingPeriods = existingUsage?.usagePeriods ?? [];
        final usagePeriods = existingPeriods.isNotEmpty
            ? existingPeriods
            : (seconds > 0
                ? [TimeRange(startTime: now.subtract(timeSpent), endTime: now)]
                : <TimeRange>[]);
        await _dataStore.setAppUsage(usageAppName, date, timeSpent, visits, usagePeriods);
      }

      final targetMetaKey = (browserId != null && browserId.isNotEmpty)
          ? '$appName::$browserId'
          : appName;
      final existingMeta = _dataStore.getAppMetadata(appName, sourceId: browserId);
      final isNewer = existingMeta == null || extUpdatedAt >= existingMeta.updatedAt;

      if (existingMeta == null) {
        final category = (extCategory != null && extCategory.isNotEmpty)
            ? extCategory
            : WebsiteCategories.categorizeWebsite(domain);
        await _dataStore.updateAppMetadata(
          targetMetaKey,
          category: category,
          isProductive: extIsProductive ??
              (!WebsiteCategories.isDefaultCategory(category) &&
                  CategoryCatalog.isProductive(category)),
          isTracking: extIsTracking ?? true,
          isVisible: true,
          siteName: siteName,
          dailyLimit: extLimitSecs != null
              ? Duration(seconds: extLimitSecs)
              : null,
          limitStatus: extLimitSecs != null && extLimitSecs > 0,
          isPrivate: extIsPrivate ?? false,
          updatedAt: extUpdatedAt,
        );
        // Also ensure global appName has basic categorization if not yet set
        if (targetMetaKey != appName && _dataStore.getAppMetadata(appName) == null) {
          await _dataStore.updateAppMetadata(
            appName,
            category: category,
            siteName: siteName,
            isVisible: true,
            updatedAt: extUpdatedAt,
          );
        }
      } else if (isNewer) {
        final category = (extCategory != null && extCategory.isNotEmpty)
            ? extCategory
            : existingMeta.category;
        final newCategory = WebsiteCategories.isDefaultCategory(category)
            ? WebsiteCategories.categorizeWebsite(domain)
            : category;

        final newLimit = extLimitSecs != null
            ? Duration(seconds: extLimitSecs)
            : existingMeta.dailyLimit;
        final newLimitStatus = extLimitSecs != null
            ? (extLimitSecs > 0)
            : existingMeta.limitStatus;

        await _dataStore.updateAppMetadata(
          targetMetaKey,
          category: newCategory,
          siteName: siteName.isNotEmpty ? siteName : existingMeta.siteName,
          dailyLimit: newLimit,
          limitStatus: newLimitStatus,
          isTracking: extIsTracking ?? existingMeta.isTracking,
          isProductive: extIsProductive ?? existingMeta.isProductive,
          isPrivate: extIsPrivate ?? existingMeta.isPrivate,
          updatedAt: extUpdatedAt,
        );

        // Also update global entry if targetMetaKey is scoped
        if (targetMetaKey != appName) {
          final globalMeta = _dataStore.getAppMetadata(appName);
          if (globalMeta == null || extUpdatedAt >= globalMeta.updatedAt) {
            await _dataStore.updateAppMetadata(
              appName,
              category: newCategory,
              siteName: siteName.isNotEmpty ? siteName : (globalMeta?.siteName ?? ''),
              dailyLimit: newLimit,
              limitStatus: newLimitStatus,
              isTracking: extIsTracking ?? (globalMeta?.isTracking ?? true),
              isProductive: extIsProductive ?? (globalMeta?.isProductive ?? false),
              isPrivate: extIsPrivate ?? (globalMeta?.isPrivate ?? false),
              updatedAt: extUpdatedAt,
            );
          }
        }
      }
    }
  }

  // ─── GET /focus ──────────────────────────────────────────────────────────

  static Future<void> _handleFocus(HttpRequest req) async {
    final payload = Map<String, dynamic>.from(_buildFocusStatePayload())
      ..remove('type');
    await _sendJson(req.response, HttpStatus.ok, payload);
  }

  // ─── Focus state builder (shared by HTTP and WS push) ────────────────────

  static Map<String, dynamic> _buildFocusStatePayload({String? browserId}) {
    final timer = PomodoroTimerService.instance;
    final isActive = timer.isRunning && timer.currentState != TimerState.idle;

    String? sessionLabel;
    int? endTimeEpochMs;

    if (isActive) {
      sessionLabel = switch (timer.currentState) {
        TimerState.work       => 'Work Session',
        TimerState.shortBreak => 'Short Break',
        TimerState.longBreak  => 'Long Break',
        TimerState.idle       => null,
      };
      endTimeEpochMs =
          DateTime.now().millisecondsSinceEpoch + (timer.secondsRemaining * 1000);
    }

    final startOfDay = SettingsManager().getLogicalDate(DateTime.now());
    final blockedDomains = <String>[];
    final domainLimits = <String, Map<String, dynamic>>{};
    final processedDomains = <String>{};

    for (final appName in _dataStore.allAppNames) {
      if (!appName.startsWith('web:')) continue;
      final raw = appName.replaceFirst('web:', '');
      final domain = raw.contains('::') ? raw.substring(0, raw.indexOf('::')) : raw;
      if (!processedDomains.add(domain)) continue;

      final meta = _dataStore.getAppMetadata('web:$domain', sourceId: browserId);
      if (meta == null) continue;

      domainLimits[domain] = {
        'dailyLimitSeconds': meta.dailyLimit.inSeconds,
        'isTracking':        meta.isTracking,
        'isProductive':      meta.isProductive,
        'category':          meta.category,
        'siteName':          meta.siteName,
        'updatedAt':         meta.updatedAt,
      };

      if (meta.dailyLimit == Duration.zero) continue;
      // Scoped or global limit evaluation
      final record = _dataStore.getWebsiteUsage('web:$domain', startOfDay, sourceId: browserId);
      if (record != null && record.timeSpent >= meta.dailyLimit) {
        blockedDomains.add(domain);
      }
    }

    return {
      'type': 'focus_state',
      'active': isActive,
      'blockedDomains': blockedDomains,
      'allowedDomains': <String>[],
      'endTimeEpochMs': endTimeEpochMs,
      'sessionLabel': sessionLabel,
      'domainLimits': domainLimits,
      'resetHour': (SettingsManager().getSetting('tracking.resetHour') as num?)?.toInt() ?? 0,
    };
  }

  // ─── Broadcast focus state to WS clients ─────────────────────────────────

  static void broadcastFocusState({WebSocket? target}) {
    if (target == null && _clients.isEmpty) return;
    if (target != null) {
      final browserId = _clientBrowserIds[target];
      final payload = jsonEncode(_buildFocusStatePayload(browserId: browserId));
      try {
        target.add(payload);
      } catch (e) {
        debugPrint('⚠️ WS send error: $e');
      }
      return;
    }
    for (final ws in List.of(_clients)) {
      try {
        final browserId = _clientBrowserIds[ws];
        final payload = jsonEncode(_buildFocusStatePayload(browserId: browserId));
        ws.add(payload);
      } catch (e) {
        debugPrint('⚠️ WS send error: $e');
      }
    }
  }

  // ─── Broadcast browser ping to locate/identify a profile ─────────────────

  static void pingBrowser(String browserId) {
    final source = _dataStore.getBrowserSource(browserId);
    final label = (source != null && source.displayName.isNotEmpty)
        ? source.displayName
        : (source?.label ?? 'Browser');
    final payload = jsonEncode({
      'type': 'ping_browser',
      'browserId': browserId,
      'displayName': label,
    });
    for (final ws in List.of(_clients)) {
      try {
        ws.add(payload);
      } catch (e) {
        debugPrint('⚠️ WS ping error: $e');
      }
    }
  }

  // ─── Broadcast rename to connected extensions ────────────────────────────

  static void broadcastBrowserRenamed(
    String browserId,
    String displayName, {
    int? nameUpdatedAt,
  }) {
    final source = _dataStore.getBrowserSource(browserId);
    final timestamp = nameUpdatedAt ??
        source?.nameUpdatedAt ??
        DateTime.now().millisecondsSinceEpoch;
    final payload = jsonEncode({
      'type': 'browser_renamed',
      'browserId': browserId,
      'displayName': displayName,
      'nameUpdatedAt': timestamp,
    });
    for (final ws in List.of(_clients)) {
      try {
        ws.add(payload);
      } catch (e) {
        debugPrint('⚠️ WS rename broadcast error: $e');
      }
    }
  }

  static bool _isExtensionOrigin(String origin) {
    return origin.startsWith('chrome-extension://') ||
        origin.startsWith('moz-extension://') ||
        origin.startsWith('safari-web-extension://');
  }

  static void _setCors(HttpResponse response, [String origin = '']) {
    final allowedOrigin = _isExtensionOrigin(origin) ? origin : 'null';
    response.headers
      ..add('Access-Control-Allow-Origin', allowedOrigin)
      ..add('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
      ..add('Access-Control-Allow-Headers',
          'Content-Type, Authorization, X-Scolect-Browser, X-Scolect-Browser-Name')
      ..add('Vary', 'Origin');
  }

  static Future<String> _readBody(HttpRequest req) async {
    final bytes = await req.fold<List<int>>([], (a, b) => [...a, ...b]);
    return utf8.decode(bytes);
  }

  static Future<void> _sendJson(
    HttpResponse response,
    int statusCode,
    Map<String, dynamic> body,
  ) async {
    response
      ..statusCode = statusCode
      ..headers.contentType = ContentType.json;
    response.write(jsonEncode(body));
    await response.close();
  }
}
