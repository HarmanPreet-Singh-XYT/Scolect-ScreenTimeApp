import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/data_controllers/alerts_limits_data_controller.dart';
import 'package:screentime/sections/controller/focus_mode_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/utils/category_rules.dart';

/// Snapshot of the focus timer for tools and undo.
class McpFocusState {
  final bool running;
  final bool idle;
  final String phase; // idle | work | short_break | long_break
  final int secondsRemaining;
  const McpFocusState(this.running, this.idle, this.phase, this.secondsRemaining);
}

/// The few ways assistants may change Scolect. A seam so tests can record
/// calls, and so every change goes through the same controllers the UI uses
/// (keeping the UI, limits engine and extension in sync).
abstract class McpActions {
  Future<bool> setLimit(String key, Duration limit);
  Future<bool> setCategory(String key, String category, bool productive);

  /// Hides an app or website from the user's lists (never the reverse for
  /// anything private; privacy flags are not reachable from here).
  Future<bool> setHidden(String key, bool hidden);

  Duration get overallLimit;
  bool get overallEnabled;
  void setOverallLimit(Duration limit, bool enabled);

  /// Current value of a limit or category, used to refuse a stale undo.
  List<CategoryRule> get categoryRules;
  void saveCategoryRules(List<CategoryRule> rules);

  McpFocusState get focus;
  void focusStart();
  void focusPause();
  void focusResume();
  void focusStop();
  void focusBreak({required bool long});
}

class AppActions implements McpActions {
  ScreenTimeDataController get _limits => ScreenTimeDataController();
  PomodoroTimerService get _timer => PomodoroTimerService.instance;

  @override
  Future<bool> setLimit(String key, Duration limit) =>
      _limits.updateAppLimit(key, limit, limit > Duration.zero);

  @override
  Future<bool> setCategory(String key, String category, bool productive) async {
    final ok = await _limits.updateAppCategory(key, category, productive);
    // A website's category is also stored per browser; keep them in step, as
    // the app does when a site is edited for "all browsers".
    if (ok && key.startsWith('web:') && !key.contains('::')) {
      final store = AppDataStore();
      for (final name in store.allAppNames) {
        if (name.startsWith('$key::')) {
          await store.updateAppMetadata(name, category: category, isProductive: productive);
        }
      }
    }
    return ok;
  }

  @override
  Future<bool> setHidden(String key, bool hidden) async {
    final store = AppDataStore();
    var ok = await store.updateAppMetadata(key, isVisible: !hidden);
    if (key.startsWith('web:') && !key.contains('::')) {
      for (final name in store.allAppNames) {
        if (name.startsWith('$key::')) {
          ok = await store.updateAppMetadata(name, isVisible: !hidden) && ok;
        }
      }
    }
    return ok;
  }

  @override
  Duration get overallLimit => _limits.overallLimit;
  @override
  bool get overallEnabled => _limits.overallLimitEnabled;
  @override
  void setOverallLimit(Duration limit, bool enabled) =>
      _limits.updateOverallLimit(limit, enabled);

  @override
  List<CategoryRule> get categoryRules => CategoryRules.instance.rules;
  @override
  void saveCategoryRules(List<CategoryRule> rules) {
    SettingsManager().updateSetting(
        CategoryRules.settingKey, rules.map((r) => r.toJson()).toList());
    CategoryRules.instance.refresh();
  }

  @override
  McpFocusState get focus {
    final idle = _timer.currentState == TimerState.idle;
    final phase = switch (_timer.currentState) {
      TimerState.idle => 'idle',
      TimerState.work => 'work',
      TimerState.shortBreak => 'short_break',
      TimerState.longBreak => 'long_break',
    };
    return McpFocusState(_timer.isRunning, idle, phase, _timer.secondsRemaining);
  }

  @override
  void focusStart() {
    // The timer only learns the user's durations when the Focus page is first
    // opened in a launch. Without this, a session started by an assistant
    // before that would run with built-in defaults instead of their settings.
    final s = SettingsManager();
    int minutes(String key) {
      final v = s.getSetting('focusModeSettings.$key');
      return v is num && v >= 1 && v <= 240 ? v.toInt() : 0;
    }

    final work = minutes('workDuration');
    final short = minutes('shortBreak');
    final long = minutes('longBreak');
    _timer.updateConfig(
      workDuration: work == 0 ? null : work,
      shortBreakDuration: short == 0 ? null : short,
      longBreakDuration: long == 0 ? null : long,
    );
    _timer.startWorkSession();
  }
  @override
  void focusPause() => _timer.pauseTimer();
  @override
  void focusResume() => _timer.resumeTimer();
  @override
  void focusStop() => _timer.resetTimer();
  @override
  void focusBreak({required bool long}) =>
      long ? _timer.startLongBreak() : _timer.startShortBreak();
}
