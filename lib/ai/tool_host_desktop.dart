import 'dart:convert';

import '../sections/controller/services/guardian_service.dart';

import '../mcp/mcp_actions.dart';
import '../mcp/mcp_approvals.dart';
import '../mcp/mcp_content.dart';
import '../mcp/mcp_data.dart';
import '../mcp/mcp_features.dart';
import '../mcp/mcp_policy.dart';
import '../mcp/mcp_protocol.dart' show McpCaller, McpProtocol, McpTool;
import '../mcp/mcp_tools.dart';
import '../mcp/mcp_write_tools.dart';
import 'ai_models.dart';
import 'ai_policy.dart';
import 'tool_host_types.dart';

AiToolHost createToolHost() => DesktopToolHost();

/// Runs the MCP tools inside the app, without HTTP or a token. The tools,
/// privacy rules, approvals and undo are the very same code the MCP server
/// uses; only the settings (`ai.*`) and the caller differ.
class DesktopToolHost implements AiToolHost {
  DesktopToolHost({McpPolicy? policy, McpApprovals? approvals})
      : _policy = policy ?? buildAiPolicy(),
        _approvals = approvals ?? McpApprovals(timeout: const Duration(seconds: 55));

  static const McpCaller caller = McpCaller(id: 'in-app-assistant', name: 'Assistant');

  final McpPolicy _policy;
  final McpApprovals _approvals;
  late McpProtocol _protocol;
  late McpDataReader _reader;
  final Map<String, McpTool> _byName = {};
  bool _ready = false;
  int _rpcId = 0;

  @override
  McpApprovals get approvals => _approvals;

  @override
  Future<void> init() async {
    if (_ready) return;
    _reader = McpDataReader(AppStoreDataSource(), _policy);
    final actions = AppActions();
    final features = AppFeatures();
    final writeTools = McpWriteTools(
      features: features,
      reader: _reader,
      policy: _policy,
      actions: actions,
      approvals: _approvals,
      changes: McpChangeLog.instance,
    );
    await McpChangeLog.instance.load();
    final reads = McpTools(_reader, _policy,
        features: features,
        focusNow: () => actions.focus,
        categoryRules: () => [
              for (final r in actions.categoryRules)
                (id: r.id, pattern: r.pattern, category: r.category, enabled: r.enabled),
            ]).build();
    final writes = writeTools.build();
    for (final t in [...reads, ...writes]) {
      _byName[t.name] = t;
    }
    _protocol = McpProtocol(
      tools: [...reads, ...writes],
      gate: _policy,
      serverName: 'scolect-in-app',
      compact: () => _policy.compactTools,
      resources: kMcpResources,
      prompts: kMcpPrompts,
      callTimeout: const Duration(seconds: 15),
      maxResultBytes: 48 * 1024,
    );
    // Undo of earlier changes after a restart goes through the same builder.
    McpChangeLog.instance.resolver = writeTools.undoFrom;
    _ready = true;
  }

  Future<Json> _rpc(String method, Json params) async {
    final res = await _protocol.handle(
        {'jsonrpc': '2.0', 'id': ++_rpcId, 'method': method, 'params': params}, caller);
    return res ?? const {};
  }

  @override
  Future<List<AiToolSpec>> tools() async {
    await init();
    final res = await _rpc('tools/list', {});
    final list = (res['result'] as Map?)?['tools'];
    if (list is! List) return const [];
    return [
      for (final t in list)
        if (t is Map && t['name'] is String)
          AiToolSpec(
            name: t['name'] as String,
            description: (t['description'] as String?) ?? '',
            schema: t['inputSchema'] is Map
                ? Map<String, dynamic>.from(t['inputSchema'] as Map)
                : {'type': 'object', 'properties': <String, dynamic>{}},
          ),
    ];
  }

  @override
  Future<List<AiToolInfo>> catalog() async {
    await init();
    return [for (final t in _byName.values) AiToolInfo(t.name, t.title, !t.readOnly, t.group)];
  }

  @override
  bool isWrite(String name) {
    if (name == McpProtocol.callWriteName) return true;
    final t = _byName[name];
    return t != null && !t.readOnly;
  }

  @override
  String title(String name) => _byName[name]?.title ?? name;

  @override
  Future<AiToolResult> call(String name, Json args) async {
    await init();
    final res = await _rpc('tools/call', {'name': name, 'arguments': args});
    final err = res['error'];
    if (err is Map) {
      return AiToolResult((err['message'] as String?) ?? 'The tool call failed.', isError: true);
    }
    final result = res['result'];
    if (result is! Map) return const AiToolResult('The tool returned nothing.', isError: true);
    final content = result['content'];
    final text = content is List && content.isNotEmpty && content.first is Map
        ? (content.first as Map)['text']?.toString() ?? ''
        : jsonEncode(result['structuredContent'] ?? {});
    final isError = result['isError'] == true;
    return AiToolResult(
      text,
      isError: isError,
      denied: isError && text.startsWith('The user did not approve'),
    );
  }

  @override
  Future<String> context() async {
    final p = _policy;
    final days = p.globalRangeDays;
    final areas = [
      if (p.scopeApps) 'apps',
      if (p.scopeWebsites) 'websites',
      if (p.scopeFocus) 'focus sessions',
      if (p.scopeLimits) 'limits',
      if (p.scopeWindowTitles) 'window titles',
      if (p.scopeManualLog) 'manual log',
      if (p.scopeDevices) 'other devices',
    ];
    return 'History you can read: the last $days days. Areas allowed: ${areas.isEmpty ? 'none' : areas.join(', ')}. '
        '${p.allowWrites ? 'You may propose changes; the user approves each one.' : 'You cannot change anything.'}'
        '${GuardianService.instance.isManaged ? ' This device is managed by a guardian: limits, blocking and tracking settings are locked and only the guardian PIN can change them. If the user asks you to raise, remove or work around a limit, or to change what is tracked or hidden, say that you cannot and that a guardian has to do it; never suggest a workaround.' : ''}';
  }
}
