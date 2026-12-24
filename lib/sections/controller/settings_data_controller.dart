import 'package:screentime/utils/date_extensions.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'dart:convert';
import 'package:screentime/utils/platform_utils.dart';
import 'package:screentime/utils/app_profile.dart';
import 'dart:math' show max;

import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:screentime/web/chrome_storage_interop.dart'
    if (dart.library.io) 'package:screentime/web/chrome_storage_interop_stub.dart';

// ============================================================================
// CONSTANTS
// ============================================================================

class ThemeOptions {
  const ThemeOptions._();
  static const String system = "System";
  static const String dark = "Dark";
  static const String light = "Light";
  static const List<String> available = [system, dark, light];
  static const String defaultTheme = system;
}

class LanguageOptions {
  const LanguageOptions._();
  static const List<Map<String, String>> available = [
    {'code': 'en', 'name': 'English'},
    {'code': 'zh', 'name': '中文 (Chinese)'},
    {'code': 'hi', 'name': 'हिन्दी (Hindi)'},
    {'code': 'es', 'name': 'Español'},
    {'code': 'fr', 'name': 'Français'},
    {'code': 'ar', 'name': 'العربية (Arabic)'},
    {'code': 'bn', 'name': 'বাংলা (Bengali)'},
    {'code': 'pt', 'name': 'Português'},
    {'code': 'ru', 'name': 'Русский (Russian)'},
    {'code': 'ur', 'name': 'اردو (Urdu)'},
    {'code': 'id', 'name': 'Bahasa Indonesia'},
    {'code': 'ja', 'name': '日本語 (Japanese)'},
  ];
  static const String defaultLanguage = "en";

  static final Set<String> _validCodes =
      available.map((l) => l['code']!).toSet();

  static bool isValidCode(String code) => _validCodes.contains(code);
}

class VoiceGenderOptions {
  const VoiceGenderOptions._();
  static const String male = "male";
  static const String female = "female";
  static const List<Map<String, String>> available = [
    {'value': male, 'labelKey': 'voiceGenderMale'},
    {'value': female, 'labelKey': 'voiceGenderFemale'},
  ];
  static const String defaultGender = female;
}

class FocusModeOptions {
  const FocusModeOptions._();
  static const String custom = "Custom";
  static const List<String> available = [custom];
  static const String defaultMode = custom;
}

class CategoryOptions {
  const CategoryOptions._();
  static const String all = "All";
  static const List<String> available = [all];
  static const String defaultCategory = all;
}

class IdleTimeoutOptions {
  const IdleTimeoutOptions._();
  static const List<Map<String, dynamic>> presets = [
    {'value': 30},
    {'value': 60},
    {'value': 120},
    {'value': 300},
    {'value': 600},
    {'value': -1},
  ];
  static const int defaultTimeout = 600;
  static const int minTimeout = 10;
  static const int maxTimeout = 3600;

  static int clamp(int value) => value.clamp(minTimeout, maxTimeout);
}

class TrackingModeOptions {
  const TrackingModeOptions._();
  static const String polling = "polling";
  static const String precise = "precise";
  static const List<String> available = [polling, precise];
  static const String defaultMode = precise;
}

// ============================================================================
// MIGRATIONS
// ============================================================================

class SettingsMigrations {
  const SettingsMigrations._();

  /// Bump this every time a new migration block is added.
  static const int currentVersion = 2;
  static const String versionKey = "screenTime_settings_migration_version";

  /// v2.0.8 — monitorControllers, monitorHIDDevices, monitorAudio disabled
  ///           due to crashes.
  static const String crashFixVersion = "2.0.8";

  /// v2.0.9 — monitorAudio crash fixed; re-enable it for all existing users.
  static const String audioReenabledVersion = "2.0.9";
}

// ============================================================================
// SETTINGS MANAGER
// ============================================================================

class SettingsManager {
  static final SettingsManager _instance = SettingsManager._internal();
  factory SettingsManager() => _instance;
  SettingsManager._internal();

  static const String _storageKey = "screenTime_settings";
  static const String _changelogKey = 'last_shown_changelog_version';

