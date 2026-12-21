// background_app_tracker.dart
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/controller/services/guardian_schedule.dart';
import 'dart:async';
import 'package:screentime/sections/controller/category_catalog.dart';
import 'package:screentime/utils/category_visibility.dart';
import 'package:screentime/utils/category_limits.dart';
import 'package:screentime/utils/platform_utils.dart';
import 'dart:ui' as ui;
import 'package:screentime/utils/screenstate_wrapper.dart';
import 'package:screentime/foreground_window_plugin.dart';
import 'package:screentime/sections/controller/notification_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:window_focus/window_focus.dart';
import 'app_data_controller.dart';
import 'services/app_blocking_service.dart';
import 'categories_controller.dart';
import 'data_controllers/alerts_limits_data_controller.dart';
import 'package:screentime/utils/category_rules.dart';
import 'package:screentime/utils/privacy_filters.dart';

enum TrackingMode {
  polling,
  precise,
}

class BackgroundAppTracker {
  // ============================================================
  // SINGLETON
  // ============================================================
  static final BackgroundAppTracker _instance =
      BackgroundAppTracker._internal();
  factory BackgroundAppTracker() => _instance;
  BackgroundAppTracker._internal();

  // ============================================================
  // CONTROLLERS
  // ============================================================
  final NotificationController _notificationController =
      NotificationController();

  // ============================================================
  // STATE
  // ============================================================
  TrackingMode _trackingMode = TrackingMode.precise;
  bool _isTracking = false;
  bool _isUserActive = true;
  AppLocalizations? _localizations;
  String _currentLocale = 'en';
  AppDataStore? _appDataStore;

  final StreamController<String> _appUpdateController =
      StreamController<String>.broadcast();
  Stream<String> get appUpdates => _appUpdateController.stream;

  // ============================================================
  // SCREEN STATE — three independent flags
  // ALL must be false for tracking to be active.
  // ============================================================
  bool _systemAsleep = false;
  bool _screenOff = false;
  bool _locked = false;

  // Window-title sampling (opt-in). _currentRawAppId is the pre-filter id of
  // the focused app so a freshly sampled title is only attributed to it.
  String _currentTitle = '';
  String _currentRawAppId = '';

  // Debounce timers for resume events — macOS fires spurious unlock/awaked
  // before screenOff/locked, so we delay acting on them briefly.
  Timer? _unlockDebounce;
  Timer? _awakedDebounce;

  bool get _screenStateAllowsTracking =>
      !_systemAsleep && !_screenOff && !_locked;

  // Called by the DesktopScreenState listener
  void _onScreenStateEvent(String event) {
    debugPrint('🖥️ Screen state: $event');

    // Debounce resume events — macOS emits:
    //   locked → unlocked → screenOff → locked → unlocked (real)
    // The spurious unlocked/awaked in the middle must be ignored.
    if (event == 'unlocked') {
      _unlockDebounce?.cancel();
      _unlockDebounce = Timer(const Duration(milliseconds: 500), () {
        _applyScreenStateEvent('unlocked');
      });
      return;
    }

    if (event == 'awaked') {
      _awakedDebounce?.cancel();
      _awakedDebounce = Timer(const Duration(milliseconds: 500), () {
        _applyScreenStateEvent('awaked');
      });
      return;
    }

    // For immediate pause events, cancel any pending resume debounces
    // so a spurious unlock doesn't fire after we've already locked again.
    if (event == 'locked' || event == 'screenOff' || event == 'sleep') {
      _unlockDebounce?.cancel();
      _unlockDebounce = null;
      _awakedDebounce?.cancel();
      _awakedDebounce = null;
    }

    _applyScreenStateEvent(event);
  }

  void _applyScreenStateEvent(String event) {
    final wasAllowed = _screenStateAllowsTracking;

    // For PAUSE events: save BEFORE flipping the flag.
    // If we flip first, _screenStateAllowsTracking becomes false and
    // _saveCurrentAppTime would skip the save — losing elapsed time.
    if ((event == 'sleep' || event == 'screenOff' || event == 'locked') &&
        wasAllowed) {
      if (_trackingMode == TrackingMode.precise) {
        _commitCurrentAppTime();
      }
    }

    // Flip the flag
    switch (event) {
      case 'sleep':
        _systemAsleep = true;
        break;
      case 'screenOff':
        _screenOff = true;
        break;
      case 'locked':
        _locked = true;
        break;
      // Any resume event clears ALL flags — handles macOS quirks where
      // screenOn is never sent after lock-wake, or awaked skips screenOn etc.
      case 'awaked':
      case 'screenOn':
      case 'unlocked':
        _systemAsleep = false;
        _screenOff = false;
        _locked = false;
        break;
    }

    // For RESUME events: reset start time so sleep/off/lock duration
    // is never counted as app usage
    if (!wasAllowed && _screenStateAllowsTracking) {
      debugPrint('▶️ Resuming tracking');
      if (_trackingMode == TrackingMode.precise) {
        _currentAppStartTime = DateTime.now();
      }
    }

    debugPrint(
        '   flags → asleep=$_systemAsleep off=$_screenOff locked=$_locked allows=$_screenStateAllowsTracking');
  }

  // ============================================================
  // WINDOW FOCUS PLUGIN
  // ============================================================
  WindowFocus? _windowFocusPlugin;

  // ============================================================
  // POLLING STATE
  // ============================================================
  Timer? _pollingTimer;

  // ============================================================
  // PRECISE MODE STATE
  // ============================================================
  // _currentApp is the stable appId (bundle identifier on macOS, executable
  // path on Windows) used as the tracking/storage key. _currentProgramName
  // is the parallel human-readable label — resolved separately since the
  // OS-reported display name is not guaranteed stable across launches (see
  // the appId migration in app_data_controller.dart).
  String _currentApp = '';
  String _currentProgramName = '';
  DateTime _currentAppStartTime = DateTime.now();
  Timer? _selfTrackingHeartbeat;
  Timer? _universalHeartbeat;

