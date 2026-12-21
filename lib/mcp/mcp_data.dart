import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/categories_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';

import 'mcp_guard.dart';
import 'mcp_policy.dart';
import 'mcp_range.dart';

/// Everything the MCP tools read. A seam so tests can supply plain data and so
/// the tools never touch Hive or the UI directly.
abstract class McpDataSource {
  bool get isReady;

  /// The app's logical "today" (honors the daily reset hour).
  DateTime get logicalToday;

  /// Usage records per storage key (`web:` prefix = website) for the range.
  Map<String, List<AppUsageRecord>> usageForRange(DateTime start, DateTime end);

  AppUsageRecord? usageOn(String key, DateTime day);
  AppMetadata? metadata(String key);
  String displayName(String key);
  List<String> get allKeys;
  List<String> get customCategories;

  /// Browsers the extension has synced from (empty if never synced).
  List<McpBrowser> get browsers;
  List<FocusSessionRecord> focusSessions(DateTime start, DateTime end);
  Object? setting(String key);
}

class AppStoreDataSource implements McpDataSource {
  AppStoreDataSource({AppDataStore? store}) : _store = store ?? AppDataStore();
  final AppDataStore _store;

  @override
  bool get isReady => _store.isInitialized;

  @override
  DateTime get logicalToday =>
      SettingsManager().getLogicalDate(DateTime.now());

  @override
  Map<String, List<AppUsageRecord>> usageForRange(DateTime start, DateTime end) =>
      _store.getAllAppUsageForRange(start, end);

  @override
  AppUsageRecord? usageOn(String key, DateTime day) => _store.getAppUsage(key, day);

  @override
  AppMetadata? metadata(String key) => _store.getAppMetadata(key);

  @override
  String displayName(String key) => _store.displayNameFor(key);

  @override
  List<String> get allKeys => _store.allAppNames;

  @override
  List<String> get customCategories {
    // A category made with create_category has no apps yet, so it only lives in
    // the saved list; the store only knows categories already in use.
    final seen = <String>{};
    return [
      for (final c in [...AppCategories.userCustomCategories, ..._store.allCustomCategories])
        if (seen.add(c.toLowerCase())) c,
    ];
  }

  @override
  List<McpBrowser> get browsers => [
        for (final b in _store.browserSources)
          McpBrowser(
            id: b.id,
            label: b.label,
            detected: b.detectedBrowser,
            firstSeen: b.firstSeen,
            lastSeen: b.lastSeen,
          ),
      ];

  @override
  List<FocusSessionRecord> focusSessions(DateTime start, DateTime end) =>
      _store.getFocusSessionsRange(start, end);

  @override
  Object? setting(String key) {
    try {
      return SettingsManager().getSetting(key);
    } catch (_) {
      return null;
    }
  }
}

/// A browser (profile) the extension syncs from.
class McpBrowser {
  const McpBrowser({
    required this.id,
    required this.label,
    required this.detected,
    required this.firstSeen,
    required this.lastSeen,
  });

  final String id;
  final String label;
  final String detected;
  final DateTime firstSeen;
  final DateTime lastSeen;
}

/// One app or website, summed over a range.
class McpUsageEntry {
  McpUsageEntry({
    required this.key,
    required this.name,
    required this.isSite,
    required this.category,
    required this.productive,
    required this.limitSeconds,
  });

  final String key;
  final String name;
  final bool isSite;
  final String category;
  final bool productive;
  final int limitSeconds;

  int seconds = 0;
  int opens = 0;
  int sessions = 0;
  int longestSessionSeconds = 0;
  final Map<String, int> perDay = {};

  /// Seconds per hour of day (0-23), clock time.
  final Map<int, int> perHour = {};

  /// Websites only: seconds per browser id (`''` = synced before browsers
  /// were told apart).
  final Map<String, int> perBrowser = {};
}

