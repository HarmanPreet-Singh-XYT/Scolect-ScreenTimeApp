import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/l10n/app_localizations_en.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_change.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_features.dart';
import 'package:screentime/mcp/mcp_guard.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_protocol.dart';
import 'package:screentime/mcp/mcp_tools.dart';
import 'package:screentime/mcp/mcp_write_tools.dart';
import 'package:screentime/sections/controller/data_controllers/personalization/habit_profile_models.dart';
import 'package:screentime/sections/controller/data_controllers/personalization/insight_models.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';
import 'package:screentime/utils/category_limits.dart';
import 'package:screentime/utils/device_snapshot.dart';
import 'package:screentime/utils/manual_log.dart';
import 'package:screentime/utils/privacy_filters.dart';

import 'mcp_tools_test.dart' show FakeSource, md, rec;
import 'mcp_write_test.dart' show FakeActions;

/// In-memory stand-in for the app's feature controllers.
class FakeFeatures implements McpFeatures {
  @override
  bool trayHasPopup = true;

  FakeFeatures(this.source, this.settings);
  final FakeSource source;
  final Map<String, Object?> settings;

  List<CategoryLimit> limits = [];
  Map<String, String> visibility = {};
  List<ManualEntry> manual = [];
  RunningStopwatch? sw;
  List<Insight> insightList = [];
  HabitProfile? habit;
  List<DeviceSnapshot> devicePeers = [];
  List<String> blocked = [];
  List<String> customs = [];
  final List<String> dismissed = [];
  int _n = 0;
  String blocking = 'none';
  int? idle;

  @override
  List<CategoryLimit> get categoryLimits => List.unmodifiable(limits);
  @override
  List<CategoryLimitStatus> categoryLimitStatuses() => [
        for (final l in limits)
          if (l.enabled) CategoryLimitStatus(l, const Duration(minutes: 30), LimitState.under),
      ];
  @override
  void saveCategoryLimits(List<CategoryLimit> l) => limits = l;
  @override
  Map<String, String> get categoryVisibility => visibility;
  @override
  void setCategoryVisibility(String category, String v) {
    visibility.removeWhere((k, _) => k.toLowerCase() == category.toLowerCase());
    if (v != 'normal') visibility[category] = v;
  }

  @override
  List<PrivacyFilterRule> get privacyFilters =>
      [const PrivacyFilterRule(id: 'a', pattern: 'secret-project')];
  @override
  List<ManualEntry> get manualEntries => manual;
  @override
  RunningStopwatch? get stopwatch => sw;
  @override
  Future<ManualEntry?> addManual(String label, DateTime start, Duration d) async {
    final e = ManualEntry(id: 'm${_n++}', label: label, start: start, seconds: d.inSeconds);
    manual = [e, ...manual];
    return e;
  }

  @override
  Future<void> deleteManual(String id) async => manual = [for (final e in manual) if (e.id != id) e];
  @override
  Future<bool> startStopwatch(String label) async {
    sw = RunningStopwatch(label, DateTime.now());
    return true;
  }

  @override
  Future<ManualEntry?> stopStopwatch() async {
    final r = sw!;
    sw = null;
    return addManual(r.label, r.start, const Duration(minutes: 5));
  }

  @override
  Future<void> discardStopwatch() async => sw = null;
  @override
  bool get deviceSyncEnabled => devicePeers.isNotEmpty;
  @override
  DateTime? get devicesSyncedAt => null;
  @override
  String get thisDeviceName => 'Laptop';
  @override
  List<DeviceSnapshot> get peers => devicePeers;
  @override
  Future<List<Insight>> insights() async => [for (final i in insightList) if (!dismissed.contains(i.id)) i];
  @override
  Future<HabitProfile?> habitProfile() async => habit;
  @override
  Future<WeeklyStory?> weeklyStory() async => WeeklyStory(
      weekNumber: 10, headline: 'Quiet week', progressNote: 'Less time in Diary', improvementArea: null);
  @override
  Future<void> dismissInsight(String id) async => dismissed.add(id);
  @override
  List<String> blockedSites() => blocked;
  @override
  Object? getSetting(String key) => settings[key];
  @override
  void setSetting(String key, Object? value) => settings[key] = value;
  @override
  void addCustomCategory(String name) => customs.add(name);
  @override
  void removeCustomCategory(String name) => customs.remove(name);
  @override
  Future<bool> renameItem(String key, String name) async {
    final m = source.meta[key]!;
    source.meta[key] = key.startsWith('web:') ? m.copyWith(siteName: name) : m.copyWith(displayName: name);
    return true;
  }

