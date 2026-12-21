import 'package:flutter/widgets.dart' show Locale;
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/categories_controller.dart';
import 'package:screentime/sections/controller/data_controllers/personalization/habit_profile_models.dart';
import 'package:screentime/sections/controller/data_controllers/personalization/insight_models.dart';
import 'package:screentime/sections/controller/data_controllers/personalization/personalization_engine.dart';
import 'package:screentime/sections/controller/notification_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/utils/category_limits.dart';
import 'package:screentime/utils/category_visibility.dart';
import 'package:screentime/utils/device_snapshot.dart';
import 'package:screentime/utils/manual_log.dart';
import 'package:screentime/utils/privacy_filters.dart';

import 'mcp_platform_stub.dart' if (dart.library.io) 'mcp_platform.dart' as platform;
import 'package:screentime/tray/tray_settings.dart';

/// Everything the feature tools need beyond usage data: category limits,
/// visibility, manual log, other devices, insights and a few settings. A seam,
/// like [McpActions], so tests can use an in-memory fake and so each change
/// goes through the same controllers the UI uses.
abstract class McpFeatures {
  // ── category limits ──
  List<CategoryLimit> get categoryLimits;
  List<CategoryLimitStatus> categoryLimitStatuses();
  void saveCategoryLimits(List<CategoryLimit> limits);

  // ── category visibility ──
  /// Category → `private` or `hidden` (normal ones are not listed).
  Map<String, String> get categoryVisibility;
  void setCategoryVisibility(String category, String visibility);

  // ── privacy filters (read only) ──
  List<PrivacyFilterRule> get privacyFilters;

  // ── manual log ──
  List<ManualEntry> get manualEntries;
  RunningStopwatch? get stopwatch;
  Future<ManualEntry?> addManual(String label, DateTime start, Duration duration);
  Future<void> deleteManual(String id);
  Future<bool> startStopwatch(String label);
  Future<ManualEntry?> stopStopwatch();
  Future<void> discardStopwatch();

  // ── other devices ──
  bool get deviceSyncEnabled;
  DateTime? get devicesSyncedAt;
  String get thisDeviceName;
  List<DeviceSnapshot> get peers;

  // ── insights ──
  Future<List<Insight>> insights();
  Future<HabitProfile?> habitProfile();
  Future<WeeklyStory?> weeklyStory();
  Future<void> dismissInsight(String id);

  // ── websites ──
  /// Domains that hit their daily limit today.
  List<String> blockedSites();

  // ── settings ──
  Object? getSetting(String key);
  void setSetting(String key, Object? value);

  /// Whether the tray icon can open a quick view and tell a double click apart.
  bool get trayHasPopup;

  // ── items and categories ──
  void addCustomCategory(String name);
  void removeCustomCategory(String name);
  Future<bool> renameItem(String key, String name);
  Future<bool> setPrivate(String key, bool value);
  Future<bool> renameBrowser(String id, String name);

  // ── tracking ──
  Future<void> setIdleTimeout(int seconds);
  String get blockingBehavior;
  void setBlockingBehavior(String value);
}

/// The real thing, backed by the app's singletons.
class AppFeatures implements McpFeatures {
  AppDataStore get _store => AppDataStore();
  SettingsManager get _settings => SettingsManager();

  @override
  List<CategoryLimit> get categoryLimits => CategoryLimits.instance.limits;

  @override
  List<CategoryLimitStatus> categoryLimitStatuses() {
    final day = _settings.getLogicalDate(DateTime.now());
    final perApp = CategoryLimits.usageByCategoryApp(_store, day);
    final total = {
      for (final e in perApp.entries)
        e.key: e.value.values.fold(Duration.zero, (a, b) => a + b),
    };
    return CategoryLimits.instance.evaluate(total, perApp: perApp);
  }

  @override
  void saveCategoryLimits(List<CategoryLimit> limits) {
    _settings.updateSetting(
        CategoryLimits.settingKey, limits.map((l) => l.toJson()).toList());
    CategoryLimits.instance.refresh();
  }

  @override
  Map<String, String> get categoryVisibility => {
        for (final e in CategoryVisibilities.instance.configured.entries)
          e.key: e.value.name,
      };

