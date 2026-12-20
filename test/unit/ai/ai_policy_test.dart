import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_policy.dart';

void main() {
  test('reads ai.* settings, not mcp.* ones', () {
    final values = <String, Object?>{
      'ai.scope.apps': false,
      'ai.scope.websites': true,
      'ai.scope.rangeDays': 7,
      'ai.allowWrites': true,
      'mcp.scope.apps': true, // must be ignored
      'mcp.allowWrites': false,
    };
    final p = buildAiPolicy(read: (k) => values[k]);
    expect(p.scopeApps, isFalse);
    expect(p.scopeWebsites, isTrue);
    expect(p.allowWrites, isTrue);
    expect(p.globalRangeDays, 7);
  });

  test('is always enabled and never audits', () {
    final p = buildAiPolicy(read: (_) => null);
    expect(p.enabled, isTrue);
    expect(p.auditLogEnabled, isFalse);
  });

  test('sensitive scopes stay off by default', () {
    final p = buildAiPolicy(read: (_) => null);
    expect(p.scopeWindowTitles, isFalse);
    expect(p.scopeManualLog, isFalse);
    expect(p.scopeDevices, isFalse);
  });
}
