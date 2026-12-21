import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_categories.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_guard.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_protocol.dart';
import 'package:screentime/mcp/mcp_tools.dart';
import 'package:screentime/mcp/mcp_write_tools.dart';

import 'mcp_features_test.dart' show FakeFeatures;
import 'mcp_tools_test.dart' show FakeSource, md, rec;
import 'mcp_write_test.dart' show FakeActions;

const _caller = McpCaller(id: 'c1', name: 'Claude');

void main() {
  final today = DateTime(2026, 3, 11);
  late Map<String, Object?> settings;
  late McpPolicy policy;
  late FakeSource source;
  late FakeActions actions;
  late List<McpTool> tools;
  var compact = true;

  McpProtocol proto() => McpProtocol(
        tools: tools,
        gate: policy,
        compact: () => compact,
        compactInstructions: 'COMPACT',
        instructions: 'base',
      );

  Future<Json> rpc(String method, [Json params = const {}]) async =>
      (await proto().handle({'jsonrpc': '2.0', 'id': 1, 'method': method, 'params': params}, _caller))!;

  /// The result, plus its JSON text decoded under `json` for the assertions.
  Future<Json> call(String name, Json args) async {
    final r = (await rpc('tools/call', {'name': name, 'arguments': args}))['result'] as Json;
    expect(r.containsKey('structuredContent'), false);
    final content = r['content'];
    if (r['isError'] == true || content is! List || content.isEmpty) return r;
    return {...r, 'json': jsonDecode((content.first as Map)['text'] as String)};
  }

  setUp(() {
    compact = true;
    settings = {'mcp.enabled': true, 'mcp.allowWrites': true, 'mcp.scope.rangeDays': 365};
    policy = McpPolicy(read: (k) => settings[k]);
    source = FakeSource({
      'com.code.Editor': [rec(today, 600)],
    }, {
      'com.code.Editor': md('Development'),
    }, today: today, settings: settings);
    actions = FakeActions(source);
    final reader = McpDataReader(source, policy);
    tools = [
      ...McpTools(reader, policy, features: FakeFeatures(source, settings)).build(),
      ...McpWriteTools(
        reader: reader,
        policy: policy,
        actions: actions,
        approvals: McpApprovals(timeout: const Duration(milliseconds: 50)),
        changes: McpChangeLog(),
        features: FakeFeatures(source, settings),
        limiter: McpRateLimiter(maxPerWindow: 100),
      ).build(),
    ];
  });

  test('every tool belongs to a known category and no category is empty', () {
    final ids = kToolCategories.map((c) => c.id).toSet();
    for (final t in tools) {
      expect(ids.contains(toolCategoryOf(t.name)), true, reason: '${t.name} has no category');
    }
    for (final c in kToolCategories) {
      expect(tools.any((t) => toolCategoryOf(t.name) == c.id), true, reason: 'empty: ${c.id}');
    }
    final names = tools.map((t) => t.name).toSet();
    for (final k in kToolCategoryOf.keys) {
      expect(names.contains(k), true, reason: 'category map names a missing tool: $k');
    }
    for (final d in kDirectTools) {
      expect(names.contains(d), true);
    }
  });

  test('the compact list is much smaller and the full list is unchanged', () async {
    compact = false;
    final full = jsonEncode(((await rpc('tools/list'))['result'] as Json)['tools']);
    compact = true;
    final small = jsonEncode(((await rpc('tools/list'))['result'] as Json)['tools']);
    expect(small.length, lessThan(full.length ~/ 5));
    final names = (((await rpc('tools/list'))['result'] as Json)['tools'] as List).map((t) => t['name']).toSet();
    expect(names, containsAll(['list_tools', 'call_read_tool', 'call_write_tool', ...kDirectTools]));
    expect(names.contains('set_app_limit'), false);
  });

  test('instructions mention compact mode only when it is on', () async {
    expect(((await rpc('initialize'))['result'] as Json)['instructions'], contains('COMPACT'));
    compact = false;
    expect(((await rpc('initialize'))['result'] as Json)['instructions'], 'base');
  });

  test('list_tools gives categories, then descriptions with schemas', () async {
    final overview = (await call('list_tools', {}))['json'] as Json;
    final cats = overview['categories'] as List;
    expect(cats.map((c) => c['id']), contains('limits'));
    final limits = cats.firstWhere((c) => c['id'] == 'limits');
    expect(limits['tools'], contains('set_app_limit (changes)'));
    expect(limits['tools'], contains('get_limits_status'));

    final detail = (await call('list_tools', {'category': 'focus'}))['json'] as Json;
    final first = (detail['tools'] as List).first as Map;
    expect(first['inputSchema'], isNotNull);
    expect(first['description'], isNotEmpty);

    final byName = (await call('list_tools', {'names': ['get_top_apps', 'nope']}))['json'] as Json;
    expect((byName['tools'] as List).length, 1);
    expect(byName['unknown'], ['nope']);

    expect((await call('list_tools', {'category': 'zzz'}))['isError'], true);
    expect((await call('list_tools', {'names': 'x'}))['isError'], true);
    expect((await call('list_tools', {'names': List.filled(20, 'a')}))['isError'], true);
  });

  test('a category listing writes shared properties once and tools point at them', () async {
    final detail = (await call('list_tools', {'category': 'overview'}))['json'] as Json;
    final shared = detail['sharedProperties'] as Map;
    // Short properties stay inline: pointing at them would cost more than they do.
    expect(shared.keys, containsAll(['range', 'from']));
    expect(shared.containsKey('to'), false);
    final list = detail['tools'] as List;
    final summary = list.firstWhere((t) => t['name'] == 'get_screen_time_summary') as Map;
    final props = (summary['inputSchema'] as Map)['properties'] as Map;
    expect(props['range'], {r'$ref': '#/sharedProperties/range'});
    // The full definition is still given, once.
    expect((shared['range'] as Map)['enum'], isNotEmpty);

    final plain = jsonEncode(list);
    expect('"enum"'.allMatches(plain).length, lessThan(list.length));

    // A single tool has nothing to share with, so it keeps its own schema.
    final one = (await call('list_tools', {'names': ['get_top_apps']}))['json'] as Json;
    expect(one.containsKey('sharedProperties'), false);
    final oneProps = ((one['tools'] as List).first['inputSchema'] as Map)['properties'] as Map;
    expect((oneProps['range'] as Map)['enum'], isNotEmpty);
  });

  test('tool descriptions do not repeat the untrusted-data warning', () {
    for (final t in tools) {
      expect(t.description.contains('untrusted data'), false, reason: t.name);
    }
  });

  test('the overview only lists tools that are switched on', () async {
    settings['mcp.allowWrites'] = false;
    settings['mcp.scope.focus'] = false;
    final cats = ((await call('list_tools', {}))['json'] as Json)['categories'] as List;
    final ids = cats.map((c) => c['id']);
    expect(ids.contains('focus'), false);
    expect('$cats'.contains('(changes)'), false);
    expect(((await rpc('tools/list'))['result'] as Json)['tools'].map((t) => t['name']).contains('call_write_tool'), false);
  });

  test('call_read_tool runs reads and refuses writes, and the reverse', () async {
    final ok = await call('call_read_tool', {'name': 'get_top_apps', 'arguments': {'range': 'today'}});
    expect(ok['isError'], false);
    expect(((ok['json'] as Json)['apps'] as List).isNotEmpty, true);

    final wrong = await call('call_read_tool', {'name': 'set_app_limit', 'arguments': {}});
    expect(wrong['isError'], true);
    expect(actions.calls, isEmpty);

    final wrong2 = await call('call_write_tool', {'name': 'get_top_apps'});
    expect(wrong2['isError'], true);

    expect((await call('call_read_tool', {'name': 'call_write_tool'}))['isError'], true);
    expect((await call('call_read_tool', {'name': 'list_tools'}))['isError'], true);
    expect((await call('call_read_tool', {'name': 'x' * 500}))['isError'], true);
    expect((await call('call_read_tool', {}))['isError'], true);
    expect((await call('call_read_tool', {'name': 'get_top_apps', 'arguments': 'x'}))['isError'], true);
  });

  test('a write through call_write_tool still needs approval', () async {
    final r = await call('call_write_tool', {
      'name': 'set_app_limit',
      'arguments': {'name': 'Editor', 'minutes': 30},
    });
    expect(r['isError'], true); // nobody approved within the timeout
    expect(actions.calls, isEmpty);
  });

  test('a tool the user switched off cannot be reached through the meta tools', () async {
    settings['mcp.tools'] = {'get_top_apps': 'off'};
    final r = await call('call_read_tool', {'name': 'get_top_apps'});
    expect(r['isError'], true);
    final names = ((await call('list_tools', {'names': ['get_top_apps']}))['json'] as Json)['tools'];
    expect(names, isEmpty);
  });

  test('direct calls to any tool keep working in compact mode', () async {
    expect((await call('get_top_apps', {'range': 'today'}))['isError'], false);
    expect((await call('get_streaks', {}))['isError'], false);
  });
}
