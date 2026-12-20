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
  static int get maxSteps => getInt('maxSteps', 8).clamp(1, 20);
  static String get instructions => getString('instructions');
  static String get activeProvider => getString('activeProvider');
  static String get activeModel => getString('activeModel');

  static String get profileName => getString('profileName');
  static String get profileAbout => getString('profileAbout');
  static bool get memoryEnabled => getBool('memoryEnabled', true);
  /// Saved chats older than this many days are removed (0 = keep).
  static int get autoDeleteDays => getInt('autoDeleteDays', 0).clamp(0, 3650);
  static bool get autoCompact => getBool('autoCompact', true);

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

  static void addConsent(String providerId) {
    final list = consented;
    if (!list.contains(providerId)) _set('consented', [...list, providerId]);
  }

  static void removeConsent(String providerId) =>
      _set('consented', consented.where((c) => c != providerId).toList());
}