  late SharedPreferences _prefs;
  late Map<String, dynamic> settings;

  static final bool _isMacOS = PlatformUtils.isMacOS;

  Map<String, String> versionInfo = {
    "version": "2.5.0",
    "type": "Stable Build",
  };

  // --------------------------------------------------------------------------
  // DEFAULT SETTINGS
  // --------------------------------------------------------------------------

  Map<String, dynamic> _buildDefaultSettings() => {
        "theme": {"selected": ThemeOptions.defaultTheme},
        "language": {"selected": LanguageOptions.defaultLanguage},
        "launchAtStartup": !isDevProfile,
        "launchAsMinimized": false,
        "trayPopupEnabled": true,
        "trayClickAction": "popup",
        "trayDoubleClickAction": "open",
        "trayRightClickAction": "menu",
        "browserExtensionEnabled": false,
        "browserExtensionRequireApproval": false,
        "browserServerPort": kDefaultBrowserServerPort,
        "privacyFilters": <Map<String, dynamic>>[],
        "categoryRules": <Map<String, dynamic>>[],
        "trackWindowTitles": false,
        "categoryLimits": <Map<String, dynamic>>[],
        "categoryVisibility": <String, dynamic>{},
        "customCategories": <String>[],
        "dailyDigest": {"enabled": false, "hour": 21, "lastSent": ""},
        "deviceSync": {"enabled": false, "folder": "", "deviceId": "", "deviceName": ""},
        "crashReportingEnabled": true,
        "mcp": {
          "enabled": false,
          "port": kDefaultMcpServerPort,
          "autoOffMinutes": 0,
          "allowWrites": false,
          "compactTools": true,
          "auditLog": true,
          "allowedOrigins": <String>[],
          "tools": <String, dynamic>{},
          "scope": {
            "rangeDays": 30,
            "apps": true,
            "websites": true,
            "focus": true,
            "limits": true,
            "windowTitles": false,
            "manualLog": false,
            "devices": false,
            "hiddenCategories": false,
          },
        },
        "ai": {
          "allowWrites": true,
          "disclaimerAcknowledged": false,
          "agentName": "Scolect",
          "persona": "balanced",
          "personaCustom": "",
          "compactTools": true,
          "saveHistory": true,
          "showToolCalls": true,
          "showThinking": true,
          "showTokens": true,
          "showStarters": true,
          "showFollowUps": true,
          "maxSteps": 8,
          "instructions": "",
          "activeProvider": "",
          "activeModel": "",
          "consented": <String>[],
          "effort": "",
          "profileName": "",
          "profileAbout": "",
          "memoryEnabled": true,
          "memory": <String>[],
          "autoCompact": true,
          "contextWindow": 0,
          "autoDeleteDays": 0,
          "tools": <String, dynamic>{},
          "scope": {
            "rangeDays": 30,
            "apps": true,
            "websites": true,
            "focus": true,
            "limits": true,
            "windowTitles": false,
            "manualLog": false,
            "devices": false,
            "hiddenCategories": false,
          },
        },
        "notifications": {
          "enabled": !_isMacOS,
          "focusMode": !_isMacOS,
          "screenTime": !_isMacOS,
          "appScreenTime": !_isMacOS,
        },
        "limitsAlerts": {
          "popup": true,
          "frequent": true,
          "sound": !_isMacOS,
          "system": !_isMacOS,
          "blockingBehavior": "none",
          "overallLimit": {"enabled": false, "hours": 2, "minutes": 0},
        },
        "applications": {
          "tracking": true,
          "isHidden": false,
          "selectedCategory": CategoryOptions.defaultCategory,
          "trackingFilter": "all",
          "visibilityFilter": "all",
        },
        "browser": {"selectedSourceFilter": null},
        "focusModeSettings": {
          "selectedMode": FocusModeOptions.defaultMode,
          "workDuration": 25.0,
          "shortBreak": 5.0,
          "longBreak": 15.0,
          "autoStart": false,
          "blockDistractions": false,
          "enableSoundsNotifications": true,
          "voiceGender": VoiceGenderOptions.defaultGender,
          "notificationBannerDismissed": false,
        },
        "notificationController": {"reminderFrequency": 5},
        "privacy": {
          "passwordHash": "",
          "passwordSalt": "",
          "includePrivateInTotals": true,
          "sessionTimeoutMinutes": 5,
          "backupCodeHash": "",
          "backupCodeSalt": "",
          "securityQuestion": "",
          "securityAnswerHash": "",
          "securityAnswerSalt": "",
        },
        "tracking": {
          "mode": TrackingModeOptions.defaultMode,
          "idleDetection": true,
          "idleTimeout": IdleTimeoutOptions.defaultTimeout,
          "pauseOnWindowBlur": false,
          "pauseOnTabUnfocus": false,
          "ignoreIdleOnMedia": true,
          "ignoreWindowBlurOnMedia": true,
          "countBackgroundAudio": false,
          "monitorAudio": true, // re-enabled in 2.0.9 (crash fixed)
          "monitorControllers": false, // disabled — crashes
          "monitorHIDDevices": false, // disabled — crashes
          "monitorKeyboard": true,
          "audioThreshold": 0.01,
          "resetHour": 0,
        },
        "guardian": {
          "enabled": false,
          "pinHash": "",
          "pinSalt": "",
          "iterations": GuardianService.defaultIterations,
          "recoveryHash": "",
          "recoverySalt": "",
          "failed": 0,
          "lockedUntil": 0,
          "sessionMinutes": 5,
          "tamper": <Map<String, dynamic>>[],
          "offsetMs": 0,
          "lastSeenMs": 0,
          "snapshot": null,
          "downtime": {
            "enabled": false,
            "windows": <Map<String, dynamic>>[],
            "allowed": <String>[],
          },
        },
        "migrations": {
          "appIdKeyMigrationDone": false,
          "duplicateAppCleanupDone": false,
          "emptyWebUsageCleanupDone": false,
          "categoryCatalogVersion": 0,
        },
      };