  // Synthetic, fixed identity key for Scolect's own window — not a real
  // bundle ID/exe path, just a stable sentinel used for internal comparisons.
  // Detection of "this is our own window" still happens via a title match
  // (see the "screentime" check in _handleFocusChange/_executePollingTracking).
  static const String _selfAppId = 'Scolect - Track Screen Time & App Usage';

  final Map<String, AppMetadata> _metadataCache = {};
  bool _metadataCacheLoaded = false;

  // ============================================================
  // GETTERS
  // ============================================================
  TrackingMode get trackingMode => _trackingMode;
  bool get isTracking => _isTracking;
  bool get isUserActive => _isUserActive;

  /// The foreground app or window changing, as the tracker hears it. Reused by
  /// the tray popup so it needs no watcher of its own.
  Stream<AppWindowDto>? get focusChanges => _windowFocusPlugin?.onFocusChanged;

  // ============================================================
  // INITIALIZATION
  // ============================================================
  Future<void> initializeTracking({String? locale}) async {
    try {
      _currentLocale =
          locale ?? SettingsManager().getSetting("language.selected") ?? 'en';
      await _loadLocalizations(_currentLocale);

      String modeString =
          SettingsManager().getSetting("tracking.mode") ?? 'polling';
      _trackingMode =
          modeString == 'precise' ? TrackingMode.precise : TrackingMode.polling;

      debugPrint('═══════════════════════════════════════════════════════');
      debugPrint('🚀 INITIALIZING BACKGROUND APP TRACKER');
      debugPrint('   Locale: $_currentLocale | Mode: ${_trackingMode.name}');
      debugPrint('═══════════════════════════════════════════════════════');

      await _initializeAppDataStore();
      await _loadMetadataCache();
      // The cache holds metadata with the category overlay applied, so it
      // must be rebuilt whenever a category's visibility changes.
      CategoryVisibilities.instance.addListener(refreshMetadataCache);
      await _initializeWindowFocusPlugin();

      // Wire up screen state listener BEFORE starting tracking
      DesktopScreenState.instance.isActive.addListener(_onScreenStateChanged);
      debugPrint('✅ ScreenState listener attached');

      if (_trackingMode == TrackingMode.polling) {
        await _startPollingMode();
      } else {
        await _startPreciseMode();
        // _handleFocusChange only fires on FUTURE focus-change events — it
        // never runs for whatever's already focused when tracking (re)starts.
        // Without this, restarting the app while sitting in an already-over-
        // limit app (with no subsequent app switch) leaves _currentApp empty
        // forever, so the heartbeat never gets a foothold and blocking never
        // re-arms until the user happens to switch apps at least once. The
        // dto's fields are placeholders — _handleFocusChange re-queries the
        // real foreground window itself; they only need to dodge its two
        // early-return guards (empty title / explorer.exe "Program Manager").
        _handleFocusChange(AppWindowDto(appName: '', windowTitle: 'startup-sync'));
      }

      _isTracking = true;

      debugPrint(
          '✅ BACKGROUND TRACKER INITIALIZED — mode: ${_trackingMode.name}');
    } catch (e) {
      debugPrint('❌ Tracking initialization error: $e');
    }
  }

  void _onScreenStateChanged() {
    final state = DesktopScreenState.instance.isActive.value;
    _onScreenStateEvent(state.name); // .name gives the enum string e.g. 'sleep'
  }

  // ============================================================
  // APP DATA STORE
  // ============================================================
  Future<void> _initializeAppDataStore() async {
    if (_appDataStore == null) {
      _appDataStore = AppDataStore();
      await _appDataStore!.init();
      debugPrint('✅ AppDataStore initialized');
      await _applyCategoryCatalog();
    }
  }

  /// Sites can also carry the extension's own placeholders ('Browser', 'Web').
  static bool _isPlaceholderCategory(String category, bool isSite) =>
      category == 'Uncategorized' ||
      (isSite && (category == 'Browser' || category == 'Web'));

  /// Once per bundled catalog version, gives apps and sites that were
  /// stored as "Uncategorized" the catalog's category. Apps already categorized (by the
  /// user, a custom rule, or an earlier pass) are never touched.
  Future<void> _applyCategoryCatalog() async {
    const key = 'migrations.categoryCatalogVersion';
    final store = _appDataStore;
    if (store == null || !CategoryCatalog.isLoaded) return;
    try {
      final done = (SettingsManager().getSetting(key) as num?)?.toInt() ?? 0;
      if (done >= CategoryCatalog.dataVersion) return;

      var changed = 0;
      for (final id in store.allAppNames) {
        final isSite = id.startsWith('web:');
        final meta = store.getAppMetadata(id);
        if (meta == null || !_isPlaceholderCategory(meta.category, isSite)) {
          continue;
        }

        // Sites are keyed 'web:domain' or 'web:domain::browserId'.
        final String? category = isSite
            ? CategoryCatalog.categoryForDomain(
                id.substring(4).split('::').first)
            : CategoryCatalog.categoryForApp(store.displayNameFor(id),
                appId: id);
        if (category == null) continue;

        await store.updateAppMetadata(id,
            category: category,
            // "Uncategorized" is stored unproductive by default; only move it
            // to productive, never the other way round.
            isProductive:
                !meta.isProductive && CategoryCatalog.isProductive(category)
                    ? true
                    : null);
        changed++;
      }
      SettingsManager().updateSetting(key, CategoryCatalog.dataVersion);
      debugPrint('🏷️ Category catalog applied to $changed apps');
    } catch (e) {
      debugPrint('❌ category catalog migration failed: $e');
    }
  }

