import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_clients.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_protocol.dart';
import 'package:screentime/mcp/mcp_range.dart';
import 'package:screentime/mcp/mcp_tools.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mcp_tools_test.dart' show FakeSource, md, rec;

const _caller = McpCaller(id: 'c', name: 'T');

void main() {
  final today = DateTime(2026, 3, 11);

  group('argument handling', () {
    test('the audit summary never walks nested structures or prints control characters', () {
      Object nested = 'x';
      for (var i = 0; i < 50000; i++) {
        nested = [nested];
      }
      final text = McpProtocol.summarizeArgs({'a': nested, 'b': 'line\nbreak\u0007', 'c': 5});
      expect(text.length, lessThanOrEqualTo(120));
      expect(text.contains('\n'), false);
      expect(text, contains('a=[…]'));
    });

    test('a non-string or unknown range is a clean error with a short echo', () {
      for (final bad in [5, true, {'x': 1}, ['today']]) {
        expect(() => parseRange({'range': bad}, today: today, maxDays: 30),
            throwsA(isA<McpToolException>()));
      }
      try {
        parseRange({'range': 'x' * 5000}, today: today, maxDays: 30);
        fail('should throw');
      } on McpToolException catch (e) {
        expect(e.message.length, lessThan(300));
      }
    });

    test('"all history" is bounded', () {
      expect(McpPolicy.allHistoryDays, lessThanOrEqualTo(1095));
    });
  });

  group('approvals', () {
    test('a window that fails to show does not leave a request stuck', () async {
      final a = McpApprovals(timeout: const Duration(milliseconds: 50));
      a.onRequest = () => throw StateError('no window');
      final ok = await a.request(clientId: 'c', clientName: 'n', tool: 't', summary: 's');
      expect(ok, false); // timed out, not crashed
      expect(a.pending, isEmpty);
    });
  });

  group('clients', () {
    test('loading again never drops an assistant created while it was loading', () async {
      SharedPreferences.setMockInitialValues({});
      final c = McpClients();
      final loading = c.load();
      final created = await c.create('Late');
      await loading;
      await c.load(); // second load is a no-op
      expect(c.clients.map((x) => x.name), ['Late']);
      expect(c.authenticate(created!.token), isNotNull);
    });

    test('names are cleaned', () async {
      SharedPreferences.setMockInitialValues({});
      final c = McpClients();
      final n = (await c.create('  Evil\n\u202E name  '))!;
      expect(n.record.name.contains('\n'), false);
      expect(n.record.name.contains('\u202E'), false);
      expect((await c.create('   '))!.record.name, 'Assistant');
    });
  });

  group('privacy across browsers', () {
    test('a site private in any one browser is hidden everywhere', () {
      final source = FakeSource({
        'web:secret.com': [rec(today, 100)],
        'web:secret.com::b2': [rec(today, 100)],
        'web:fine.com': [rec(today, 100)],
      }, {
        'web:secret.com': md('Personal'),
        'web:secret.com::b2': md('Personal', isPrivate: true),
        'web:fine.com': md('News'),
      }, today: today);
      final policy = McpPolicy(read: (k) => {'mcp.enabled': true}[k]);
      final r = McpDataReader(source, policy);
      final names = r.aggregate(McpRange(today, today)).map((e) => e.key).toList();
      expect(names, ['web:fine.com']);
      expect(r.matchKeys('secret', site: true), isEmpty);
      expect(r.isVisibleKey('web:secret.com'), false);
    });
  });

  group('limits status', () {
    test('a site used in two browsers is measured once, and unused limits are listed', () async {
      final source = FakeSource({
        'web:a.com::b1': [rec(today, 1800)],
        'web:a.com::b2': [rec(today, 1800)],
        'com.x.App': [rec(today, 600)],
      }, {
        'web:a.com::b1': md('News', limit: 3600),
        'web:a.com::b2': md('News', limit: 3600),
        'com.x.App': md('Work'),
        'com.y.Idle': md('Work', limit: 1800),
      }, today: today);
      final policy = McpPolicy(read: (k) => {'mcp.enabled': true}[k]);
      final t = McpTools(McpDataReader(source, policy), policy)
          .build()
          .firstWhere((x) => x.name == 'get_limits_status');
      final r = await t.handler({}, _caller);
      final rows = r['limits'] as List;
      expect(rows, hasLength(2));
      final site = rows.firstWhere((x) => x['type'] == 'website');
      expect(site['used']['seconds'], 3600);
      expect(site['status'], 'exceeded');
      expect(rows.any((x) => x['used']['seconds'] == 0), true);
    });
  });
}