  @override
  Future<bool> setPrivate(String key, bool v) async {
    source.meta[key] = source.meta[key]!.copyWith(isPrivate: v);
    return true;
  }

  @override
  Future<bool> renameBrowser(String id, String name) async {
    source.browserList = [
      for (final b in source.browserList)
        b.id == id
            ? McpBrowser(id: b.id, label: name, detected: b.detected, firstSeen: b.firstSeen, lastSeen: b.lastSeen)
            : b,
    ];
    return true;
  }

  @override
  Future<void> setIdleTimeout(int s) async {
    idle = s;
    settings['tracking.idleTimeout'] = s;
  }

  @override
  String get blockingBehavior => blocking;
  @override
  void setBlockingBehavior(String v) {
    blocking = v;
    settings['limitsAlerts.blockingBehavior'] = v;
  }
}

const _caller = McpCaller(id: 'c1', name: 'Claude');

void main() {
  final today = DateTime(2026, 3, 11);
  late Map<String, Object?> settings;
  late McpPolicy policy;
  late FakeSource source;
  late FakeFeatures f;
  late FakeActions actions;
  late McpApprovals approvals;
  late McpChangeLog changes;

  McpDataReader reader() => McpDataReader(source, policy);
  McpWriteTools writes() => McpWriteTools(
        reader: reader(),
        policy: policy,
        actions: actions,
        approvals: approvals,
        changes: changes,
        features: f,
        limiter: McpRateLimiter(maxPerWindow: 200),
      );

  Future<Json> read(String name, [Json args = const {}]) async {
    final t = McpTools(reader(), policy, features: f, categoryRules: () => [
          for (final r in actions.categoryRules)
            (id: r.id, pattern: r.pattern, category: r.category, enabled: r.enabled),
        ]).build().firstWhere((x) => x.name == name);
    return await t.handler(args, _caller);
  }

  Future<Json> write(String name, Json args) async {
    final t = writes().build().firstWhere((x) => x.name == name);
    return await t.handler(args, _caller);
  }

  void approveAll() {
    approvals.addListener(() {
      for (final r in approvals.pending) {
        approvals.decide(r.id, McpDecision.once);
      }
    });
  }

  McpChangeEntry last() => changes.entries.first;

  setUp(() {
    settings = {
      'mcp.enabled': true,
      'mcp.allowWrites': true,
      'mcp.scope.rangeDays': 365,
      // the careful tools start off; tests that use them switch them on
      'mcp.tools': {for (final n in McpPolicy.carefulTools) n: 'ask'},
    };
    policy = McpPolicy(read: (k) => settings[k]);
    approvals = McpApprovals(timeout: const Duration(milliseconds: 100));
    changes = McpChangeLog();
    source = FakeSource({
      'com.code.Editor': [rec(today, 600)],
      'com.chat.Slack': [rec(today, 300)],
      'com.secret.Diary': [rec(today, 900)],
      'web:github.com': [rec(today, 200)],
    }, {
      'com.code.Editor': md('Development'),
      'com.chat.Slack': md('Social'),
      'com.secret.Diary': md('Personal', isPrivate: true),
      'web:github.com': md('Development'),
    }, today: today, settings: settings, browserList: [
      McpBrowser(id: 'b1', label: 'Work Chrome', detected: 'Chrome', firstSeen: today, lastSeen: today),
    ]);
    f = FakeFeatures(source, settings);
    actions = FakeActions(source);
    approveAll();
  });

  group('read tools', () {
    test('category limits show state and hide excluded apps that are not visible', () async {
      f.limits = [
        const CategoryLimit(id: 'l1', category: 'Hobby', minutes: 60, action: CategoryLimitAction.soft, excluded: [
          'com.chat.Slack',
          'com.secret.Diary',
        ]),
      ];
      final r = await read('list_category_limits');
      final row = (r['limits'] as List).first as Map;
      expect(row['whenReached'], 'soft');
      expect(row['percentUsed'], 50);
      expect(row['state'], 'under');
      expect(row['excludedApps'], ['Slack']);
    });

    test('visibility, filters and settings are reported without leaking patterns', () async {
      f.visibility = {'Personal': 'hidden', 'Secret': 'private'};
      final vis = await read('get_category_visibility');
      expect(vis['hiddenCategories'], 1);
      expect(vis['privateCategories'], 1);
      expect('$vis'.contains('Secret'), false); // names are never shared
      final r = await read('list_privacy_filters');
      expect(r['count'], 1);
      expect('$r'.contains('secret-project'), false);
      settings['tracking.idleTimeout'] = 120;
      settings['focusModeSettings.workDuration'] = 25.0;
      settings['dailyDigest.enabled'] = true;
      expect((await read('get_tracking_settings'))['idleTimeoutSeconds'], 120);
      expect((await read('get_focus_settings'))['workMinutes'], 25);
      expect((await read('get_daily_digest'))['enabled'], true);
    });

    test('insights need enough history and drop ones that mention hidden items', () async {
      f.insightList = [
        Insight(id: 'i1', title: 'Heavy Slack use', body: 'x', type: InsightType.streak, severity: InsightSeverity.neutral, generatedAt: today),
        Insight(id: 'i2', title: 'Diary after dinner', body: 'x', type: InsightType.timeOfDayFocus, severity: InsightSeverity.warning, generatedAt: today),
      ];
      settings['mcp.scope.rangeDays'] = 30;
      expect(() => read('get_insights'), throwsA(isA<McpToolException>()));
      settings['mcp.scope.rangeDays'] = 90;
      final r = await read('get_insights');
      expect((r['insights'] as List).map((e) => e['id']), ['i1']);
      expect(r['note'], isNotNull);
    });

    test('habit profile and weekly story hide private app names', () async {
      f.habit = HabitProfile(
        chronotype: Chronotype.nightOwl,
        workStyle: WorkStyle.deepFocus,
        mostCommonDistractionApp: 'Diary',
        avgFocusSessionLength: const Duration(minutes: 20),
        bestDayOfWeek: 2,
        worstDayOfWeek: 6,
        avgDailyScreenTime: const Duration(hours: 3),
        avgProductivityScore: 62.5,
        daysAnalyzed: 80,
        computedAt: today,
        peakFocusStartHour: 9,
        peakFocusEndHour: 11,
      );
      final h = await read('get_habit_profile');
      expect(h.containsKey('mostCommonDistraction'), false);
      expect(h['chronotype'], 'nightOwl');
      expect(h['bestWeekday'], 'Tuesday');
      final s = await read('get_weekly_story');
      expect(s['headline'], 'Quiet week');
      expect(s['progressNote'], isNull);
    });

    test('manual log and other devices are off until their scope is allowed', () {
      for (final n in ['get_manual_log', 'list_devices', 'get_device_usage']) {
        final t = McpTools(reader(), policy, features: f).build().firstWhere((x) => x.name == n);
        expect(policy.isToolEnabled(t, _caller), false, reason: n);
      }
      settings['mcp.scope.manualLog'] = true;
      settings['mcp.scope.devices'] = true;
      for (final n in ['get_manual_log', 'list_devices', 'get_device_usage']) {
        final t = McpTools(reader(), policy, features: f).build().firstWhere((x) => x.name == n);
        expect(policy.isToolEnabled(t, _caller), true, reason: n);
      }
    });

    test('the manual log is cleaned and totals per label', () async {
      f.manual = [
        ManualEntry(id: 'a', label: 'Meeting\nnow', start: DateTime(2026, 3, 11, 9), seconds: 3600),
        ManualEntry(id: 'b', label: 'Meeting\nnow', start: DateTime(2026, 3, 11, 13), seconds: 1800),
      ];
      f.sw = RunningStopwatch('Reading', DateTime.now());
      final r = await read('get_manual_log', {'range': 'today'});
      expect(r['count'], 2);
      expect(r['total'], McpTools.formatSeconds(5400));
      expect((r['totalsByLabel'] as List).first['label'].contains('\n'), false);
      expect(r['stopwatch']['label'], 'Reading');
    });

    test('device usage hides apps this connection cannot see', () async {
      f.devicePeers = [
        DeviceSnapshot(
          deviceId: 'a' * 32,
          deviceName: 'Desktop',
          updatedAt: today,
          days: {
            DeviceSnapshot.dayKey(today): [
              const SnapshotApp('Slack', 'Social', 100, {}),
              const SnapshotApp('Diary', 'Personal', 500, {}),
            ],
          },
        ),
      ];
      final r = await read('get_device_usage', {'range': 'today'});
      final d = (r['devices'] as List).first as Map;
      expect((d['topApps'] as List).map((e) => e['name']), ['Slack']);
      expect(d['days'][0]['time'], McpTools.formatSeconds(100)); // totals leave out what the list hides
      expect(((await read('list_devices'))['devices'] as List).length, 1);
      expect(() => read('get_device_usage', {'device': 'nope'}), throwsA(isA<McpToolException>()));
    });

    test('blocked sites and extension status', () async {
      f.blocked = ['github.com'];
      source.meta['web:github.com'] = md('Development', isPrivate: true);
      expect((await read('list_blocked_sites'))['count'], 0);
      source.meta['web:github.com'] = md('Development');
      expect((await read('list_blocked_sites'))['sites'], ['github.com']);
      settings['browserExtensionEnabled'] = true;
      final e = await read('get_extension_status');
      expect(e['browserTrackingOn'], true);
      expect((e['browsers'] as List).first['name'], 'Work Chrome');
    });
  });

  test('daily totals name the busiest and lightest day', () async {
    final d1 = DateTime(2026, 3, 9), d2 = DateTime(2026, 3, 10);
    source = FakeSource({
      'com.a.A': [rec(d1, 100), rec(d2, 700), rec(today, 300)],
    }, {'com.a.A': md('Work')}, today: today, settings: settings);
    final r = await read('get_daily_totals', {'from': '2026-03-09', 'to': '2026-03-11'});
    expect(r['busiestDay']['date'], '2026-03-10');
    expect(r['lightestDay']['date'], '2026-03-09');
  });

  group('category limits', () {
    test('create soft limit, refuse hard, undo, and refuse a stale undo', () async {
      await write('set_category_limit', {'category': 'Hobby', 'minutes': 45, 'action': 'soft'});
      expect(f.limits.single.action, CategoryLimitAction.soft);
      expect(f.limits.single.minutes, 45);
      await expectLater(write('set_category_limit', {'category': 'Hobby', 'minutes': 45, 'action': 'hard'}),
          throwsA(isA<McpToolException>()));
      // user edits it, so the undo must refuse
      f.limits = [f.limits.single.copyWith(minutes: 99)];
      await changes.undo(last());
      expect(last().noteCode, 'stale_value');
      expect(f.limits.single.minutes, 99);
      // restore the assistant's value and undo for real
      f.limits = [f.limits.single.copyWith(minutes: 45)];
      await changes.undo(last());
      expect(f.limits, isEmpty);
    });

    test('a hard limit can never be edited, removed or excluded from by an assistant', () async {
      f.limits = [const CategoryLimit(id: 'h', category: 'Hobby', minutes: 30, action: CategoryLimitAction.hard)];
      for (final c in [
        () => write('set_category_limit', {'category': 'Hobby', 'minutes': 120}),
        () => write('delete_category_limit', {'category': 'Hobby'}),
        () => write('exclude_from_category_limit', {'category': 'Hobby', 'app': 'Slack', 'excluded': true}),
      ]) {
        await expectLater(c(), throwsA(isA<McpToolException>()));
      }
      expect(f.limits.single.minutes, 30);
    });

    test('delete and exclude work on soft limits and undo', () async {
      f.limits = [const CategoryLimit(id: 's', category: 'Hobby', minutes: 30, action: CategoryLimitAction.soft)];
      await write('exclude_from_category_limit', {'category': 'Hobby', 'app': 'Slack', 'excluded': true});
      expect(f.limits.single.excluded, ['com.chat.Slack']);
      await changes.undo(last());
      expect(f.limits.single.excluded, isEmpty);
      await write('delete_category_limit', {'category': 'Hobby'});
      expect(f.limits, isEmpty);
      await changes.undo(last());
      expect(f.limits.single.id, 's');
      expect((await write('delete_category_limit', {'category': 'Nothing'}))['applied'], false);
    });

    test('limits for unknown categories and silly values are refused', () async {
      await expectLater(write('set_category_limit', {'category': 'Nope', 'minutes': 5}), throwsA(isA<McpToolException>()));
      await expectLater(write('set_category_limit', {'category': 'Hobby', 'minutes': 0}), throwsA(isA<McpToolException>()));
      await expectLater(write('set_category_limit', {'category': 'Hobby', 'minutes': 5, 'action': 'x'}), throwsA(isA<McpToolException>()));
    });
  });

  group('concealed categories', () {
    test('limits and rules cannot probe a private or hidden category', () async {
      f.limits = [const CategoryLimit(id: 'x', category: 'Hobby', minutes: 30, action: CategoryLimitAction.soft)];
      f.visibility = {'Hobby': 'private'};
      expect((await read('list_category_limits'))['count'], 0);
      for (final c in [
        () => write('set_category_limit', {'category': 'Hobby', 'minutes': 5}),
        () => write('add_category_rule', {'contains': 'zoom', 'category': 'Hobby'}),
      ]) {
        await expectLater(c(), throwsA(isA<McpToolException>()));
      }
      expect((await write('delete_category_limit', {'category': 'Hobby'}))['applied'], false);
      expect(f.limits.length, 1);
    });

    test('a limit the user added while a change waited is not duplicated or overwritten', () async {
      f.limits = [];
      // approval arrives late: the user adds their own limit in the meantime
      approvals.addListener(() {
        f.limits = [const CategoryLimit(id: 'u', category: 'Hobby', minutes: 99, action: CategoryLimitAction.alert)];
      });
      await write('set_category_limit', {'category': 'Hobby', 'minutes': 10}).catchError((_) => <String, dynamic>{});
      expect(f.limits.length, 1);
      expect(f.limits.single.minutes, 99);
    });

    test('numbers that are not finite are refused, not crashed on', () async {
      await expectLater(write('add_manual_entry', {'label': 'x', 'minutes': double.infinity}), throwsA(isA<McpToolException>()));
      await expectLater(write('set_idle_timeout', {'seconds': double.nan}), throwsA(isA<McpToolException>()));
    });
  });

  group('manual log', () {
    test('add, undo, delete and restore', () async {
      final r = await write('add_manual_entry', {'label': '  Reading  ', 'minutes': 30});
      expect(r['applied'], true);
      expect(f.manual.single.label, 'Reading');
      expect(f.manual.single.seconds, 1800);
      await changes.undo(last());
      expect(f.manual, isEmpty);
      await write('add_manual_entry', {'label': 'Walk', 'minutes': 20, 'endedMinutesAgo': 60});
      final id = f.manual.single.id;
      await write('delete_manual_entry', {'id': id});
      expect(f.manual, isEmpty);
      await changes.undo(last());
      expect(f.manual.single.label, 'Walk');
      await expectLater(write('delete_manual_entry', {'id': 'nope'}), throwsA(isA<McpToolException>()));
    });

    test('stopwatch start, stop and no-ops', () async {
      expect((await write('stop_stopwatch', {}))['applied'], false);
      await write('start_stopwatch', {'label': 'Study'});
      expect(f.sw?.label, 'Study');
      expect((await write('start_stopwatch', {'label': 'Other'}))['applied'], false);
      await write('stop_stopwatch', {});
      expect(f.sw, isNull);
      expect(f.manual.single.label, 'Study');
    });
  });

  group('settings tools', () {
    test('focus settings are stored as numbers the Focus page expects, and undo', () async {
      settings['focusModeSettings.workDuration'] = 25.0;
      await write('set_focus_settings', {'workMinutes': 50, 'autoStart': true});
      expect(settings['focusModeSettings.workDuration'], 50.0);
      expect(settings['focusModeSettings.workDuration'], isA<double>());
      expect(settings['focusModeSettings.autoStart'], true);
      await changes.undo(last());
      expect(settings['focusModeSettings.workDuration'], 25.0);
      expect((await write('set_focus_settings', {'workMinutes': 25}))['applied'], false);
      await expectLater(write('set_focus_settings', {}), throwsA(isA<McpToolException>()));
      await expectLater(write('set_focus_settings', {'workMinutes': 999}), throwsA(isA<McpToolException>()));
    });

    test('tray settings change, undo and never leave Exit unreachable', () async {
      await write('set_tray_settings', {'doubleClick': 'menu'});
      expect(settings['trayDoubleClickAction'], 'menu');
      expect((await read('get_tray_settings'))['doubleClick'], 'menu');
      await changes.undo(last());
      expect(settings['trayDoubleClickAction'], isNot('menu'));
      await expectLater(
          write('set_tray_settings',
              {'click': 'open_app', 'doubleClick': 'nothing', 'rightClick': 'nothing'}),
          throwsA(isA<McpToolException>()));
      await expectLater(
          write('set_tray_settings', {'quickView': false, 'click': 'quick_view'}),
          throwsA(isA<McpToolException>()));
    });

    test('alert, notification and digest settings change and undo; a stale undo is refused', () async {
      settings['limitsAlerts.popup'] = true;
      await write('set_alert_settings', {'popup': false, 'reminderEveryMinutes': 15});
      expect(settings['limitsAlerts.popup'], false);
      expect(settings['notificationController.reminderFrequency'], 15);
      settings['limitsAlerts.popup'] = true; // user changed it back
      await changes.undo(last());
      expect(last().noteCode, 'stale_value');
      await write('set_notification_types', {'enabled': true});
      expect(settings['notifications.enabled'], true);
      await write('set_daily_digest', {'enabled': true, 'hour': 8});
      expect(settings['dailyDigest.hour'], 8);
      expect(last().change!.code, 'digest_set');
      await write('set_daily_digest', {'enabled': false});
      expect(last().change!.code, 'digest_off');
    });

    test('blocking behavior: soft and none only, never over a hard setting', () async {
      f.blocking = 'none';
      await write('set_blocking_behavior', {'behavior': 'soft'});
      expect(f.blocking, 'soft');
      await changes.undo(last());
      expect(f.blocking, 'none');
      await expectLater(write('set_blocking_behavior', {'behavior': 'hard'}), throwsA(isA<McpToolException>()));
      f.blocking = 'hard';
      await expectLater(write('set_blocking_behavior', {'behavior': 'none'}), throwsA(isA<McpToolException>()));
    });

    test('idle timeout goes through the tracker and respects its bounds', () async {
      settings['tracking.idleTimeout'] = 600;
      await write('set_idle_timeout', {'seconds': 300});
      expect(f.idle, 300);
      await changes.undo(last());
      expect(f.idle, 600);
      await expectLater(write('set_idle_timeout', {'seconds': 5}), throwsA(isA<McpToolException>()));
    });

    test('tools that change what is tracked or how limits bite start switched off', () {
      settings.remove('mcp.tools');
      for (final n in McpPolicy.carefulTools) {
        final t = writes().build().firstWhere((x) => x.name == n);
        expect(policy.isToolEnabled(t, _caller), false, reason: n);
        settings['mcp.tools'] = {n: 'ask'};
        expect(policy.isToolEnabled(t, _caller), true, reason: n);
      }
    });
  });

  group('rules, categories, names, privacy', () {
    test('ids made in the same instant still differ', () {
      final ids = {for (var i = 0; i < 1000; i++) newMcpId()};
      expect(ids.length, 1000);
    });

    test('rules can be edited, moved and deleted, each undoable', () async {
      await write('add_category_rule', {'contains': 'zoom', 'category': 'Hobby'});
      await write('add_category_rule', {'contains': 'figma', 'category': 'Hobby'});
      final first = actions.rules.first.id;
      await write('update_category_rule', {'id': first, 'enabled': false});
      expect(actions.rules.first.enabled, false);
      expect(last().change!.code, 'rule_disable');
      await changes.undo(last());
      expect(actions.rules.first.enabled, true);

      await write('move_category_rule', {'id': first, 'position': 2});
      expect(actions.rules.last.id, first);
      await changes.undo(last());
      expect(actions.rules.first.id, first);

      await write('delete_category_rule', {'id': first});
      expect(actions.rules.length, 1);
      await changes.undo(last());
      expect(actions.rules.first.id, first);

      await expectLater(write('update_category_rule', {'id': 'nope', 'enabled': true}), throwsA(isA<McpToolException>()));
      await expectLater(write('update_category_rule', {'id': first}), throwsA(isA<McpToolException>()));
      await expectLater(write('update_category_rule', {'id': first, 'category': 'Nope'}), throwsA(isA<McpToolException>()));
      expect((await read('list_category_rules'))['rules'][0]['id'], first);
    });

    test('rule text is escaped so an assistant cannot submit a pattern', () async {
      await write('add_category_rule', {'contains': 'zoom', 'category': 'Hobby'});
      final id = actions.rules.last.id;
      await write('update_category_rule', {'id': id, 'contains': '(.*)+\$'});
      expect(RegExp(actions.rules.last.pattern).hasMatch('(.*)+\$'), true);
      expect(RegExp(actions.rules.last.pattern).hasMatch('anything'), false);
    });

    test('create_category validates, and its undo refuses once something uses it', () async {
      await write('create_category', {'name': 'Hobbies'});
      expect(f.customs, ['Hobbies']);
      await expectLater(write('create_category', {'name': 'All'}), throwsA(isA<McpToolException>()));
      await expectLater(write('create_category', {'name': 'x'}), throwsA(isA<McpToolException>()));
      expect((await write('create_category', {'name': 'hobby'}))['applied'], false);
      source.meta['com.chat.Slack'] = md('Hobbies');
      await changes.undo(last());
      expect(last().noteCode, 'stale_value');
      expect(f.customs, ['Hobbies']);
    });

    test('rename apps and websites, undo, and refuse a stale undo', () async {
      await write('rename_item', {'type': 'app', 'name': 'Slack', 'newName': 'Team chat'});
      expect(source.meta['com.chat.Slack']!.displayName, 'Team chat');
      await changes.undo(last());
      expect(source.meta['com.chat.Slack']!.displayName, '');
      await write('rename_item', {'type': 'website', 'name': 'github.com', 'newName': 'Code host'});
      expect(source.meta['web:github.com']!.siteName, 'Code host');
      source.meta['web:github.com'] = source.meta['web:github.com']!.copyWith(siteName: 'Mine');
      await changes.undo(last());
      expect(last().noteCode, 'stale_value');
    });

    test('visibility can only get stricter and mark_private hides the item', () async {
      await write('set_category_visibility', {'category': 'Hobby', 'visibility': 'private'});
      expect(f.visibility['Hobby'], 'private');
      await write('set_category_visibility', {'category': 'Hobby', 'visibility': 'hidden'});
      expect(f.visibility['Hobby'], 'hidden');
      expect((await write('set_category_visibility', {'category': 'Hobby', 'visibility': 'private'}))['applied'], false);
      expect(f.visibility['Hobby'], 'hidden');
      await changes.undo(last());
      expect(f.visibility['Hobby'], 'private');

      await write('mark_private', {'type': 'app', 'name': 'Slack'});
      expect(source.meta['com.chat.Slack']!.isPrivate, true);
      expect(reader().matchKeys('Slack', site: false), isEmpty);
      await changes.undo(last());
      expect(source.meta['com.chat.Slack']!.isPrivate, false);
    });

    test('there is no tool that reveals or un-hides anything', () {
      final names = writes().build().map((t) => t.name).toSet();
      for (final bad in ['unhide_item', 'mark_public', 'unblock_site', 'unblock_app', 'delete_history', 'clear_data']) {
        expect(names.contains(bad), false, reason: bad);
      }
    });

    test('rename_browser and dismiss_insight', () async {
      await write('rename_browser', {'browser': 'work chrome', 'name': 'Office'});
      expect(source.browserList.first.label, 'Office');
      await changes.undo(last());
      expect(source.browserList.first.label, 'Work Chrome');
      f.insightList = [Insight(id: 'i9', title: 'T', body: 'b', type: InsightType.streak, severity: InsightSeverity.positive, generatedAt: today)];
      await write('dismiss_insight', {'id': 'i9'});
      expect(f.dismissed, ['i9']);
      expect(last().undo, isNull);
      await expectLater(write('dismiss_insight', {'id': 'zzz'}), throwsA(isA<McpToolException>()));
    });

    test('focus breaks are offered and no-op when already there', () async {
      await write('control_focus', {'action': 'short_break'});
      expect(actions.calls.last, 'short_break');
      await write('control_focus', {'action': 'long_break'});
      expect(actions.calls.last, 'long_break');
    });
  });

  group('undo survives a restart', () {
    test('every new undo spec can be rebuilt and every new change code is localized', () async {
      await write('set_category_limit', {'category': 'Hobby', 'minutes': 40});
      await write('add_manual_entry', {'label': 'Read', 'minutes': 10});
      await write('set_alert_settings', {'sound': true});
      await write('create_category', {'name': 'Hobbies'});
      await write('rename_item', {'type': 'app', 'name': 'Slack', 'newName': 'Chat'});
      await write('set_category_visibility', {'category': 'Hobby', 'visibility': 'private'});
      final en = AppLocalizationsEn();
      for (final e in changes.entries) {
        expect(e.undoSpec, isNotNull, reason: e.tool);
        expect(writes().undoFrom(e.undoSpec!), isNotNull, reason: e.tool);
        expect(mcpChangeText(en, e.change, 'FALLBACK'), isNot('FALLBACK'), reason: e.change!.code);
        expect(McpChange.fromJson(e.change!.toJson())!.code, e.change!.code);
      }
    });

    test('every change code a feature tool can produce has localized text', () {
      final en = AppLocalizationsEn();
      const codes = {
        'cat_limit_set': {'category': 'A', 'limit': 5, 'previous': 0},
        'cat_limit_set_soft': {'category': 'A', 'limit': 5, 'previous': 0},
        'cat_limit_delete': {'category': 'A'},
        'cat_limit_exclude': {'category': 'A', 'name': 'B'},
        'cat_limit_include': {'category': 'A', 'name': 'B'},
        'manual_add': {'label': 'A', 'minutes': 5},
        'manual_delete': {'label': 'A'},
        'stopwatch_start': {'label': 'A'},
        'stopwatch_stop': {'label': 'A'},
        'focus_settings': {'details': 'd'},
        'alert_settings': {'details': 'd'},
        'notification_types': {'details': 'd'},
        'digest_set': {'hour': 8},
        'digest_off': <String, Object>{},
        'idle_set': {'seconds': 90},
        'blocking_soft': <String, Object>{},
        'blocking_none': <String, Object>{},
        'rule_update': {'text': 'a', 'category': 'b'},
        'rule_enable': {'text': 'a'},
        'rule_disable': {'text': 'a'},
        'rule_delete': {'text': 'a'},
        'rule_move': {'text': 'a', 'position': 2},
        'category_create': {'name': 'a'},
        'item_rename': {'name': 'a', 'newName': 'b'},
        'visibility_private': {'category': 'a'},
        'visibility_hidden': {'category': 'a'},
        'mark_private': {'name': 'a'},
        'browser_rename': {'from': 'a', 'to': 'b'},
        'insight_dismiss': {'title': 'a'},
        'focus_short_break': <String, Object>{},
        'focus_long_break': <String, Object>{},
      };
      codes.forEach((code, params) {
        final text = mcpChangeText(en, McpChange(code, params, 'FALLBACK'), 'FALLBACK');
        expect(text, isNot('FALLBACK'), reason: code);
        expect(text.contains('{'), false, reason: code);
      });
    });
  });
}
