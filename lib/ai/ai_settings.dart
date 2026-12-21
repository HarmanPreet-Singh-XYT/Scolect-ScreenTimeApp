import 'ai_models.dart';
import 'package:flutter/foundation.dart';

import '../sections/controller/settings_data_controller.dart';

/// Typed access to the `ai.*` settings.
class AiSettings {
  AiSettings._();

  static Object? _get(String key) {
    try {
      return SettingsManager().getSetting('ai.$key');
    } catch (_) {
      return null;
    }
  }

  static void _set(String key, Object? value) {
    try {
      SettingsManager().updateSetting('ai.$key', value);
    } catch (e) {
      debugPrint('⚠️ AI setting not saved: $e');
    }
  }

  static bool getBool(String key, bool fallback) {
    final v = _get(key);
    return v is bool ? v : fallback;
  }

  static int getInt(String key, int fallback) {
    final v = _get(key);
    return v is num ? v.toInt() : fallback;
  }

  static String getString(String key) {
    final v = _get(key);
    return v is String ? v : '';
  }

  static void setValue(String key, Object? value) => _set(key, value);

  static bool get saveHistory => getBool('saveHistory', true);
  static bool get showToolCalls => getBool('showToolCalls', true);
  static bool get showThinking => getBool('showThinking', true);
  static bool get showTokens => getBool('showTokens', true);
  static bool get showStarters => getBool('showStarters', true);
  static bool get showFollowUps => getBool('showFollowUps', true);
  static int get maxSteps => getInt('maxSteps', 8).clamp(1, 20);
  static String get instructions => getString('instructions');
  static String get activeProvider => getString('activeProvider');
  static String get activeModel => getString('activeModel');

  static const String defaultAgentName = 'Scolect';
  static String get agentName {
    final v = getString('agentName').replaceAll(RegExp(r'\s+'), ' ').trim();
    if (v.isEmpty) return defaultAgentName;
    return v.length > 40 ? v.substring(0, 40) : v;
  }
  static String get persona => getString('persona');
  static String get personaCustom {
    final v = getString('personaCustom').trim();
    return v.length > 400 ? v.substring(0, 400) : v;
  }

  static String get profileName => getString('profileName');
  static String get profileAbout => getString('profileAbout');
  static bool get memoryEnabled => getBool('memoryEnabled', true);
  /// Saved chats older than this many days are removed (0 = keep).
  static int get autoDeleteDays => getInt('autoDeleteDays', 0).clamp(0, 3650);
  static bool get autoCompact => getBool('autoCompact', true);
  static const List<int> contextWindowOptions = [
    0,
    8000,
    16000,
    32000,
    64000,
    128000,
    200000,
    1000000,
  ];
  /// 0 = detect from the selected model; otherwise the token window to use.
  static int get contextWindow {
    final v = getInt('contextWindow', 0);
    return contextWindowOptions.contains(v) ? v : 0;
  }

  /// 'auto' (the model's own default) or one of [AiEffort]'s names.
  static AiEffort? get effort {
    final v = getString('effort');
    for (final e in AiEffort.values) {
      if (e.name == v) return e;
    }
    return null;
  }

  static const int memoryLimit = 40;
  static const int memoryItemMax = 300;

  static List<String> get memory {
    final v = _get('memory');
    return v is List ? v.whereType<String>().toList() : <String>[];
  }

  static void setMemory(List<String> items) => _set('memory', [
        for (final m in items)
          if (m.trim().isNotEmpty) m.trim().substring(0, m.trim().length.clamp(0, memoryItemMax)),
      ].take(memoryLimit).toList());

  static List<String> get consented {
    final v = _get('consented');
    return v is List ? v.whereType<String>().toList() : <String>[];
  }

  static bool get disclaimerAcknowledged =>
      getBool('disclaimerAcknowledged', false);

  static void acknowledgeDisclaimer() => _set('disclaimerAcknowledged', true);

  static void addConsent(String providerId) {
    final list = consented;
    if (!list.contains(providerId)) _set('consented', [...list, providerId]);
  }

  static void removeConsent(String providerId) =>
      _set('consented', consented.where((c) => c != providerId).toList());
}