  // ============================================================
  // METADATA CACHE
  // ============================================================
  Future<void> _loadMetadataCache() async {
    if (_appDataStore == null) return;
    try {
      final allApps = _appDataStore!.allAppNames;
      for (final appName in allApps) {
        final metadata = _appDataStore!.getAppMetadata(appName);
        if (metadata != null) _metadataCache[appName] = metadata;
      }
      _metadataCacheLoaded = true;
      debugPrint('✅ Metadata cache loaded: ${_metadataCache.length} apps');
    } catch (e) {
      debugPrint('❌ Error loading metadata cache: $e');
    }
  }

  // ============================================================
  // WINDOW FOCUS PLUGIN
  // ============================================================
  Future<void> _initializeWindowFocusPlugin() async {
    bool idleDetectionEnabled =
        SettingsManager().getSetting("tracking.idleDetection") ?? true;
    int idleTimeoutSeconds =
        SettingsManager().getSetting("tracking.idleTimeout") ?? 60;
    bool monitorAudio =
        SettingsManager().getSetting("tracking.monitorAudio") ?? false;
    bool monitorControllers =
        SettingsManager().getSetting("tracking.monitorControllers") ?? false;
    bool monitorHIDDevices =
        SettingsManager().getSetting("tracking.monitorHIDDevices") ?? false;
    bool monitorKeyboard =
        SettingsManager().getSetting("tracking.monitorKeyboard") ??
            !PlatformUtils.isMacOS;
    double audioThreshold =
        SettingsManager().getSetting("tracking.audioThreshold") ?? 0.001;

    _windowFocusPlugin = WindowFocus(
      debug: false,
      duration: Duration(seconds: idleTimeoutSeconds),
      monitorAudio: monitorAudio,
      monitorControllers: monitorControllers,
      monitorHIDDevices: monitorHIDDevices,
      audioThreshold: audioThreshold,
      monitorKeyboard: monitorKeyboard,
    );

    _windowFocusPlugin!.addFocusChangeListener(_handleFocusChange);

    if (idleDetectionEnabled) {
      _windowFocusPlugin!.addUserActiveListener(_handleUserActivityChange);
    } else {
      _isUserActive = true;
    }

    debugPrint('✅ WindowFocus plugin initialized');
  }

  // ============================================================
  // MODE SWITCHING
  // ============================================================
  Future<void> setTrackingMode(TrackingMode mode) async {
    if (_trackingMode == mode) return;
    if (!GuardianService.instance.permitSettingChange('tracking.mode')) return;

    debugPrint('🔄 Switching mode: ${_trackingMode.name} → ${mode.name}');

    await _stopCurrentMode();
    _trackingMode = mode;
    SettingsManager().updateSetting("tracking.mode", mode.name);

    if (mode == TrackingMode.polling) {
      await _startPollingMode();
    } else {
      await _startPreciseMode();
    }
  }

  Future<void> _stopCurrentMode() async {
    if (_trackingMode == TrackingMode.polling) {
      _pollingTimer?.cancel();
      _pollingTimer = null;
    } else {
      _saveCurrentAppTime();
      _stopSelfTrackingHeartbeat();
      _stopUniversalHeartbeat();
      _currentApp = '';
      _currentProgramName = '';
      _currentAppStartTime = DateTime.now();
    }
  }