/// Aggregates usage for the tools, applying the privacy rules in one place:
/// private items are never included, hidden items only if the user allows it,
/// and every name is sanitized because it can be written by outside parties.
class McpDataReader {
  McpDataReader(this.source, this.policy);

  final McpDataSource source;
  final McpPolicy policy;

  static bool isSiteKey(String key) => key.startsWith('web:');

  static String domainOf(String key) =>
      key.substring(4).split('::').first.toLowerCase();

  /// The browser id inside a website key (`web:domain::id`), or `''`.
  static String browserOf(String key) {
    final i = key.indexOf('::');
    return i < 0 ? '' : key.substring(i + 2);
  }

  /// Display name for a browser id; unknown ids are called "Unknown browser".
  String browserName(String id) {
    if (id.isEmpty) return 'Unattributed';
    for (final b in source.browsers) {
      if (b.id == id) return sanitizeUntrustedText(b.label, maxLength: 40);
    }
    return 'Unknown browser';
  }

  /// Browser ids matching a user-supplied name (label, detected browser, or id).
  List<String> matchBrowsers(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final all = source.browsers;
    final exact = all
        .where((b) => b.id.toLowerCase() == q || b.label.toLowerCase() == q)
        .map((b) => b.id)
        .toList();
    if (exact.isNotEmpty) return exact;
    return all
        .where((b) =>
            b.label.toLowerCase().contains(q) ||
            b.detected.toLowerCase().contains(q))
        .map((b) => b.id)
        .toList();
  }

  /// Domains that are private under ANY browser's record. Marking a site
  /// private while one browser is selected in the app only flags that
  /// browser's record, so one flagged record hides the whole domain here.
  Set<String> _privateDomains() {
    final out = <String>{};
    for (final k in source.allKeys) {
      if (!isSiteKey(k)) continue;
      if (source.metadata(k)?.isPrivate == true) out.add(domainOf(k));
    }
    return out;
  }

  bool _visible(AppMetadata? meta) {
    if (meta == null) return true;
    if (meta.isPrivate) return false;
    if (!meta.isVisible && !policy.includeHidden) return false;
    return true;
  }

  String _siteName(String domain, AppMetadata? meta) {
    final custom = meta?.siteName ?? '';
    return sanitizeUntrustedText(custom.isNotEmpty ? custom : domain);
  }

  /// Apps and/or sites for [range], merged by storage key (apps) or domain
  /// (sites, which may be split per browser).
  /// When [browserId] is set, only that browser's website data is included
  /// (apps are not affected). Data synced before browsers were told apart
  /// cannot be attributed, so it is left out of a browser-specific view, as in
  /// the app itself.
  List<McpUsageEntry> aggregate(McpRange range,
      {bool apps = true, bool sites = true, String? browserId}) {
    final wantApps = apps && policy.scopeApps;
    final wantSites = sites && policy.scopeWebsites;
    if (!wantApps && !wantSites) return [];

    final byKey = <String, McpUsageEntry>{};
    final raw = source.usageForRange(range.start, range.end);
    final privateDomains = wantSites ? _privateDomains() : const <String>{};

    raw.forEach((key, records) {
      final site = isSiteKey(key);
      if (site ? !wantSites : !wantApps) return;

      if (site && privateDomains.contains(domainOf(key))) return;
      final keyBrowser = site ? browserOf(key) : '';
      if (site && browserId != null && keyBrowser != browserId) return;

      final meta = source.metadata(key);
      if (!_visible(meta)) return;

      final id = site ? 'web:${domainOf(key)}' : key;
      final entry = byKey.putIfAbsent(id, () {
        final category = (meta?.category ?? '').trim();
        return McpUsageEntry(
          key: id,
          name: site
              ? _siteName(domainOf(key), meta)
              : sanitizeUntrustedText(source.displayName(key)),
          isSite: site,
          category: sanitizeUntrustedText(category.isEmpty ? 'Uncategorized' : category, maxLength: 60),
          productive: meta?.isProductive ?? false,
          limitSeconds:
              (meta?.limitStatus ?? false) ? (meta?.dailyLimit.inSeconds ?? 0) : 0,
        );
      });

      for (final r in records) {
        final day = McpRange.dateKey(r.date);
        if (r.date.isBefore(range.start) ||
            r.date.isAfter(DateTime(range.end.year, range.end.month, range.end.day, 23, 59, 59))) {
          continue;
        }
        final secs = r.timeSpent.inSeconds;
        entry.seconds += secs;
        entry.opens += r.openCount;
        entry.sessions += r.sessionCount;
        final longest = r.longestSession.inSeconds;
        if (longest > entry.longestSessionSeconds) entry.longestSessionSeconds = longest;
        entry.perDay[day] = (entry.perDay[day] ?? 0) + secs;
        // Records saved before hourly rounding was fixed fall a little short of
        // the day's total; stretch a small shortfall so the hours add up.
        final hourly = AppUsageRecord.reconcileHourly(r.hourlySeconds, secs) ??
            r.effectiveHourlySeconds;
        hourly.forEach((h, v) {
          if (h >= 0 && h <= 23) entry.perHour[h] = (entry.perHour[h] ?? 0) + v;
        });
        if (site) {
          entry.perBrowser[keyBrowser] = (entry.perBrowser[keyBrowser] ?? 0) + secs;
        }
      }
    });

    return byKey.values.where((e) => e.seconds > 0).toList()
      ..sort((a, b) => b.seconds.compareTo(a.seconds));
  }

