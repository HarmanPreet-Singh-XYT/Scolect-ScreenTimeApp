import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_actions.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_audit_log.dart';
import 'package:screentime/mcp/mcp_bundle.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_guard.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_protocol.dart';
import 'package:screentime/mcp/mcp_write_tools.dart';
import 'package:screentime/utils/category_rules.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mcp_tools_test.dart' show FakeSource, md, rec;

class FakeActions implements McpActions {
  FakeActions(this.source);
  final FakeSource source;
  final List<String> calls = [];
  List<CategoryRule> rules = [];

  @override
  List<CategoryRule> get categoryRules => rules;
  @override
  void saveCategoryRules(List<CategoryRule> r) {
    calls.add('rules ${r.length}');
    rules = r;
  }

  Duration _overall = Duration.zero;
  bool _overallOn = false;
  McpFocusState _focus = const McpFocusState(false, true, 'idle', 1500);
  final Map<String, Duration> limits = {};
  final Map<String, String> categories = {};

  @override
  Future<bool> setLimit(String key, Duration limit) async {
    calls.add('limit $key ${limit.inMinutes}');
    limits[key] = limit;
    final m = source.meta[key]!;
    source.meta[key] = md(m.category,
        productive: m.isProductive, limit: limit.inSeconds, isPrivate: m.isPrivate);
    return true;
  }

  @override
  Future<bool> setCategory(String key, String category, bool productive) async {
    calls.add('category $key $category $productive');
    categories[key] = category;
    final m = source.meta[key]!;
    source.meta[key] = md(category,
        productive: productive, limit: m.limitStatus ? m.dailyLimit.inSeconds : 0, isPrivate: m.isPrivate);
    return true;
  }

  @override
  Future<bool> setHidden(String key, bool hidden) async {
    calls.add('hide $key $hidden');
    final m = source.meta[key]!;
    source.meta[key] = md(m.category,
        productive: m.isProductive,
        visible: !hidden,
        limit: m.limitStatus ? m.dailyLimit.inSeconds : 0,
        isPrivate: m.isPrivate);
    return true;
  }

  @override
  Duration get overallLimit => _overall;
  @override
  bool get overallEnabled => _overallOn;
  @override
  void setOverallLimit(Duration limit, bool enabled) {
    calls.add('overall ${limit.inMinutes} $enabled');
    _overall = limit;
    _overallOn = enabled;
  }

  @override
  McpFocusState get focus => _focus;
  @override
  void focusStart() {
    calls.add('focus start');
    _focus = const McpFocusState(true, false, 'work', 1500);
  }

  @override
  void focusPause() {
    calls.add('focus pause');
    _focus = const McpFocusState(false, false, 'work', 1000);
  }

  @override
  void focusResume() {
    calls.add('focus resume');
    _focus = const McpFocusState(true, false, 'work', 1000);
  }

  @override
  void focusBreak({required bool long}) {
    calls.add(long ? 'long_break' : 'short_break');
  }

  @override
  void focusStop() {
    calls.add('focus stop');
    _focus = const McpFocusState(false, true, 'idle', 1500);
  }
}

const _caller = McpCaller(id: 'c1', name: 'Claude');

