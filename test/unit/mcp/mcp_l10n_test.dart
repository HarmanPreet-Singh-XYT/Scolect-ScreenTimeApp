import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_actions.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_tools.dart';
import 'package:screentime/mcp/mcp_write_tools.dart';

import 'mcp_tools_test.dart' show FakeSource;

Map<String, dynamic> _arb(String lang) =>
    jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync()) as Map<String, dynamic>;

Set<String> _placeholders(String s) =>
    RegExp(r'\{(\w+)\}').allMatches(s).map((m) => m.group(1)!).toSet();

void main() {
  final langs = Directory('lib/l10n')
      .listSync()
      .map((f) => f.path)
      .where((p) => RegExp(r'app_[a-z]+\.arb$').hasMatch(p))
      .map((p) => RegExp(r'app_([a-z]+)\.arb$').firstMatch(p)!.group(1)!)
      .where((l) => l != 'en')
      .toList();
  final en = _arb('en');
  final mcpKeys = en.keys.where((k) => k.startsWith('mcp')).toList();

  test('there are locales to check and mcp strings exist', () {
    expect(langs.length, greaterThanOrEqualTo(11));
    expect(mcpKeys.length, greaterThan(100));
  });

  for (final lang in langs) {
    test('$lang has every MCP string, with the same placeholders', () {
      final d = _arb(lang);
      for (final k in mcpKeys) {
        expect(d[k], isA<String>(), reason: '$lang is missing $k');
        expect((d[k] as String).trim(), isNotEmpty, reason: '$lang/$k is empty');
        expect(_placeholders(d[k] as String), _placeholders(en[k] as String),
            reason: '$lang/$k placeholders differ');
      }
    });
  }

  test('every tool has a localized title in every language', () {
    final policy = McpPolicy(read: (_) => null);
    final reader = McpDataReader(FakeSource({}, {}), policy);
    final names = [
      ...McpTools(reader, policy).build().map((t) => t.name),
      ...McpWriteTools(
        reader: reader,
        policy: policy,
        actions: AppActions(),
        approvals: McpApprovals(),
        changes: McpChangeLog(),
      ).build().map((t) => t.name),
    ];
    String key(String n) =>
        'mcpTool${n.split('_').map((x) => x[0].toUpperCase() + x.substring(1)).join()}';
    for (final n in names) {
      expect(en.containsKey(key(n)), true, reason: 'no title for $n');
      for (final l in langs) {
        expect(_arb(l).containsKey(key(n)), true, reason: '$l lacks title for $n');
      }
    }
  });
}