  /// Resolves a user-supplied app or site name to one entry key, or throws a
  /// list of candidates when it is ambiguous.
  List<String> matchKeys(String query, {required bool site}) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final candidates = <String, String>{}; // key -> display name
    final privateDomains = site ? _privateDomains() : const <String>{};
    for (final key in source.allKeys) {
      if (isSiteKey(key) != site) continue;
      if (site && privateDomains.contains(domainOf(key))) continue;
      if (!_visible(source.metadata(key))) continue;
      final id = site ? 'web:${domainOf(key)}' : key;
      candidates[id] = site ? domainOf(key) : source.displayName(key);
    }
    final exact = candidates.entries
        .where((e) => e.key.toLowerCase() == q || e.value.toLowerCase() == q)
        .map((e) => e.key)
        .toList();
    if (exact.isNotEmpty) return exact;
    return candidates.entries
        .where((e) => e.value.toLowerCase().contains(q))
        .map((e) => e.key)
        .toList();
  }

  String nameForKey(String key) => isSiteKey(key)
      ? _siteName(domainOf(key), source.metadata(key))
      : sanitizeUntrustedText(source.displayName(key));

  /// Lower-cased names of everything this connection may not see (private,
  /// hidden, or whole data areas switched off). Used to drop generated text
  /// (insights, stories) that happens to mention one of them.
  Set<String> unseenNames() {
    final out = <String>{};
    void add(String? n) {
      final t = (n ?? '').trim().toLowerCase();
      if (t.length >= 3) out.add(t);
    }

    for (final k in source.allKeys) {
      final site = isSiteKey(k);
      final unseen = !isVisibleKey(k) || (site ? !policy.scopeWebsites : !policy.scopeApps);
      if (!unseen) continue;
      if (site) {
        add(domainOf(k));
        add(source.metadata(k)?.siteName);
      } else {
        add(source.displayName(k));
        add(k);
      }
    }
    return out;
  }

  /// Whether [text] mentions any of [unseen].
  static bool mentionsAny(String text, Set<String> unseen) {
    final t = text.toLowerCase();
    return unseen.any(t.contains);
  }

  bool isVisibleKey(String key) {
    if (isSiteKey(key) && _privateDomains().contains(domainOf(key))) return false;
    return _visible(source.metadata(key));
  }
}
