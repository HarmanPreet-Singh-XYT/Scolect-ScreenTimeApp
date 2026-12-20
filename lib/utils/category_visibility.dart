import 'package:flutter/foundation.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';

/// How a whole category is treated across the app.
///
///  * [normal] — the default; items follow their own private / visible flags.
///  * [private] — every item in the category behaves as private (only shown
///    with private mode unlocked).
///  * [hidden] — every item in the category behaves as hidden, which the app
///    already treats as "not shown and not tracked".
enum CategoryVisibility { normal, private, hidden }

/// Per-category visibility, applied as an overlay when app metadata is read.
/// Nothing is written to individual items, so setting a category back to
/// [CategoryVisibility.normal] restores every item exactly as it was.
class CategoryVisibilities extends ChangeNotifier {
  CategoryVisibilities({Map<String, String> Function()? source})
      : _source = source ?? _settingsSource;

  static final CategoryVisibilities instance = CategoryVisibilities();

  static const String settingKey = 'categoryVisibility';

  final Map<String, String> Function() _source;

  static Map<String, String> _settingsSource() {
    final raw = SettingsManager().getSetting(settingKey);
    if (raw is! Map) return const {};
    return {
      for (final e in raw.entries)
        if (e.key is String && e.value is String) e.key as String: e.value as String,
    };
  }

  static String _norm(String c) => c.trim().toLowerCase();

  /// Configured categories (original spelling) with a non-normal visibility.
  Map<String, CategoryVisibility> get configured => {
        for (final e in _source().entries)
          if (_parse(e.value) != CategoryVisibility.normal)
            e.key: _parse(e.value),
      };

  CategoryVisibility of(String category) {
    final source = _source();
    if (source.isEmpty) return CategoryVisibility.normal;
    final key = _norm(category);
    for (final e in source.entries) {
      if (_norm(e.key) == key) return _parse(e.value);
    }
    return CategoryVisibility.normal;
  }

  static CategoryVisibility _parse(String v) => switch (v) {
        'private' => CategoryVisibility.private,
        'hidden' => CategoryVisibility.hidden,
        _ => CategoryVisibility.normal,
      };

  /// Persists [visibility] for [category]; normal removes the entry.
  void set(String category, CategoryVisibility visibility) {
    final name = category.trim();
    if (name.isEmpty) return;
    final next = {
      for (final e in _source().entries)
        if (_norm(e.key) != _norm(name)) e.key: e.value,
      if (visibility != CategoryVisibility.normal) name: visibility.name,
    };
    SettingsManager().updateSetting(settingKey, next);
    notifyListeners();
  }
}
