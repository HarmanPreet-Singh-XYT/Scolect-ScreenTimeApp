import 'package:flutter/foundation.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';

/// What happens once a category limit is reached.
///  * [alert] — notify only (the original behavior, and the default).
///  * [soft] — block with an overlay the user can dismiss or postpone.
///  * [hard] — block with an overlay that offers no way past it.
enum CategoryLimitAction { alert, soft, hard }

/// A daily time cap for a whole category of apps.
class CategoryLimit {
  final String id;
  final String category;
  final int minutes;
  final bool enabled;
  final CategoryLimitAction action;

  /// App ids that belong to the category but don't count toward this limit
  /// and are never blocked by it.
  final List<String> excluded;

  const CategoryLimit({
    required this.id,
    required this.category,
    required this.minutes,
    this.enabled = true,
    this.action = CategoryLimitAction.alert,
    this.excluded = const [],
  });

  Duration get limit => Duration(minutes: minutes);

  CategoryLimit copyWith({
    String? category,
    int? minutes,
    bool? enabled,
    CategoryLimitAction? action,
    List<String>? excluded,
  }) =>
      CategoryLimit(
        id: id,
        category: category ?? this.category,
        minutes: minutes ?? this.minutes,
        enabled: enabled ?? this.enabled,
        action: action ?? this.action,
        excluded: excluded ?? this.excluded,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'minutes': minutes,
        'enabled': enabled,
        'action': action.name,
        'excluded': excluded,
      };

  static CategoryLimit? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'], category = raw['category'], minutes = raw['minutes'];
    if (id is! String || category is! String || minutes is! num) return null;
    final excluded = raw['excluded'];
    return CategoryLimit(
      id: id,
      category: category,
      minutes: minutes.toInt(),
      enabled: raw['enabled'] != false,
      action: CategoryLimitAction.values.firstWhere(
        (a) => a.name == raw['action'],
        orElse: () => CategoryLimitAction.alert,
      ),
      excluded: excluded is List ? excluded.whereType<String>().toList() : const [],
    );
  }
}

enum LimitState { under, approaching, reached }

class CategoryLimitStatus {
  final CategoryLimit limit;
  final Duration used;
  final LimitState state;
  const CategoryLimitStatus(this.limit, this.used, this.state);
}

/// Daily per-category limits. Each raises alerts, and can also block the apps
/// in its category once reached (see [CategoryLimitAction]).
class CategoryLimits extends ChangeNotifier {
  CategoryLimits({List<CategoryLimit> Function()? source})
      : _source = source ?? _settingsSource;

  static final CategoryLimits instance = CategoryLimits();

  static const String settingKey = 'categoryLimits';
  static const double approachingThreshold = 0.9;
  static const int maxMinutes = 24 * 60;

  final List<CategoryLimit> Function() _source;

  static List<CategoryLimit> _settingsSource() {
    final raw = SettingsManager().getSetting(settingKey);
    if (raw is! List) return const [];
    return raw.map(CategoryLimit.fromJson).whereType<CategoryLimit>().toList();
  }

  List<CategoryLimit> get limits => List.unmodifiable(_source());

  bool get hasActiveLimits =>
      _source().any((l) => l.enabled && l.minutes > 0 && l.category.trim().isNotEmpty);

  /// Call after the stored limits change.
  void refresh() => notifyListeners();

  static String _norm(String c) => c.trim().toLowerCase();

  /// Whether any enabled limit can block apps (not just alert).
  bool get hasBlockingLimits => _source().any((l) =>
      l.enabled &&
      l.minutes > 0 &&
      l.action != CategoryLimitAction.alert &&
      l.category.trim().isNotEmpty);

  /// Time today per category (lower-cased key) and app, native apps only.
  static Map<String, Map<String, Duration>> usageByCategoryApp(
      AppDataStore store, DateTime day) {
    final usage = <String, Map<String, Duration>>{};
    for (final appId in store.allAppNames) {
      if (appId.startsWith('web:')) continue;
      final spent = store.getAppUsage(appId, day)?.timeSpent ?? Duration.zero;
      if (spent == Duration.zero) continue;
      final category = store.getAppMetadata(appId)?.category ?? 'Uncategorized';
      (usage[_norm(category)] ??= {})[appId] = spent;
    }
    return usage;
  }

  /// Time today per category (lower-cased key), native apps only.
  static Map<String, Duration> usageByCategory(AppDataStore store, DateTime day) {
    return {
      for (final e in usageByCategoryApp(store, day).entries)
        e.key: e.value.values.fold(Duration.zero, (a, b) => a + b),
    };
  }

  /// Status of every active limit given `usage` (keys from [usageByCategory]).
  /// Pass [perApp] (from [usageByCategoryApp]) so apps a limit excludes are
  /// left out of its total.
  List<CategoryLimitStatus> evaluate(Map<String, Duration> usage,
      {Map<String, Map<String, Duration>>? perApp}) {
    final result = <CategoryLimitStatus>[];
    for (final l in _source()) {
      if (!l.enabled || l.minutes <= 0 || l.category.trim().isEmpty) continue;
      var used = usage[_norm(l.category)] ?? Duration.zero;
      final apps = perApp?[_norm(l.category)];
      if (apps != null) {
        for (final id in l.excluded) {
          used -= apps[id] ?? Duration.zero;
        }
      }
      final state = used >= l.limit
          ? LimitState.reached
          : (used.inSeconds >= l.limit.inSeconds * approachingThreshold
              ? LimitState.approaching
              : LimitState.under);
      result.add(CategoryLimitStatus(l, used, state));
    }
    return result;
  }

  /// The reached, blocking limit that applies to [appId] today, or null.
  /// An app is covered when its category matches and the limit doesn't
  /// exclude it; when several apply the hard one wins.
  CategoryLimitStatus? blockingStatusFor(
      AppDataStore store, String appId, DateTime day) {
    if (!hasBlockingLimits || appId.startsWith('web:')) return null;
    final category = store.getAppMetadata(appId)?.category;
    if (category == null) return null;

    final candidates = _source().where((l) =>
        l.enabled &&
        l.action != CategoryLimitAction.alert &&
        _norm(l.category) == _norm(category) &&
        !l.excluded.contains(appId));
    if (candidates.isEmpty) return null;

    final perApp = usageByCategoryApp(store, day);
    final total = {
      for (final e in perApp.entries)
        e.key: e.value.values.fold(Duration.zero, (a, b) => a + b),
    };
    final reached = evaluate(total, perApp: perApp).where((s) =>
        s.state == LimitState.reached &&
        candidates.any((c) => c.id == s.limit.id));
    CategoryLimitStatus? best;
    for (final s in reached) {
      if (best == null || s.limit.action == CategoryLimitAction.hard) best = s;
    }
    return best;
  }
}