  // ============================================================
  // POLLING MODE
  // ============================================================
  Future<void> _startPollingMode() async {
    _pollingTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _executePollingTracking(),
    );
    _executePollingTracking();
    debugPrint('✅ Polling mode started');
  }

  Future<void> _executePollingTracking() async {
    try {
      if (!_screenStateAllowsTracking) {
        debugPrint('⏸️ Polling skipped: screen inactive');
        return;
      }

      bool idleDetectionEnabled =
          SettingsManager().getSetting("tracking.idleDetection") ?? true;
      if (idleDetectionEnabled && !_isUserActive) return;

      final Map<String, dynamic>? currentAppInfo =
          await _getCurrentActiveAppInfo();
      if (currentAppInfo == null) return;

      String appTitle = currentAppInfo['title'] ?? '';
      String appId = currentAppInfo['appId'] ?? '';

      if (appTitle.contains("Windows Explorer")) {
        appTitle = "";
        appId = "";
      }
      if (appTitle == "Productive ScreenTime" || appTitle == "screentime") {
        return;
      }
      if (appTitle == "loginwindow" || appTitle == "LockApp") return;
      if (appId.isEmpty || appId.toLowerCase() == 'unknown') appId = appTitle;

      final filtered = PrivacyFilters.instance.applyToApp(appId, appTitle);
      if (filtered.excluded) return;
      // Titles are never recorded for a redacted app.
      final redacted = filtered.name != appId;
      appId = filtered.name;
      appTitle = filtered.name;

      AppMetadata? metadata = await _getOrCreateMetadata(appId, appTitle);

      if (metadata != null && metadata.isTracking && metadata.isVisible) {
        final now = DateTime.now();
        final startTime = now.subtract(const Duration(minutes: 1));
        await _appDataStore?.recordAppUsage(
          appId,
          SettingsManager().getLogicalDate(now),
          const Duration(minutes: 1),
          1,
          [TimeRange(startTime: startTime, endTime: now)],
          titleSeconds: redacted || !_titleTrackingEnabled
              ? null
              : _storableTitleSample(
                  currentAppInfo['windowTitle'] as String? ?? '', 60),
        );
        debugPrint('📊 Polling: $appTitle ($appId) (+1 min)');
      }

      _notificationController.checkAndSendNotifications();
      _appUpdateController.add(appId);
    } catch (e) {
      debugPrint('❌ Polling error: $e');
    }
  }

  Future<void> reanchorTracking() async {
    if (!_isTracking) return;
    await Future.delayed(const Duration(seconds: 2));

    if (_trackingMode == TrackingMode.precise) {
      _currentAppStartTime = DateTime.now();
      if (_currentApp.isNotEmpty) {
        await _getOrCreateMetadata(_currentApp, _currentProgramName);
        final now = DateTime.now();
        await _appDataStore?.recordAppUsage(
            _currentApp, SettingsManager().getLogicalDate(now), Duration.zero, 1, []);
        debugPrint('✅ Re-anchored: $_currentApp');
      }
    } else {
      await _executePollingTracking();
    }
    _appUpdateController.add(_currentApp);
  }

  // ============================================================
  // PRECISE MODE
  // ============================================================
  Future<void> _startPreciseMode() async {
    if (!_metadataCacheLoaded) await _loadMetadataCache();
    _startUniversalHeartbeat();
    debugPrint('✅ Precise mode started');
  }

  void _startSelfTrackingHeartbeat() {
    _selfTrackingHeartbeat?.cancel();
    _selfTrackingHeartbeat = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _heartbeatSelfApp(),
    );
  }

  void _stopSelfTrackingHeartbeat() {
    _selfTrackingHeartbeat?.cancel();
    _selfTrackingHeartbeat = null;
  }

  void _startUniversalHeartbeat() {
    _universalHeartbeat?.cancel();
    _universalHeartbeat = Timer.periodic(
      const Duration(seconds: 60),
      (_) => _heartbeatCurrentApp(),
    );
  }

  void _stopUniversalHeartbeat() {
    _universalHeartbeat?.cancel();
    _universalHeartbeat = null;
  }

  Future<void> _heartbeatCurrentApp() async {
    if (!_isTracking) return;
    if (_currentApp.isEmpty || _currentApp == _selfAppId) return;
    if (!_screenStateAllowsTracking) return;

    final metadata = _appDataStore?.getAppMetadata(_currentApp);
    if (metadata != null && (!metadata.isTracking || !metadata.isVisible)) {
      return;
    }

    bool idleDetectionEnabled =
        SettingsManager().getSetting("tracking.idleDetection") ?? true;
    final isActive = !idleDetectionEnabled || _isUserActive;

    // Only accrue usage while active — don't count AFK time. But the limit
    // check below must run regardless of idle state: usage recorded while
    // the user WAS active can already be over the limit, and blocking must
    // not silently stop firing just because they've since paused moving the
    // mouse/typing (previously this whole function returned early once idle,
    // so a heartbeat-only trigger — no app switch — could never fire again
    // once the user reached their limit and then sat still).
    if (isActive) {
      final now = DateTime.now();
      final elapsed = now.difference(_currentAppStartTime);
      if (elapsed.inSeconds > 0) {
        await _refreshCurrentTitle();
        await _appDataStore?.recordAppUsage(
          _currentApp,
          SettingsManager().getLogicalDate(now),
          elapsed,
          0,
          [TimeRange(startTime: _currentAppStartTime, endTime: now)],
          titleSeconds: _titleSample(elapsed.inSeconds),
        );
        _currentAppStartTime = now;
        debugPrint('💓 Heartbeat: $_currentApp (+${elapsed.inSeconds}s)');
      }
    }

    // Check if the app has crossed its daily limit. Only fires when blocking
    // is enabled — skips the overhead otherwise.
    if (AppBlockingService().behavior != BlockingBehavior.none &&
        metadata != null &&
        metadata.limitStatus &&
        metadata.dailyLimit > Duration.zero) {
      final today = SettingsManager().getLogicalDate(DateTime.now());
      final usage = _appDataStore?.getAppUsage(_currentApp, today);
      final used = usage?.timeSpent ?? Duration.zero;
      if (used >= metadata.dailyLimit) {
        try {
          final info = await ForegroundWindowPlugin.getForegroundWindowInfo();
          AppBlockingService().onLimitedAppFocused(
            appId: _currentApp,
            displayName: _appDataStore?.displayNameFor(_currentApp) ??
                _currentProgramName,
            pid: info.processId,
            usedTime: used,
            limitTime: metadata.dailyLimit,
          );
        } catch (_) {}
      }
    }

    // Category limits with a blocking action.
    if (CategoryLimits.instance.hasBlockingLimits) {
      try {
        final info = await ForegroundWindowPlugin.getForegroundWindowInfo();
        _checkCategoryLimitBlock(
            _currentApp,
            _appDataStore?.displayNameFor(_currentApp) ?? _currentProgramName,
            info.processId);
      } catch (_) {}
    }

    // Guardian downtime (bedtime / school hours): everything except the
    // allowed apps is blocked while a window is active.
    if (GuardianService.instance.isManaged &&
        _currentApp != _selfAppId &&
        GuardianDowntime.instance.enabled) {
      final name =
          _appDataStore?.displayNameFor(_currentApp) ?? _currentProgramName;
      if (GuardianDowntime.instance.blocks(_currentApp, name)) {
        try {
          final info = await ForegroundWindowPlugin.getForegroundWindowInfo();
          AppBlockingService().onLimitedAppFocused(
            appId: _currentApp,
            displayName: name,
            pid: info.processId,
            usedTime: const Duration(seconds: 1),
            limitTime: Duration.zero,
          );
        } catch (_) {}
      }
    }

    // Check if the overall (all-apps) daily limit has been exceeded. Blocks
    // whichever app is currently focused, same as a per-app limit would.
    if (AppBlockingService().behavior != BlockingBehavior.none) {
      final screenTimeController = ScreenTimeDataController();
      if (screenTimeController.isOverallLimitReached) {
        try {
          final info = await ForegroundWindowPlugin.getForegroundWindowInfo();
          AppBlockingService().onLimitedAppFocused(
            appId: _currentApp,
            displayName: _appDataStore?.displayNameFor(_currentApp) ??
                _currentProgramName,
            pid: info.processId,
            usedTime: screenTimeController.getOverallUsage(),
            limitTime: screenTimeController.overallLimit,
          );
        } catch (_) {}
      }
    }
  }

  /// Fires the blocking overlay when [appId]'s category has a blocking limit
  /// that is already reached. Independent of the global blocking behavior:
  /// the limit's own action (soft/hard) decides.
  void _checkCategoryLimitBlock(String appId, String displayName, int pid) {
    final store = _appDataStore;
    if (store == null || appId == _selfAppId) return;
    final limits = CategoryLimits.instance;
    if (!limits.hasBlockingLimits) return;
    final day = SettingsManager().getLogicalDate(DateTime.now());
    final status = limits.blockingStatusFor(store, appId, day);
    if (status == null) return;
    AppBlockingService().onLimitedAppFocused(
      appId: appId,
      displayName: displayName,
      pid: pid,
      usedTime: status.used,
      limitTime: status.limit.limit,
      behaviorOverride: status.limit.action == CategoryLimitAction.hard
          ? BlockingBehavior.hard
          : BlockingBehavior.soft,
    );
  }

  void _heartbeatSelfApp() {
    if (!_isTracking || _currentApp != _selfAppId) return;
    if (!_screenStateAllowsTracking) return;

    bool idleDetectionEnabled =
        SettingsManager().getSetting("tracking.idleDetection") ?? true;
    if (idleDetectionEnabled && !_isUserActive) return;

    final metadata = _appDataStore?.getAppMetadata(_currentApp);
    if (metadata != null && (!metadata.isTracking || !metadata.isVisible)) {
      return;
    }

    final now = DateTime.now();
    final elapsed = now.difference(_currentAppStartTime);
    if (elapsed.inSeconds <= 0) return;

    _appDataStore?.recordAppUsage(
      _currentApp,
      SettingsManager().getLogicalDate(now),
      elapsed,
      0,
      [TimeRange(startTime: _currentAppStartTime, endTime: now)],
    );
    _currentAppStartTime = now;
    debugPrint('💓 Self-heartbeat: +${elapsed.inSeconds}s');
  }

  // ============================================================
  // FOCUS CHANGE
  // ============================================================
  bool get _titleTrackingEnabled =>
      SettingsManager().getSetting('trackWindowTitles') == true;

  /// Cleans, clips and filters a window title for storage. Returns null when
  /// there is nothing worth recording or a privacy rule excludes it.
  String? _storableTitle(String raw) {
    var title = _sanitizeWindowTitle(raw);
    if (title.isEmpty) return null;
    if (title.length > AppUsageRecord.maxTitleLength) {
      title = title.substring(0, AppUsageRecord.maxTitleLength);
    }
    final filtered = PrivacyFilters.instance.applyToTitle(title);
    if (filtered.excluded || filtered.name.isEmpty) return null;
    return filtered.name;
  }

  Map<String, int>? _storableTitleSample(String rawTitle, int seconds) {
    final title = _storableTitle(rawTitle);
    return title == null ? null : {title: seconds};
  }

  /// `{title: seconds}` for the title currently being sampled, or null.
  Map<String, int>? _titleSample(int seconds) {
    if (seconds <= 0 || !_titleTrackingEnabled || _currentApp == _selfAppId) {
      return null;
    }
    final title = _storableTitle(_currentTitle);
    return title == null ? null : {title: seconds};
  }

  /// Re-reads the focused window's title, but only if it still belongs to the
  /// app we are tracking.
  Future<void> _refreshCurrentTitle() async {
    if (!_titleTrackingEnabled || _currentRawAppId.isEmpty) return;
    if (_currentApp != _currentRawAppId) return; // redacted: never read titles
    try {
      final info = await ForegroundWindowPlugin.getForegroundWindowInfo();
      if (info.appId == _currentRawAppId) _currentTitle = info.windowTitle;
    } catch (_) {}
  }

  String _sanitizeWindowTitle(String title) {
    return title
        .replaceAll('\u0000', '')
        .replaceAll(RegExp(r'[\u200B-\u200D\uFEFF]'), '')
        .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), '')
        .trim();
  }

  void _handleFocusChange(AppWindowDto window) async {
    if (_trackingMode == TrackingMode.polling) return;

    if ((window.appName != "Widgets.exe" && window.windowTitle == "") ||
        (window.appName == "explorer.exe" &&
            window.windowTitle == "Program Manager")) {
      return;
    }

    // Resolve richer info for the EXACT window window_focus observed (via
    // window.hwnd on Windows), not "whatever is foreground right now" — a
    // fresh, unpinned query can race with focus changing again in the
    // moments between the trigger and this lookup (e.g. a transient Search/
    // Widgets overlay flashing over the real app), which previously caused
    // the block overlay — and, now, the tracked appId itself — to target
    // whatever window happened to be foreground at that later point instead
    // of the one that actually triggered this event. window.hwnd is null on
    // macOS (no equivalent concept), where this race doesn't apply the same
    // way since getForegroundWindowInfo() always queries fresh there.
    WindowInfo? activeInfo;
    try {
      activeInfo = await ForegroundWindowPlugin.getForegroundWindowInfo(
          targetHwnd: window.hwnd);
    } catch (_) {}
    String newAppId = activeInfo?.appId ?? '';
    String newProgramName = activeInfo?.programName ?? '';

    final currentTitle = (activeInfo?.windowTitle.isNotEmpty ?? false)
        ? activeInfo!.windowTitle
        : window.windowTitle;

    // A genuinely resolved appId — either a real AUMID (packaged/UWP apps
    // hosted under RuntimeBroker.exe, ApplicationFrameHost.exe, etc.) or a
    // real executable path — is always more stable than anything derived
    // from the window title, so trust it whenever the plugin produced one.
    // Only fall back to the (volatile) window title when the plugin
    // couldn't resolve an identity at all — e.g. Windows Search's host,
    // which has no AUMID or accessible exe path.
    const unresolvedAppIdSentinels = {'', 'unknown'};
    if (unresolvedAppIdSentinels.contains(newAppId.toLowerCase())) {
      final sanitized = _sanitizeWindowTitle(currentTitle);
      newProgramName = sanitized;
      newAppId = sanitized;
    } else if (newProgramName == "SearchHost" ||
        newProgramName == "Application Frame Host" ||
        newProgramName == "ApplicationFrameHost") {
      // We do have a resolved appId (kept as-is above), but the display
      // name resolved to a shell-host label rather than anything
      // meaningful — use the window title for display purposes only.
      final sanitized = _sanitizeWindowTitle(currentTitle);
      if (sanitized.isNotEmpty) {
        newProgramName = sanitized;
      }
    }

    if (newProgramName == "Productive ScreenTime") return;
    if (newProgramName == "screentime") {
      newAppId = _selfAppId;
      newProgramName = _selfAppId;
    }
    if (newProgramName == "loginwindow" ||
        newProgramName == "LockApp" ||
        newProgramName == "UnlockingApp") {
      return;
    }

    final rawAppId = newAppId;

    // User privacy rules: an excluded app is never recorded (and stops the
    // previous app's clock); a redacted one is tracked under its replacement.
    final filtered =
        PrivacyFilters.instance.applyToApp(newAppId, newProgramName);
    if (filtered.excluded) {
      if (_currentApp.isNotEmpty) {
        _saveCurrentAppTime();
        _currentApp = '';
        _currentProgramName = '';
        _currentRawAppId = '';
        _currentTitle = '';
        _stopSelfTrackingHeartbeat();
        _appUpdateController.add(_currentApp);
      }
      return;
    }
    if (filtered.name != newAppId) {
      newAppId = filtered.name;
      newProgramName = filtered.name;
    }

    if (newAppId != _currentApp) {
      _saveCurrentAppTime();

      _currentApp = newAppId;
      _currentProgramName = newProgramName;
      _currentRawAppId = rawAppId;
      // A redacted app must not leak its real window titles.
      _currentTitle = filtered.name == rawAppId ? currentTitle : '';
      _currentAppStartTime = DateTime.now();

      await _ensureMetadataExists(newAppId, newProgramName);

      final metadata = _appDataStore?.getAppMetadata(newAppId);
      if (metadata != null && (!metadata.isTracking || !metadata.isVisible)) {
        _stopSelfTrackingHeartbeat();
        _appUpdateController.add(_currentApp);
        return;
      }

      // Never block Scolect's own window — per-app and overall checks below
      // both target whatever app the user just switched into.
      if (newAppId != _selfAppId) {
        // Check if this app is over its limit — fire blocking event if needed
        if (metadata != null &&
            metadata.limitStatus &&
            metadata.dailyLimit > Duration.zero) {
          final today = SettingsManager().getLogicalDate(DateTime.now());
          final usage = _appDataStore?.getAppUsage(newAppId, today);
          final used = usage?.timeSpent ?? Duration.zero;
          if (used >= metadata.dailyLimit && activeInfo != null) {
            AppBlockingService().onLimitedAppFocused(
              appId: newAppId,
              displayName: _appDataStore?.displayNameFor(newAppId) ??
                  newProgramName,
              pid: activeInfo.processId,
              usedTime: used,
              limitTime: metadata.dailyLimit,
            );
          }
        }

        if (activeInfo != null) {
          _checkCategoryLimitBlock(
              newAppId,
              _appDataStore?.displayNameFor(newAppId) ?? newProgramName,
              activeInfo.processId);
        }

        // Check if the overall (all-apps) daily limit has been exceeded —
        // re-evaluated on every app switch, not just the 60s heartbeat, so
        // switching into a new app while already over the limit blocks
        // immediately instead of waiting for the next tick.
        final screenTimeController = ScreenTimeDataController();
        if (screenTimeController.isOverallLimitReached && activeInfo != null) {
          AppBlockingService().onLimitedAppFocused(
            appId: newAppId,
            displayName:
                _appDataStore?.displayNameFor(newAppId) ?? newProgramName,
            pid: activeInfo.processId,
            usedTime: screenTimeController.getOverallUsage(),
            limitTime: screenTimeController.overallLimit,
          );
        }
      }

      if (_currentApp == _selfAppId) {
        _startSelfTrackingHeartbeat();
      } else {
        _stopSelfTrackingHeartbeat();
      }

      debugPrint('📱 App: $newProgramName ($newAppId)');
      _appUpdateController.add(_currentApp);
    }
  }

  // ============================================================
  // USER ACTIVITY
  // ============================================================
  void _handleUserActivityChange(bool isActive) {
    if (_trackingMode == TrackingMode.precise) {
      if (!isActive && _isUserActive) _saveCurrentAppTime();
      if (isActive && !_isUserActive) _currentAppStartTime = DateTime.now();
    }
    _isUserActive = isActive;
    debugPrint('👤 User: ${isActive ? "active" : "idle"}');
  }

  // ============================================================
  // SAVE CURRENT APP TIME
  // Two variants:
  //   _saveCurrentAppTime()    — checks screen state (normal use)
  //   _commitCurrentAppTime()  — skips screen state check (used by
  //                              _onScreenStateEvent BEFORE flag is flipped)
  // ============================================================
  void _saveCurrentAppTime() {
    if (_trackingMode != TrackingMode.precise) return;
    if (!_screenStateAllowsTracking) return;

    bool idleDetectionEnabled =
        SettingsManager().getSetting("tracking.idleDetection") ?? true;
    if (idleDetectionEnabled && !_isUserActive) return;

    _commitCurrentAppTime();
  }

  void _commitCurrentAppTime() {
    if (_currentApp.isEmpty) return;

    final metadata = _appDataStore?.getAppMetadata(_currentApp);
    if (metadata != null && (!metadata.isTracking || !metadata.isVisible)) {
      return;
    }

    final now = DateTime.now();
    final elapsed = now.difference(_currentAppStartTime);
    if (elapsed.inSeconds <= 0) return;

    _appDataStore?.recordAppUsage(
      _currentApp,
      SettingsManager().getLogicalDate(now),
      elapsed,
      1,
      [TimeRange(startTime: _currentAppStartTime, endTime: now)],
      titleSeconds: _titleSample(elapsed.inSeconds),
    ).then((_) {
      debugPrint('💾 Committed: $_currentApp (${elapsed.inSeconds}s)');
    }).catchError((e) {
      debugPrint('❌ Commit error: $e');
    });

    _currentAppStartTime = now;
    _notificationController.checkAndSendNotifications();
  }

  // ============================================================
  // METADATA
  // ============================================================
  Future<AppMetadata?> _getOrCreateMetadata(String appId,
      [String? programName]) async {
    if (appId == "Productive ScreenTime" || appId == "screentime") {
      return null;
    }

    final displayLabel = programName ?? appId;

    if (_appDataStore != null) {
      final existing = _appDataStore!.getAppMetadata(appId);
      if (existing != null) {
        _metadataCache[appId] = existing;
        return existing;
      }

      // First time this appId has been seen — check whether it's really a
      // known app whose display name previously fragmented under the old
      // name-keyed scheme, and absorb that history if so.
      final merged =
          await _appDataStore!.absorbLegacyEntryIfPresent(appId, displayLabel);
      if (merged != null) {
        _metadataCache[appId] = merged;
        return merged;
      }
    }

    // The user's own rules win over the built-in name list.
    String appCategory = displayLabel.isEmpty
        ? 'Idle'
        : (CategoryRules.instance.categorize(appId, displayLabel) ??
            CategoryCatalog.categoryForApp(displayLabel, appId: appId) ??
            _categorizeAppWithLocale(displayLabel));
    bool isProductive = CategoryRules.isProductiveCategory(appCategory);

    if (_appDataStore != null) {
      await _appDataStore!.updateAppMetadata(appId,
          category: appCategory,
          isProductive: isProductive,
          displayName: displayLabel);
      final created = _appDataStore!.getAppMetadata(appId);
      if (created != null) {
        _metadataCache[appId] = created;
        return created;
      }
    }

    return null;
  }

  Future<void> _ensureMetadataExists(String appId, [String? programName]) async {
    await _getOrCreateMetadata(appId, programName).catchError((e) {
      debugPrint('⚠️ Metadata error for $appId: $e');
      return null;
    });
  }

  Future<void> refreshMetadataCache() async {
    _metadataCache.clear();
    _metadataCacheLoaded = false;
    await _loadMetadataCache();
  }

  Future<void> clearMetadataCache() async {
    _metadataCache.clear();
    _metadataCacheLoaded = false;
    await _loadMetadataCache();
  }

  Future<void> updateMetadataInCache(
      String appTitle, AppMetadata metadata) async {
    _metadataCache[appTitle] = metadata;
    if (_appDataStore != null) {
      await _appDataStore!.updateAppMetadata(appTitle,
          category: metadata.category,
          isProductive: metadata.isProductive,
          isTracking: metadata.isTracking,
          isVisible: metadata.isVisible,
          dailyLimit: metadata.dailyLimit,
          limitStatus: metadata.limitStatus);
    }
  }

  // ============================================================
  // HELPERS
  // ============================================================
  Future<Map<String, dynamic>?> _getCurrentActiveAppInfo() async {
    try {
      WindowInfo info = await ForegroundWindowPlugin.getForegroundWindowInfo();
      return {
        'title': info.programName,
        'appId': info.appId,
        'windowTitle': info.windowTitle,
      };
    } catch (e) {
      return null;
    }
  }

  // ============================================================
  // LOCALIZATION
  // ============================================================
  Future<void> _loadLocalizations(String localeCode) async {
    try {
      final locale = ui.Locale(localeCode);
      _localizations = await AppLocalizations.delegate.load(locale);
    } catch (e) {
      _localizations =
          await AppLocalizations.delegate.load(const ui.Locale('en'));
    }
  }

  Future<void> updateLocale(String locale) async {
    _currentLocale = locale;
    await _loadLocalizations(locale);
  }

  // ============================================================
  // CATEGORIZATION
  // ============================================================
  String _categorizeAppWithLocale(String appTitle) {
    if (_localizations == null) return _categorizeAppEnglishOnly(appTitle);

    for (var category in AppCategories.categories) {
      if (category.apps
          .any((app) => appTitle.toLowerCase().contains(app.toLowerCase()))) {
        return category.name;
      }
    }
    for (var category in AppCategories.categories) {
      for (var app in category.apps) {
        if (appTitle
            .toLowerCase()
            .contains(_getLocalizedAppName(app).toLowerCase())) {
          return category.name;
        }
      }
    }
    return "Uncategorized";
  }

  String _categorizeAppEnglishOnly(String appTitle) {
    for (var category in AppCategories.categories) {
      if (category.apps
          .any((app) => appTitle.toLowerCase().contains(app.toLowerCase()))) {
        return category.name;
      }
    }
    return "Uncategorized";
  }

  String _getLocalizedAppName(String appName) {
    if (_localizations == null) return appName;
    try {
      switch (appName) {
        case "Microsoft Word":
          return _localizations!.appMicrosoftWord;
        case "Excel":
          return _localizations!.appExcel;
        case "PowerPoint":
          return _localizations!.appPowerPoint;
        case "Google Docs":
          return _localizations!.appGoogleDocs;
        case "Notion":
          return _localizations!.appNotion;
        case "Evernote":
          return _localizations!.appEvernote;
        case "Trello":
          return _localizations!.appTrello;
        case "Asana":
          return _localizations!.appAsana;
        case "Slack":
          return _localizations!.appSlack;
        case "Microsoft Teams":
          return _localizations!.appMicrosoftTeams;
        case "Zoom":
          return _localizations!.appZoom;
        case "Google Calendar":
          return _localizations!.appGoogleCalendar;
        case "Apple Calendar":
          return _localizations!.appAppleCalendar;
        case "Visual Studio Code":
          return _localizations!.appVisualStudioCode;
        case "Terminal":
          return _localizations!.appTerminal;
        case "Command Prompt":
          return _localizations!.appCommandPrompt;
        case "Chrome":
          return _localizations!.appChrome;
        case "Firefox":
          return _localizations!.appFirefox;
        case "Safari":
          return _localizations!.appSafari;
        case "Edge":
          return _localizations!.appEdge;
        case "Opera":
          return _localizations!.appOpera;
        case "Brave":
          return _localizations!.appBrave;
        case "Netflix":
          return _localizations!.appNetflix;
        case "YouTube":
          return _localizations!.appYouTube;
        case "Spotify":
          return _localizations!.appSpotify;
        case "Apple Music":
          return _localizations!.appAppleMusic;
        case "Calculator":
          return _localizations!.appCalculator;
        case "Notes":
          return _localizations!.appNotes;
        case "System Preferences":
          return _localizations!.appSystemPreferences;
        case "Task Manager":
          return _localizations!.appTaskManager;
        case "File Explorer":
          return _localizations!.appFileExplorer;
        case "Dropbox":
          return _localizations!.appDropbox;
        case "Google Drive":
          return _localizations!.appGoogleDrive;
        default:
          return appName;
      }
    } catch (e) {
      return appName;
    }
  }

  // ============================================================
  // SETTINGS
  // ============================================================
  Future<void> updateIdleDetection(bool enabled) async {
    if (!GuardianService.instance.permitSettingChange('tracking.idleDetection')) return;
    SettingsManager().updateSetting("tracking.idleDetection", enabled);
    if (!enabled) _isUserActive = true;
  }

  Future<void> updateIdleTimeout(int seconds) async {
    if (!GuardianService.instance.permitSettingChange('tracking.idleTimeout')) return;
    SettingsManager().updateSetting("tracking.idleTimeout", seconds);
    await _windowFocusPlugin?.setIdleThreshold(
        duration: Duration(seconds: seconds));
  }

  Future<void> updateAudioMonitoring(bool enabled) async {
    if (!GuardianService.instance.permitSettingChange('tracking.monitorAudio')) return;
    SettingsManager().updateSetting("tracking.monitorAudio", enabled);
    await _windowFocusPlugin?.setAudioMonitoring(enabled);
  }

  Future<void> updateControllerMonitoring(bool enabled) async {
    if (!GuardianService.instance.permitSettingChange('tracking.monitorControllers')) return;
    SettingsManager().updateSetting("tracking.monitorControllers", enabled);
    await _windowFocusPlugin?.setControllerMonitoring(enabled);
  }

  Future<void> updateHIDMonitoring(bool enabled) async {
    if (!GuardianService.instance.permitSettingChange('tracking.monitorHIDDevices')) return;
    SettingsManager().updateSetting("tracking.monitorHIDDevices", enabled);
    await _windowFocusPlugin?.setHIDMonitoring(enabled);
  }

  Future<void> updateKeyboardMonitoring(bool enabled) async {
    if (!GuardianService.instance.permitSettingChange('tracking.monitorKeyboard')) return;
    SettingsManager().updateSetting("tracking.monitorKeyboard", enabled);
    await _windowFocusPlugin?.setKeyboardMonitoring(enabled);
  }

  Future<void> updateAudioThreshold(double threshold) async {
    if (!GuardianService.instance.permitSettingChange('tracking.audioThreshold')) return;
    SettingsManager().updateSetting("tracking.audioThreshold", threshold);
    await _windowFocusPlugin?.setAudioThreshold(threshold);
  }

  // ============================================================
  // PERMISSIONS
  // ============================================================
  Future<bool> checkInputMonitoringPermission() async {
    if (_windowFocusPlugin == null) return true;
    try {
      return await _windowFocusPlugin!.checkInputMonitoringPermission();
    } catch (e) {
      return false;
    }
  }

  Future<void> openInputMonitoringSettings() async {
    await _windowFocusPlugin?.openInputMonitoringSettings();
  }

  Future<PermissionStatus> checkAllPermissions() async {
    if (_windowFocusPlugin == null) {
      return PermissionStatus(screenRecording: true, inputMonitoring: true);
    }
    try {
      return await _windowFocusPlugin!.checkAllPermissions();
    } catch (e) {
      return PermissionStatus(screenRecording: false, inputMonitoring: false);
    }
  }

  // ============================================================
  // STOP & DISPOSE
  // ============================================================
  Future<void> stopTracking() async {
    debugPrint('🛑 Stopping tracking');
    _isTracking = false;

    DesktopScreenState.instance.isActive.removeListener(_onScreenStateChanged);

    if (_trackingMode == TrackingMode.precise) _saveCurrentAppTime();
    await _stopCurrentMode();
    await _appDataStore?.forceCommitToHive();

    _windowFocusPlugin?.dispose();
    _windowFocusPlugin = null;
    _isUserActive = true;
  }

  void dispose() {
    stopTracking();
    _appUpdateController.close();
    _appDataStore = null;
  }

  // ============================================================
  // DEBUG
  // ============================================================
  Map<String, dynamic> getTrackingInfo() {
    return {
      'trackingMode': _trackingMode.name,
      'isTracking': _isTracking,
      'currentApp': _currentApp,
      'isUserActive': _isUserActive,
      'screenState': {
        'systemAsleep': _systemAsleep,
        'screenOff': _screenOff,
        'locked': _locked,
        'allowsTracking': _screenStateAllowsTracking,
      },
      'currentAppElapsed':
          DateTime.now().difference(_currentAppStartTime).inSeconds,
      'metadataCacheSize': _metadataCache.length,
      if (_appDataStore != null)
        'runtimeCache': _appDataStore!.getRuntimeCacheStats(),
    };
  }

  Map<String, AppMetadata> getMetadataCache() =>
      Map.unmodifiable(_metadataCache);

  String getStatusSummary() {
    return '''
═══════════════════════════════════════════════════════
📊 TRACKER STATUS
   Mode: ${_trackingMode.name} | Tracking: $_isTracking | User Active: $_isUserActive
   Current App: $_currentApp
   Screen: asleep=$_systemAsleep off=$_screenOff locked=$_locked → allows=$_screenStateAllowsTracking
═══════════════════════════════════════════════════════''';
  }
}