void main() {
  final today = DateTime(2026, 3, 11);
  late Map<String, Object?> settings;
  late McpPolicy policy;
  late FakeActions actions;
  late McpApprovals approvals;
  late McpChangeLog changes;
  late FakeSource source;

  McpWriteTools build({int writesPerMinute = 10}) => McpWriteTools(
        reader: McpDataReader(source, policy),
        policy: policy,
        actions: actions,
        approvals: approvals,
        changes: changes,
        limiter: McpRateLimiter(maxPerWindow: writesPerMinute),
      );

  Future<Json> call(McpWriteTools t, String name, Json args) async {
    final tool = t.build().firstWhere((x) => x.name == name);
    return await tool.handler(args, _caller);
  }

  /// Answers the next approval request the moment it appears.
  void answer(McpDecision d) {
    approvals.addListener(() {
      for (final r in approvals.pending) {
        approvals.decide(r.id, d);
      }
    });
  }

  setUp(() {
    settings = {'mcp.enabled': true, 'mcp.allowWrites': true};
    policy = McpPolicy(read: (k) => settings[k]);
    approvals = McpApprovals(timeout: const Duration(milliseconds: 80));
    changes = McpChangeLog();
    source = FakeSource({
      'com.code.Editor': [rec(today, 100)],
      'com.secret.Diary': [rec(today, 100)],
      'web:github.com': [rec(today, 100)],
    }, {
      'com.code.Editor': md('Development', limit: 3600),
      'com.secret.Diary': md('Personal', isPrivate: true),
      'web:github.com': md('Development'),
    }, today: today);
    actions = FakeActions(source);
  });

  group('listing and policy', () {
    test('write tools are hidden until allowWrites is on', () {
      final t = build().build().firstWhere((x) => x.name == 'set_app_limit');
      expect(policy.isToolEnabled(t, _caller), true);
      settings['mcp.allowWrites'] = false;
      expect(policy.isToolEnabled(t, _caller), false);
    });

    test('a per-tool off hides it, and write tools default to ask', () {
      final t = build().build().firstWhere((x) => x.name == 'set_app_limit');
      expect(policy.toolState('set_app_limit', write: true), 'ask');
      settings['mcp.tools'] = {'set_app_limit': 'off'};
      expect(policy.isToolEnabled(t, _caller), false);
      settings['mcp.tools'] = {'set_app_limit': 'on'};
      expect(policy.toolState('set_app_limit', write: true), 'on');
    });

    test('write tools are not annotated read-only', () {
      for (final t in build().build()) {
        expect(t.readOnly, false);
        expect(t.toListing()['annotations']['readOnlyHint'], false);
        expect(t.timeout, isNotNull);
      }
    });
  });

  group('scope and bad settings', () {
    test('write tools follow the scope switches', () {
      final tools = {for (final t in build().build()) t.name: t};
      expect(policy.isToolEnabled(tools['set_app_limit']!, _caller), true);
      settings['mcp.scope.apps'] = false;
      expect(policy.isToolEnabled(tools['set_app_limit']!, _caller), false);
      expect(policy.isToolEnabled(tools['add_category_rule']!, _caller), false);
      expect(policy.isToolEnabled(tools['set_site_limit']!, _caller), true);
      settings['mcp.scope.limits'] = false;
      expect(policy.isToolEnabled(tools['set_overall_limit']!, _caller), false);
      settings['mcp.scope.focus'] = false;
      expect(policy.isToolEnabled(tools['control_focus']!, _caller), false);
    });

    test('set_category refuses a type whose scope is off', () async {
      answer(McpDecision.once);
      settings['mcp.scope.websites'] = false;
      await expectLater(
          call(build(), 'set_category', {'type': 'website', 'name': 'github', 'category': 'hobby'}),
          throwsA(isA<McpToolException>()));
    });

    test('garbage in settings falls back to safe defaults', () {
      settings['mcp.tools'] = 'nonsense';
      settings['mcp.scope.rangeDays'] = 'x';
      settings['mcp.port'] = 'x';
      settings['mcp.allowedOrigins'] = 42;
      settings['mcp.allowWrites'] = 'yes';
      expect(policy.toolState('set_app_limit', write: true), 'ask');
      expect(policy.toolState('get_top_apps'), 'on');
      expect(policy.globalRangeDays, 30);
      expect(policy.port, McpPolicy.defaultPort);
      expect(policy.allowedOrigins, isEmpty);
      expect(policy.allowWrites, false);
      settings['mcp.port'] = 80;
      expect(policy.port, McpPolicy.defaultPort);
      settings['mcp.scope.rangeDays'] = -5;
      expect(policy.globalRangeDays, McpPolicy.allHistoryDays);
    });
  });

  group('approval flow', () {
    test('approved change is applied, logged, and undoable', () async {
      answer(McpDecision.once);
      final r = await call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30});
      expect(r['applied'], true);
      expect(r['summary'], contains('30m'));
      expect(r['summary'], contains('1h 00m'));
      expect(actions.calls, ['limit com.code.Editor 30']);
      expect(changes.entries, hasLength(1));

      await changes.undo(changes.entries.first);
      expect(actions.calls.last, 'limit com.code.Editor 60');
      expect(changes.entries.first.undone, true);
    });

    test('denied change does nothing', () async {
      answer(McpDecision.deny);
      await expectLater(call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30}),
          throwsA(isA<McpToolException>()));
      expect(actions.calls, isEmpty);
      expect(changes.entries, isEmpty);
    });

    test('no answer in time counts as denied', () async {
      await expectLater(call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30}),
          throwsA(isA<McpToolException>()));
      expect(actions.calls, isEmpty);
      expect(approvals.pending, isEmpty);
    });

    test('tools set to on apply without asking', () async {
      settings['mcp.tools'] = {'set_app_limit': 'on'};
      final r = await call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 5});
      expect(r['applied'], true);
      expect(actions.calls, hasLength(1));
    });

    test('allow for 30 minutes skips the next prompt for that tool and client', () async {
      answer(McpDecision.session);
      final tools = build();
      await call(tools, 'set_app_limit', {'app': 'Editor', 'minutes': 5});
      var asked = 0;
      approvals.addListener(() => asked++);
      await call(tools, 'set_app_limit', {'app': 'Editor', 'minutes': 10});
      expect(asked, 0);
      expect(actions.calls, hasLength(2));
    });

    test('changes switched off while waiting are refused', () async {
      approvals.addListener(() {
        for (final r in approvals.pending) {
          settings['mcp.allowWrites'] = false;
          approvals.decide(r.id, McpDecision.once);
        }
      });
      await expectLater(call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30}),
          throwsA(isA<McpToolException>()));
      expect(actions.calls, isEmpty);
    });

    test('too many waiting approvals are refused', () async {
      approvals = McpApprovals(timeout: const Duration(seconds: 5), maxPending: 1);
      final tools = build();
      final first = call(tools, 'set_app_limit', {'app': 'Editor', 'minutes': 30});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      await expectLater(call(tools, 'set_site_limit', {'domain': 'github.com', 'minutes': 30}),
          throwsA(isA<McpToolException>()));
      approvals.decide(approvals.pending.first.id, McpDecision.deny);
      await expectLater(first, throwsA(isA<McpToolException>()));
    });

    test('reset denies everything waiting and drops grants', () async {
      approvals = McpApprovals(timeout: const Duration(seconds: 5));
      final pending = call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      approvals.reset();
      await expectLater(pending, throwsA(isA<McpToolException>()));
    });
  });

  group('validation and privacy', () {
    test('private apps cannot be targeted', () async {
      answer(McpDecision.once);
      await expectLater(call(build(), 'set_app_limit', {'app': 'Diary', 'minutes': 5}),
          throwsA(isA<McpToolException>()));
      expect(actions.calls, isEmpty);
    });

    test('minutes must be a whole number in range', () async {
      answer(McpDecision.once);
      for (final bad in [-1, 1441, 2.5, 'x']) {
        await expectLater(call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': bad}),
            throwsA(isA<McpToolException>()));
      }
      expect(actions.calls, isEmpty);
    });

    test('unchanged values are a no-op and never ask', () async {
      var asked = 0;
      approvals.addListener(() => asked++);
      final r = await call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 60});
      expect(r['applied'], false);
      expect(asked, 0);
    });

    test('overall limit can be set and restored', () async {
      answer(McpDecision.once);
      final r = await call(build(), 'set_overall_limit', {'minutes': 120});
      expect(r['applied'], true);
      expect(actions.overallLimit, const Duration(minutes: 120));
      await changes.undo(changes.entries.first);
      expect(actions.overallEnabled, false);
    });

    test('categories must already exist', () async {
      answer(McpDecision.once);
      await expectLater(
          call(build(), 'set_category', {'type': 'app', 'name': 'Editor', 'category': 'Made Up'}),
          throwsA(isA<McpToolException>()));
      expect(actions.calls, isEmpty);
    });

    test('custom categories work and can be undone', () async {
      answer(McpDecision.once);
      final r = await call(
          build(), 'set_category', {'type': 'app', 'name': 'Editor', 'category': 'hobby'});
      expect(r['category'], 'Hobby');
      expect(actions.categories['com.code.Editor'], 'Hobby');
      await changes.undo(changes.entries.first);
      expect(actions.categories['com.code.Editor'], 'Development');
    });

    test('writes are rate limited per client', () async {
      settings['mcp.tools'] = {'set_overall_limit': 'on'};
      final tools = build(writesPerMinute: 2);
      await call(tools, 'set_overall_limit', {'minutes': 10});
      await call(tools, 'set_overall_limit', {'minutes': 20});
      await expectLater(call(tools, 'set_overall_limit', {'minutes': 30}),
          throwsA(isA<McpToolException>()));
    });
  });

  group('undo safety', () {
    test('undo is refused when the value changed again', () async {
      answer(McpDecision.once);
      await call(build(), 'set_app_limit', {'app': 'Editor', 'minutes': 30});
      await actions.setLimit('com.code.Editor', const Duration(minutes: 45)); // user edits it
      final e = changes.entries.first;
      await changes.undo(e);
      expect(e.undone, false);
      expect(e.noteCode, isNotNull);
      expect(actions.limits['com.code.Editor'], const Duration(minutes: 45));
    });

    test('undo is refused for a category changed again', () async {
      answer(McpDecision.once);
      await call(build(), 'set_category', {'type': 'app', 'name': 'Editor', 'category': 'hobby'});
      await actions.setCategory('com.code.Editor', 'Development', true);
      final e = changes.entries.first;
      await changes.undo(e);
      expect(e.undone, false);
      expect(e.noteCode, isNotNull);
    });
  });

  group('hide', () {
    test('hides an app after approval and can restore it', () async {
      answer(McpDecision.once);
      final r = await call(build(), 'hide_item', {'type': 'app', 'name': 'Editor'});
      expect(r['applied'], true);
      expect(actions.calls, ['hide com.code.Editor true']);
      expect(source.meta['com.code.Editor']!.isVisible, false);
      await changes.undo(changes.entries.first);
      expect(source.meta['com.code.Editor']!.isVisible, true);
    });

    test('a hidden item cannot be found or hidden again, and private ones are refused', () async {
      settings['mcp.tools'] = {'hide_item': 'on'};
      await call(build(), 'hide_item', {'type': 'app', 'name': 'Editor'});
      await expectLater(call(build(), 'hide_item', {'type': 'app', 'name': 'Editor'}),
          throwsA(isA<McpToolException>()));
      await expectLater(call(build(), 'hide_item', {'type': 'app', 'name': 'Diary'}),
          throwsA(isA<McpToolException>()));
    });

    test('undo is refused if the user already unhid it', () async {
      answer(McpDecision.once);
      await call(build(), 'hide_item', {'type': 'website', 'name': 'github.com'});
      await actions.setHidden('web:github.com', false);
      final e = changes.entries.first;
      await changes.undo(e);
      expect(e.noteCode, 'stale_visibility');
    });

    test('follows the apps/websites scope and the tool switch', () async {
      settings['mcp.scope.websites'] = false;
      await expectLater(call(build(), 'hide_item', {'type': 'website', 'name': 'github.com'}),
          throwsA(isA<McpToolException>()));
      final t = build().build().firstWhere((x) => x.name == 'hide_item');
      settings['mcp.tools'] = {'hide_item': 'off'};
      expect(policy.isToolEnabled(t, _caller), false);
    });
  });

  group('category rules', () {
    test('adds an escaped plain-text rule, and undoes it', () async {
      answer(McpDecision.once);
      final r = await call(build(), 'add_category_rule',
          {'contains': 'a.b+c', 'category': 'hobby'});
      expect(r['applied'], true);
      expect(actions.rules, hasLength(1));
      expect(actions.rules.first.pattern, r'a\.b\+c');
      expect(CategoryRules.validate(actions.rules.first.pattern), isNull);
      await changes.undo(changes.entries.first);
      expect(actions.rules, isEmpty);
    });

    test('a regex-looking input is matched literally', () async {
      answer(McpDecision.once);
      await call(build(), 'add_category_rule', {'contains': '(a+)+\$', 'category': 'hobby'});
      final re = RegExp(actions.rules.first.pattern, caseSensitive: false);
      expect(re.hasMatch('(a+)+\$'), true);
      expect(re.hasMatch('aaaa'), false);
    });

    test('duplicates are no-ops; unknown categories and tiny text are refused', () async {
      settings['mcp.tools'] = {'add_category_rule': 'on'};
      final t = build();
      await call(t, 'add_category_rule', {'contains': 'zoom', 'category': 'hobby'});
      final dup = await call(t, 'add_category_rule', {'contains': 'zoom', 'category': 'hobby'});
      expect(dup['applied'], false);
      await expectLater(call(t, 'add_category_rule', {'contains': 'x', 'category': 'hobby'}),
          throwsA(isA<McpToolException>()));
      await expectLater(call(t, 'add_category_rule', {'contains': 'zoom', 'category': 'Nope'}),
          throwsA(isA<McpToolException>()));
    });

    test('the rule count is capped', () async {
      settings['mcp.tools'] = {'add_category_rule': 'on'};
      actions.rules = [
        for (var i = 0; i < 100; i++)
          CategoryRule(id: '$i', pattern: 'p$i', category: 'Hobby'),
      ];
      await expectLater(
          call(build(), 'add_category_rule', {'contains': 'zoom', 'category': 'hobby'}),
          throwsA(isA<McpToolException>()));
    });
  });

  group('focus', () {
    test('start asks, then starts; starting again is a no-op', () async {
      answer(McpDecision.once);
      final tools = build();
      var r = await call(tools, 'control_focus', {'action': 'start'});
      expect(r['applied'], true);
      expect(actions.calls, ['focus start']);
      r = await call(tools, 'control_focus', {'action': 'start'});
      expect(r['applied'], false);
      expect(actions.calls, hasLength(1));
    });

    test('invalid actions and impossible transitions', () async {
      await expectLater(call(build(), 'control_focus', {'action': 'explode'}),
          throwsA(isA<McpToolException>()));
      final r = await call(build(), 'control_focus', {'action': 'stop'});
      expect(r['applied'], false);
      expect(actions.calls, isEmpty);
    });

    test('focus changes cannot be undone', () async {
      answer(McpDecision.once);
      await call(build(), 'control_focus', {'action': 'start'});
      expect(changes.entries.first.undo, isNull);
    });
  });

  group('persistence', () {
    test('a restored change can still be undone, and is refused if stale', () async {
      SharedPreferences.setMockInitialValues({});
      answer(McpDecision.once);
      final saved = McpChangeLog(persist: true);
      final t = McpWriteTools(
        reader: McpDataReader(source, policy),
        policy: policy,
        actions: actions,
        approvals: approvals,
        changes: saved,
      );
      await t.build().firstWhere((x) => x.name == 'set_app_limit').handler(
          {'app': 'Editor', 'minutes': 30}, _caller);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      // "Restart": a fresh log reads the stored list and gets a resolver.
      final restored = McpChangeLog(persist: true);
      await restored.load();
      expect(restored.entries.first.undo, isNull);
      restored.resolver = t.undoFrom;
      expect(restored.entries.first.undo, isNotNull);
      expect(restored.entries.first.change!.code, 'limit_set');
      await restored.undo(restored.entries.first);
      expect(actions.limits['com.code.Editor'], const Duration(minutes: 60));
      expect(restored.entries.first.undone, true);

      // Same again, but the user edited the limit in between.
      await t.build().firstWhere((x) => x.name == 'set_app_limit').handler(
          {'app': 'Editor', 'minutes': 20}, _caller);
      await actions.setLimit('com.code.Editor', const Duration(minutes: 99));
      final e = saved.entries.first;
      await saved.undo(e);
      expect(e.noteCode, 'stale_limit');
      expect(actions.limits['com.code.Editor'], const Duration(minutes: 99));
    });

    test('changes older than a week are not undoable after a restart', () async {
      SharedPreferences.setMockInitialValues({});
      final a = McpChangeLog(persist: true);
      a.add(McpChangeEntry(
          time: DateTime.now().subtract(const Duration(days: 8)),
          clientName: 'Claude',
          tool: 'set_app_limit',
          summary: 'old',
          undoSpec: {'k': 'rule', 'id': 'x'}));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final b = McpChangeLog(persist: true);
      await b.load();
      b.resolver = (spec) => () async {};
      expect(b.entries.first.undo, isNull);
    });

    test('the change list survives a restart, without undo', () async {
      SharedPreferences.setMockInitialValues({});
      final a = McpChangeLog(persist: true);
      a.add(McpChangeEntry(
          time: DateTime(2026, 1, 1),
          clientName: 'Claude',
          tool: 'set_app_limit',
          summary: 'Set X',
          undo: () async {}));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final b = McpChangeLog(persist: true);
      await b.load();
      expect(b.entries, hasLength(1));
      expect(b.entries.first.summary, 'Set X');
      expect(b.entries.first.undo, isNull);
    });
  });

  group('audit log persistence and bundle', () {
    test('events survive a reload', () async {
      SharedPreferences.setMockInitialValues({});
      final a = McpAuditLog();
      a.add(McpAuditEvent(
          time: DateTime(2026, 1, 1),
          clientName: 'Claude',
          tool: 'get_top_apps',
          argsSummary: 'range=today',
          ok: true,
          bytes: 10,
          millis: 3));
      await Future<void>.delayed(const Duration(milliseconds: 2200));
      final b = McpAuditLog();
      await b.load();
      expect(b.events, hasLength(1));
      expect(b.events.first.tool, 'get_top_apps');
      expect(b.events.first.argsSummary, 'range=today');
    });

    test('the Claude Desktop bundle is a zip with manifest.json at the root', () {
      final bytes = McpBundle.zip({'manifest.json': '{"name":"x"}', 'server/index.js': '// js'});
      final archive = ZipDecoder().decodeBytes(bytes);
      final names = archive.files.map((f) => f.name).toList();
      expect(names, containsAll(['manifest.json', 'server/index.js']));
    });
  });
}