  @override
  void setCategoryVisibility(String category, String visibility) =>
      CategoryVisibilities.instance.set(
          category,
          switch (visibility) {
            'private' => CategoryVisibility.private,
            'hidden' => CategoryVisibility.hidden,
            _ => CategoryVisibility.normal,
          });

  @override
  List<PrivacyFilterRule> get privacyFilters => PrivacyFilters.instance.rules;

  @override
  List<ManualEntry> get manualEntries => ManualLog.instance.entries;
  @override
  RunningStopwatch? get stopwatch => ManualLog.instance.running;
  @override
  Future<ManualEntry?> addManual(String label, DateTime start, Duration duration) =>
      ManualLog.instance.add(label: label, start: start, duration: duration);
  @override
  Future<void> deleteManual(String id) => ManualLog.instance.delete(id);
  @override
  Future<bool> startStopwatch(String label) => ManualLog.instance.start(label);
  @override
  Future<ManualEntry?> stopStopwatch() => ManualLog.instance.stop();
  @override
  Future<void> discardStopwatch() => ManualLog.instance.discardRunning();

  @override
  bool get deviceSyncEnabled => platform.syncEnabled();
  @override
  DateTime? get devicesSyncedAt => platform.syncedAt();
  @override
  String get thisDeviceName => platform.thisDeviceName();
  @override
  List<DeviceSnapshot> get peers => platform.peers();

  @override
  Future<List<Insight>> insights() => PersonalizationEngine().getActiveInsights();
  @override
  Future<HabitProfile?> habitProfile() => PersonalizationEngine().getHabitProfile();
  @override
  Future<WeeklyStory?> weeklyStory() async => PersonalizationEngine()
      .buildWeeklyStory(l10n: await AppLocalizations.delegate.load(const Locale('en')));
  @override
  Future<void> dismissInsight(String id) => PersonalizationEngine().dismissInsight(id);

  @override
  List<String> blockedSites() {
    final today = _settings.getLogicalDate(DateTime.now());
    final seen = <String>{};
    final out = <String>[];
    for (final name in _store.allAppNames) {
      if (!name.startsWith('web:')) continue;
      final raw = name.substring(4);
      final domain = raw.contains('::') ? raw.substring(0, raw.indexOf('::')) : raw;
      if (!seen.add(domain)) continue;
      final meta = _store.getAppMetadata('web:$domain');
      if (meta == null || !meta.limitStatus || meta.dailyLimit == Duration.zero) continue;
      final used = _store.getWebsiteUsage('web:$domain', today)?.timeSpent ?? Duration.zero;
      if (used >= meta.dailyLimit) out.add(domain);
    }
    return out;
  }

  @override
  Object? getSetting(String key) => _settings.getSetting(key);
  @override
  void setSetting(String key, Object? value) {
    _settings.updateSetting(key, value);
    // The notification controller caches its reminder interval.
    if (key.startsWith('notificationController.') || key.startsWith('notifications.')) {
      NotificationController().refreshSettings();
    }
    if (key.startsWith('tray')) TraySettings.onChanged?.call();
  }

  @override
  bool get trayHasPopup => TraySettings.hasPopup;

  @override
  void addCustomCategory(String name) => AppCategories.addCustomCategory(name);
  @override
  void removeCustomCategory(String name) => AppCategories.removeCustomCategory(name);

  @override
  Future<bool> renameItem(String key, String name) => key.startsWith('web:')
      ? _store.updateAppMetadata(key, siteName: name)
      : _store.updateAppMetadata(key, displayName: name);

  @override
  Future<bool> setPrivate(String key, bool value) async {
    var ok = await _store.updateAppMetadata(key, isPrivate: value);
    if (key.startsWith('web:') && !key.contains('::')) {
      for (final n in _store.allAppNames) {
        if (n.startsWith('$key::')) {
          ok = await _store.updateAppMetadata(n, isPrivate: value) && ok;
        }
      }
    }
    return ok;
  }

  @override
  Future<bool> renameBrowser(String id, String name) async {
    await _store.renameBrowserSource(id, name);
    return true;
  }

  @override
  Future<void> setIdleTimeout(int seconds) => platform.setIdleTimeout(seconds);

  @override
  String get blockingBehavior {
    final v = _settings.getSetting('limitsAlerts.blockingBehavior');
    return v == 'soft' || v == 'hard' ? v as String : 'none';
  }

  @override
  void setBlockingBehavior(String value) => platform.setBlockingBehavior(value);
}