  // --------------------------------------------------------------------------
  // INITIALIZATION
  // --------------------------------------------------------------------------

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    settings = _buildDefaultSettings();
    _loadSettings();
    await _runMigrations();
    _syncResetHourToExtension();

    if (_isMacOS) {
      debugPrint(
          "🍎 Running on macOS — notifications disabled by default (requires permission)");
    }
  }

  // --------------------------------------------------------------------------
  // MIGRATIONS
  // --------------------------------------------------------------------------

  Future<void> _runMigrations() async {
    final bool hasExistingSettings = _prefs.getString(_storageKey) != null;

    // New user: defaults are already correct — stamp current version and return.
    if (!hasExistingSettings) {
      await _prefs.setInt(
          SettingsMigrations.versionKey, SettingsMigrations.currentVersion);
      debugPrint(
          "🆕 New user — stamped migration version ${SettingsMigrations.currentVersion}");
      return;
    }

    int migratedVersion = _prefs.getInt(SettingsMigrations.versionKey) ?? 0;

    // Migration 1 — disable crash-prone settings for users below 2.0.8.
    if (migratedVersion < 1) {
      await _migration1DisableCrashSettings();
      await _prefs.setInt(SettingsMigrations.versionKey, 1);
      migratedVersion = 1; // continue so migration 2 can also run if needed
    }

    // Migration 2 — re-enable monitorAudio now that crash is fixed in 2.0.9.
    if (migratedVersion < 2) {
      await _migration2ReenableAudio();
      await _prefs.setInt(SettingsMigrations.versionKey, 2);
    }

    // Future migrations:
    // if (migratedVersion < 3) { await _migration3...; await _prefs.setInt(..., 3); }
  }

  /// Migration 1: Force-disable monitorControllers, monitorHIDDevices, and
  /// monitorAudio for existing users who were below 2.0.8 (crash-prone builds).
  Future<void> _migration1DisableCrashSettings() async {
    final String? lastSeenVersion = _prefs.getString(_changelogKey);
    final bool isOldUser = lastSeenVersion != null &&
        _isVersionBelow(lastSeenVersion, SettingsMigrations.crashFixVersion);

    if (!isOldUser) {
      debugPrint(
          "ℹ️ Migration 1: Skipped — already on ${SettingsMigrations.crashFixVersion}+");
      return;
    }

    debugPrint(
        "🔧 Migration 1: Old user on $lastSeenVersion — disabling crash-prone settings");

    final tracking = settings["tracking"];
    if (tracking is Map<String, dynamic>) {
      tracking["monitorControllers"] = false;
      tracking["monitorHIDDevices"] = false;
      tracking["monitorAudio"] =
          false; // temporarily disabled, re-enabled in migration 2
    }

    _saveSettings();
    debugPrint("✅ Migration 1: Complete");
  }

  /// Migration 2: Re-enable monitorAudio for all existing users since the
  /// crash was fixed in 2.0.9. monitorControllers and monitorHIDDevices
  /// remain disabled.
  Future<void> _migration2ReenableAudio() async {
    final tracking = settings["tracking"];
    if (tracking is Map<String, dynamic>) {
      tracking["monitorAudio"] = true;
    }

    _saveSettings();
    debugPrint("✅ Migration 2: monitorAudio re-enabled for 2.0.9");
  }

  /// Returns `true` if [version] is strictly below [target].
  /// Handles optional leading "v" (e.g. "v2.0.7" < "2.0.8").
  static bool _isVersionBelow(String version, String target) {
    try {
      final v = version.replaceAll('v', '').split('.').map(int.parse).toList();
      final t = target.replaceAll('v', '').split('.').map(int.parse).toList();
      final len = max(v.length, t.length);

      for (int i = 0; i < len; i++) {
        final vPart = i < v.length ? v[i] : 0;
        final tPart = i < t.length ? t[i] : 0;
        if (vPart != tPart) return vPart < tPart;
      }
      return false; // equal versions are not below
    } catch (_) {
      return false;
    }
  }

  // --------------------------------------------------------------------------
  // LOAD / SAVE / MERGE
  // --------------------------------------------------------------------------

  void _loadSettings() {
    final String? storedSettings = _prefs.getString(_storageKey);
    if (storedSettings == null) return;

    try {
      final Map<String, dynamic> loaded = jsonDecode(storedSettings);
      _mergeSettings(settings, loaded);
      _validateSettings();
    } catch (e) {
      // Corrupt/truncated blob: fall back to defaults rather than blocking
      // app startup on every launch.
      debugPrint('⚠️ Stored settings unreadable ($e), using defaults');
      settings = _buildDefaultSettings();
    }
  }

  void _validateSettings() {
    // Debug builds used to save the installed app's MCP port as their default,
    // so both fought over it. Move them to their own.
    final mcp = settings["mcp"];
    if (isDevProfile && mcp is Map && mcp["port"] == kReleaseMcpServerPort) {
      mcp["port"] = kDefaultMcpServerPort;
    }

    // Theme
    _validateChoice(
      settings["theme"],
      "selected",
      ThemeOptions.available,
      ThemeOptions.defaultTheme,
    );

    // Language
    final lang = settings["language"]?["selected"];
    if (lang == null || !LanguageOptions.isValidCode(lang)) {
      settings["language"]["selected"] = LanguageOptions.defaultLanguage;
    }

    // Focus mode
    _validateNestedChoice(
      "focusModeSettings",
      "selectedMode",
      FocusModeOptions.available,
      FocusModeOptions.defaultMode,
    );

    // Category
    _validateNestedChoice(
      "applications",
      "selectedCategory",
      CategoryOptions.available,
      CategoryOptions.defaultCategory,
    );

    // Tracking
    final tracking = settings["tracking"];
    if (tracking is Map<String, dynamic>) {
      if (!TrackingModeOptions.available.contains(tracking["mode"] ?? '')) {
        tracking["mode"] = TrackingModeOptions.defaultMode;
      }

      tracking["idleTimeout"] = IdleTimeoutOptions.clamp(
        tracking["idleTimeout"] ?? IdleTimeoutOptions.defaultTimeout,
      );

      final double threshold =
          (tracking["audioThreshold"] as num?)?.toDouble() ?? 0.001;
      tracking["audioThreshold"] = threshold.clamp(0.0001, 0.1);

      tracking["monitorKeyboard"] ??= !_isMacOS;
    }
  }

  void _validateChoice(
    Map<String, dynamic>? map,
    String key,
    List<String> valid,
    String fallback,
  ) {
    if (map == null || !valid.contains(map[key])) {
      map?[key] = fallback;
    }
  }

  void _validateNestedChoice(
    String section,
    String key,
    List<String> valid,
    String fallback,
  ) {
    final map = settings[section];
    if (map is Map<String, dynamic> &&
        map.containsKey(key) &&
        !valid.contains(map[key])) {
      map[key] = fallback;
    }
  }

  void _mergeSettings(
      Map<String, dynamic> target, Map<String, dynamic> source) {
    for (final entry in source.entries) {
      final value = entry.value;
      final existing = target[entry.key];
      if (value is Map<String, dynamic> && existing is Map<String, dynamic>) {
        _mergeSettings(existing, value);
      } else {
        target[entry.key] = value;
      }
    }
  }

  void _saveSettings() {
    _prefs.setString(_storageKey, jsonEncode(settings));
  }

  // --------------------------------------------------------------------------
  // PUBLIC API — Read
  // --------------------------------------------------------------------------

  dynamic getSetting(String key) {
    dynamic current = settings;
    for (final k in key.split(".")) {
      if (current is Map && current.containsKey(k)) {
        current = current[k];
      } else {
        debugPrint("❌ ERROR: Setting not found: $key");
        return null;
      }
    }
    return current;
  }

  bool get requiresNotificationPermission => _isMacOS;

  List<String> getAvailableThemes() => ThemeOptions.available;
  List<Map<String, String>> getAvailableLanguages() =>
      LanguageOptions.available;
  List<String> getAvailableFocusModes() => FocusModeOptions.available;
  List<String> getAvailableCategories() => CategoryOptions.available;
  List<Map<String, dynamic>> getIdleTimeoutPresets() =>
      IdleTimeoutOptions.presets;
  List<Map<String, String>> getAvailableVoiceGenders() =>
      VoiceGenderOptions.available;
  List<String> getAvailableTrackingModes() => TrackingModeOptions.available;

  /// Get the "logical date" based on the reset hour setting.
  /// If current time is 2 AM and reset is 3 AM, it's considered "yesterday".
  DateTime getLogicalDate(DateTime date) {
    date = GuardianService.instance.adjust(date);
    final int resetHour = getSetting("tracking.resetHour") ?? 0;
    if (resetHour == 0) return DateTime(date.year, date.month, date.day);

    if (date.hour < resetHour) {
      final prev = date.addDays(-1);
      return DateTime(prev.year, prev.month, prev.day);
    }
    return DateTime(date.year, date.month, date.day);
  }

  // --------------------------------------------------------------------------
  // PUBLIC API — Write
  // --------------------------------------------------------------------------

  /// Set after startup so migrations and first-run defaults are never held
  /// back by the guardian gate.
  bool _guardActive = false;
  void activateGuardianGate() => _guardActive = true;

  void updateSetting(String key, dynamic value, [BuildContext? context]) {
    if (_guardActive && !GuardianService.instance.permitSettingChange(key)) {
      return;
    }
    updateSettingUnguarded(key, value);
    if (_guardActive) GuardianService.instance.onSettingChanged(key);
  }

  /// Writes without asking the guardian. Only the guardian service itself and
  /// startup code may use this.
  void updateSettingUnguarded(String key, dynamic value) {
    final keys = key.split(".");

    if (keys.length == 1) {
      if (!settings.containsKey(keys[0])) {
        debugPrint("❌ ERROR: Invalid setting: ${keys[0]}");
        return;
      }
      settings[keys[0]] = value;
    } else {
      _setNestedValue(keys, value);
    }

    _saveSettings();
    if (key == 'tracking.resetHour') _syncResetHourToExtension();
    _logSettingUpdate(keys[0], key, value);
  }

  /// The extension's service worker can't read this app's SharedPreferences, so
  /// the daily-reset hour is mirrored into chrome.storage for it to bucket
  /// usage under the same logical day the dashboard reads back.
  void _syncResetHourToExtension() {
    if (!kIsWeb) return;
    chromeStorageSet({
      'scolect_reset_hour': (getSetting('tracking.resetHour') as num?)?.toInt() ?? 0,
    });
  }

  void _setNestedValue(List<String> keys, dynamic value) {
    Map<String, dynamic> current = settings;
    for (int i = 0; i < keys.length - 1; i++) {
      final k = keys[i];
      final next = current[k];
      if (next is Map<String, dynamic>) {
        current = next;
      } else {
        final newMap = <String, dynamic>{};
        current[k] = newMap;
        current = newMap;
        debugPrint(
            "${next == null ? 'Creating missing' : 'Converting to map'}: $k");
      }
    }
    current[keys.last] = value;
  }

  void _logSettingUpdate(String root, String key, dynamic value) {
    switch (root) {
      case "notificationController":
        debugPrint("🔔 Updated notification setting: $key = $value");
        break;
      case "tracking":
        debugPrint("📊 Updated tracking setting: $key = $value");
        break;
    }
  }

  Future<void> saveSetting(String key, dynamic value) async {
    await _prefs.setString(key, value.toString());
  }

  // --------------------------------------------------------------------------
  // PUBLIC API — Theme
  // --------------------------------------------------------------------------

  void applyTheme(String themeName, BuildContext context) {
    final adaptive = AdaptiveTheme.of(context);
    switch (themeName) {
      case ThemeOptions.dark:
        adaptive.setDark();
        debugPrint("🎨 Theme set to Dark mode");
        break;
      case ThemeOptions.light:
        adaptive.setLight();
        debugPrint("🎨 Theme set to Light mode");
        break;
      default:
        adaptive.setSystem();
        debugPrint("🎨 Theme set to System default mode");
        break;
    }
  }

  void applyCurrentTheme(BuildContext context) {
    final theme = getSetting("theme.selected") ?? ThemeOptions.defaultTheme;
    applyTheme(theme, context);
  }

  // --------------------------------------------------------------------------
  // PUBLIC API — Bulk operations
  // --------------------------------------------------------------------------

  void enableAllNotifications() {
    settings["notifications"] = {
      "enabled": true,
      "focusMode": true,
      "screenTime": true,
      "appScreenTime": true,
    };
    (settings["limitsAlerts"] as Map<String, dynamic>)
      ..["sound"] = true
      ..["system"] = true;
    settings["focusModeSettings"]["enableSoundsNotifications"] = true;
    _saveSettings();
    debugPrint("🔔 All notifications enabled");
  }

  Future<void> resetSettings([BuildContext? context]) async {
    // Resetting would otherwise wipe the PIN and every limit in one click.
    final guardian = GuardianService.instance;
    final managed = _guardActive && guardian.isManaged;
    if (_guardActive && !guardian.check('reset_settings')) return;
    final keepGuardian = managed ? settings['guardian'] : null;
    settings = _buildDefaultSettings();
    // The guardian's own setup survives; everything else goes back to default.
    if (keepGuardian != null) settings['guardian'] = keepGuardian;
    _saveSettings();
    if (managed) guardian.seal();
    debugPrint("✅ Settings reset to default values");
    if (_isMacOS) {
      debugPrint("🍎 macOS detected — notifications reset to disabled");
    }
  }

  // --------------------------------------------------------------------------
  // ONBOARDING
  // --------------------------------------------------------------------------

  bool get onboardingCompleted =>
      _prefs.getBool("onboarding_completed") ?? false;

  Future<void> markOnboardingCompleted() async {
    await _prefs.setBool("onboarding_completed", true);
    debugPrint("✅ Onboarding marked as completed");
  }
}
