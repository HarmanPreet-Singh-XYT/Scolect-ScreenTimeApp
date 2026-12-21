import 'dart:async';
import 'dart:convert';

import 'mcp_categories.dart';

/// Pure-Dart MCP (Model Context Protocol) core: JSON-RPC 2.0 envelope,
/// lifecycle (`initialize`, `ping`) and the tools surface. No Flutter or
/// dart:io imports so it can be unit tested without the app.
///
/// Stateless by design: there are no sessions and no server-initiated
/// messages, so every request stands alone (Streamable HTTP, JSON responses).

typedef Json = Map<String, dynamic>;

/// Protocol revisions this server can speak, newest first.
const List<String> kSupportedProtocolVersions = [
  '2025-11-25',
  '2025-06-18',
  '2025-03-26',
];

/// JSON-RPC error codes.
class RpcError {
  static const parse = -32700;
  static const invalidRequest = -32600;
  static const methodNotFound = -32601;
  static const invalidParams = -32602;
  static const internal = -32603;
  static const unavailable = -32000;
}

/// Thrown by a tool handler to report a failure the model can read and act
/// on (shown as an `isError` tool result, not a protocol error).
class McpToolException implements Exception {
  final String message;
  const McpToolException(this.message);
  @override
  String toString() => message;
}

/// Who is calling. Resolved from the bearer token by the HTTP layer.
class McpCaller {
  final String id;
  final String name;

  /// Per-client cap on how far back data may reach; null = use the global cap.
  final int? rangeDays;

  const McpCaller({required this.id, required this.name, this.rangeDays});
}

class McpTool {
  /// Short snake_case name.
  final String name;
  final String title;
  final String description;
  final Json inputSchema;

  /// Which scope group this tool belongs to (see [McpPolicy]).
  final String group;

  /// Whether the tool only reads. Phase 0 ships read-only tools; the flag is
  /// published as the `readOnlyHint` annotation, but policy never trusts it.
  final bool readOnly;

  /// Overrides the protocol's default call timeout (write tools wait for the
  /// user to approve, so they need longer).
  final Duration? timeout;

  /// Whether repeating the call with the same arguments changes nothing more.
  final bool? idempotent;

  final FutureOr<Json> Function(Json args, McpCaller caller) handler;

  const McpTool({
    required this.name,
    required this.title,
    required this.description,
    required this.inputSchema,
    required this.group,
    required this.handler,
    this.readOnly = true,
    this.timeout,
    this.idempotent,
  });

  Json toListing() => {
        'name': name,
        'title': title,
        'description': description,
        'inputSchema': inputSchema,
        'annotations': {
          'readOnlyHint': readOnly,
          'destructiveHint': false,
          'idempotentHint': idempotent ?? readOnly,
          'openWorldHint': false,
        },
      };
}

/// What the protocol layer needs to know about policy. Implemented by
/// `McpPolicy`; a fake is used in tests.
abstract class McpToolGate {
  bool isToolEnabled(McpTool tool, McpCaller caller);
}

/// A read-only document an assistant can attach as context. It is backed by a
/// read tool, so it is hidden whenever that tool is off or out of scope.
class McpResource {
  const McpResource({
    required this.uri,
    required this.name,
    required this.description,
    required this.tool,
    this.arguments = const {},
  });

  final String uri;
  final String name;
  final String description;

  /// The read tool whose result is this resource.
  final String tool;
  final Json arguments;

  Json toListing() => {
        'uri': uri,
        'name': name,
        'description': description,
        'mimeType': 'application/json',
      };
}

/// A canned request the user can pick in the assistant's UI. Text only; it
/// never contains screen-time data (the assistant fetches that with tools).
class McpPrompt {
  const McpPrompt({
    required this.name,
    required this.title,
    required this.description,
    required this.text,
    this.arguments = const [],
  });

  final String name;
  final String title;
  final String description;

  /// May contain `{argument}` placeholders.
  final String text;

  /// Each: {name, description, required}.
  final List<Json> arguments;

  Json toListing() => {
        'name': name,
        'title': title,
        'description': description,
        if (arguments.isNotEmpty) 'arguments': arguments,
      };
}

/// One tool call, for the audit log.
class McpAuditEvent {
  final DateTime time;
  final String clientName;
  final String tool;
  final String argsSummary;
  final bool ok;
  final String? error;
  final int bytes;
  final int millis;

  const McpAuditEvent({
    required this.time,
    required this.clientName,
    required this.tool,
    required this.argsSummary,
    required this.ok,
    required this.bytes,
    required this.millis,
    this.error,
  });
}

class McpProtocol {
  McpProtocol({
    required List<McpTool> tools,
    required this.gate,
    this.serverName = 'scolect',
    this.serverVersion = '1.0.0',
    this.instructions = '',
    this.callTimeout = const Duration(seconds: 10),
    this.maxResultBytes = 96 * 1024,
    this.onAudit,
    this.resources = const [],
    this.prompts = const [],
    this.compact,
    this.compactInstructions = '',
  }) : _tools = {for (final t in tools) t.name: t};

  /// Whether the tool list is compact right now (read live, so the Settings
  /// switch takes effect without a restart). In compact mode `tools/list`
  /// holds a few common tools plus three lookup tools instead of every tool.
  final bool Function()? compact;
  final String compactInstructions;
  bool get _compact => compact?.call() ?? false;

  static const String listToolsName = 'list_tools';
  static const String callReadName = 'call_read_tool';
  static const String callWriteName = 'call_write_tool';
  static const Set<String> _metaNames = {listToolsName, callReadName, callWriteName};

  final List<McpResource> resources;
  final List<McpPrompt> prompts;

  final Map<String, McpTool> _tools;
  final McpToolGate gate;
  final String serverName;
  final String serverVersion;
  final String instructions;
  final Duration callTimeout;
  final int maxResultBytes;
  final void Function(McpAuditEvent event)? onAudit;

  /// Picks the version to speak: the client's if we support it, otherwise our
  /// newest (the client then decides whether to continue).
  static String negotiateVersion(String? requested) =>
      requested != null && kSupportedProtocolVersions.contains(requested)
          ? requested
          : kSupportedProtocolVersions.first;

  /// Handles one decoded JSON-RPC message. Returns the response, or null for a
  /// notification (which gets no body).
  Future<Json?> handle(Object? message, McpCaller caller) async {
    if (message is! Map) {
      return _error(null, RpcError.invalidRequest, 'Request must be a JSON object');
    }
    final id = message['id'];
    final method = message['method'];
    final hasId = message.containsKey('id');

    if (message['jsonrpc'] != '2.0' || method is! String) {
      return hasId
          ? _error(id, RpcError.invalidRequest, 'Not a valid JSON-RPC 2.0 request')
          : null;
    }
    if (hasId && id is! String && id is! num) {
      return _error(null, RpcError.invalidRequest, 'Invalid request id');
    }

    final rawParams = message['params'];
    final params = rawParams is Map ? Map<String, dynamic>.from(rawParams) : <String, dynamic>{};

    // Notifications (no id) never get a response.
    if (!hasId) return null;

    try {
      switch (method) {
        case 'initialize':
          return _ok(id, {
            'protocolVersion':
                negotiateVersion(params['protocolVersion'] as String?),
            'capabilities': {
              'tools': {'listChanged': false},
              if (resources.isNotEmpty)
                'resources': {'subscribe': false, 'listChanged': false},
              if (prompts.isNotEmpty) 'prompts': {'listChanged': false},
            },
            'serverInfo': {'name': serverName, 'version': serverVersion},
            if (instructions.isNotEmpty)
              'instructions': _compact && compactInstructions.isNotEmpty
                  ? '$instructions $compactInstructions'
                  : instructions,
          });
        case 'ping':
          return _ok(id, <String, dynamic>{});
        case 'tools/list':
          return _ok(id, {
            'tools': _compact
                ? [
                    for (final t in _tools.values)
                      if (kDirectTools.contains(t.name) && gate.isToolEnabled(t, caller)) t.toListing(),
                    for (final m in _metaTools)
                      if (gate.isToolEnabled(m, caller)) m.toListing(),
                  ]
                : [
                    for (final t in _tools.values)
                      if (gate.isToolEnabled(t, caller)) t.toListing(),
                  ],
          });
        case 'tools/call':
          return _ok(id, await _callTool(params, caller));
        case 'resources/list':
          return _ok(id, {
            'resources': [
              for (final r in resources)
                if (_resourceVisible(r, caller)) r.toListing(),
            ],
          });
        case 'resources/templates/list':
          return _ok(id, {'resourceTemplates': <Json>[]});
        case 'resources/read':
          return _ok(id, await _readResource(params, caller));
        case 'prompts/list':
          return _ok(id, {
            'prompts': [for (final p in prompts) p.toListing()],
          });
        case 'prompts/get':
          return _ok(id, _getPrompt(params));
        default:
          return _error(id, RpcError.methodNotFound, 'Method not found: $method');
      }
    } on _InvalidParams catch (e) {
      return _error(id, RpcError.invalidParams, e.message);
    } catch (e) {
      return _error(id, RpcError.internal, 'Internal error');
    }
  }

  bool _resourceVisible(McpResource r, McpCaller caller) {
    final tool = _tools[r.tool];
    return tool != null && gate.isToolEnabled(tool, caller);
  }

  Future<Json> _readResource(Json params, McpCaller caller) async {
    final uri = params['uri'];
    if (uri is! String) throw _InvalidParams('Missing resource uri');
    final match = resources.where((r) => r.uri == uri);
    if (match.isEmpty || !_resourceVisible(match.first, caller)) {
      throw _InvalidParams('Unknown resource: ${uri.length > 80 ? uri.substring(0, 80) : uri}');
    }
    final r = match.first;
    final tool = _tools[r.tool]!;
    final started = DateTime.now();
    try {
      final result = await Future.sync(() => tool.handler(r.arguments, caller))
          .timeout(tool.timeout ?? callTimeout);
      final text = jsonEncode(result);
      if (text.length > maxResultBytes) {
        throw _InvalidParams('The resource is too large.');
      }
      _audit(tool, caller, {'resource': r.uri}, started, ok: true, bytes: text.length);
      return {
        'contents': [
          {'uri': r.uri, 'mimeType': 'application/json', 'text': text},
        ],
      };
    } on McpToolException catch (e) {
      _audit(tool, caller, {'resource': r.uri}, started, ok: false, error: e.message);
      throw _InvalidParams(e.message);
    } on TimeoutException {
      _audit(tool, caller, {'resource': r.uri}, started, ok: false, error: 'timeout');
      throw _InvalidParams('The resource took too long to read.');
    }
  }

  Json _getPrompt(Json params) {
    final name = params['name'];
    if (name is! String) throw _InvalidParams('Missing prompt name');
    final match = prompts.where((p) => p.name == name);
    if (match.isEmpty) throw _InvalidParams('Unknown prompt: $name');
    final p = match.first;
    final raw = params['arguments'];
    final given = raw is Map ? raw : const {};
    var text = p.text;
    for (final a in p.arguments) {
      final key = a['name'] as String;
      final v = given[key];
      if (a['required'] == true && (v is! String || v.trim().isEmpty)) {
        throw _InvalidParams('Missing argument: $key');
      }
      // Argument values are inserted as plain, length-limited text.
      final allowed = a['enum'];
      final clean = v is String && (allowed is! List || allowed.contains(v.trim()))
          ? v.replaceAll(RegExp(r'[\u0000-\u001f\u007f"{}]'), ' ').trim()
          : '';
      text = text.replaceAll('{$key}',
          clean.isEmpty ? (a['default'] as String? ?? '') : (clean.length > 60 ? clean.substring(0, 60) : clean));
    }
    return {
      'description': p.description,
      'messages': [
        {
          'role': 'user',
          'content': {'type': 'text', 'text': text},
        },
      ],
    };
  }

  late final List<McpTool> _metaTools = [
    McpTool(
      name: listToolsName,
      title: 'List Scolect tools',
      description:
          'Scolect has many tools, grouped by category. With no arguments this lists the categories and the tool names in each. '
          'Pass "category" or "names" to get the full description and input schema of those tools, then run them with call_read_tool (reads) or call_write_tool (changes).',
      group: 'general',
      inputSchema: {
        'type': 'object',
        'properties': {
          'category': {'type': 'string', 'description': 'A category id from the overview.'},
          'names': {
            'type': 'array',
            'items': {'type': 'string'},
            'maxItems': 12,
            'description': 'Tool names to describe.',
          },
        },
        'additionalProperties': false,
      },
      handler: _listTools,
    ),
    McpTool(
      name: callReadName,
      title: 'Run a read-only Scolect tool',
      description:
          'Run a read-only tool found with list_tools. Pass its name and its arguments object. Never changes anything.',
      group: 'general',
      inputSchema: _callSchema,
      handler: (a, c) => throw const McpToolException('unreachable'),
    ),
    McpTool(
      name: callWriteName,
      title: 'Run a Scolect tool that changes something',
      description:
          'Run a tool that changes a setting, found with list_tools. Pass its name and its arguments object. The user may be asked to approve it in Scolect.',
      group: 'general',
      readOnly: false,
      timeout: const Duration(seconds: 60),
      inputSchema: _callSchema,
      handler: (a, c) => throw const McpToolException('unreachable'),
    ),
  ];

  static const Json _callSchema = {
    'type': 'object',
    'properties': {
      'name': {'type': 'string', 'description': 'Tool name from list_tools.'},
      'arguments': {'type': 'object', 'description': 'The tool\'s arguments.'},
    },
    'required': ['name'],
    'additionalProperties': false,
  };

  /// Many tools take the same period or limit arguments. When two or more of
  /// the listed tools share an identical, sizeable property, it is written once
  /// under `sharedProperties` and the tools point at it, so a category listing
  /// does not repeat it for every tool.
  static Json _shareProperties(List<Json> tools) {
    final defs = <String, Set<String>>{};
    final uses = <String, int>{};
    Map? props(Json t) => (t['inputSchema'] as Map?)?['properties'] as Map?;
    for (final t in tools) {
      props(t)?.forEach((k, v) {
        defs.putIfAbsent('$k', () => {}).add(jsonEncode(v));
        uses['$k'] = (uses['$k'] ?? 0) + 1;
      });
    }
    final shared = <String>{
      for (final e in defs.entries)
        if (e.value.length == 1 && (uses[e.key] ?? 0) >= 2 && e.value.first.length >= 60) e.key,
    };
    if (shared.isEmpty) return {'tools': tools};
    final sharedDefs = <String, dynamic>{};
    final out = <Json>[];
    for (final t in tools) {
      final schema = Map<String, dynamic>.from(t['inputSchema'] as Map);
      final p = Map<String, dynamic>.from(schema['properties'] as Map);
      for (final k in shared) {
        if (!p.containsKey(k)) continue;
        sharedDefs[k] ??= p[k];
        p[k] = {r'$ref': '#/sharedProperties/$k'};
      }
      out.add({...t, 'inputSchema': {...schema, 'properties': p}});
    }
    return {
      'sharedProperties': sharedDefs,
      'note': r'A property written as {"$ref":"#/sharedProperties/x"} has the definition given once under sharedProperties.',
      'tools': out,
    };
  }

  Json _listTools(Json args, McpCaller caller) {
    final enabled = [
      for (final t in _tools.values)
        if (gate.isToolEnabled(t, caller)) t,
    ];
    Json detail(McpTool t) => {
          'name': t.name,
          'kind': t.readOnly ? 'read' : 'write',
          'description': t.description,
          'inputSchema': t.inputSchema,
        };
    final names = args['names'];
    final category = args['category'];
    if (names != null && (names is! List || names.length > 12 || names.any((n) => n is! String))) {
      throw const McpToolException('"names" must be a list of at most 12 tool names.');
    }
    if (category != null && category is! String) {
      throw const McpToolException('"category" must be a category id.');
    }
    if (names != null) {
      final want = (names as List).cast<String>().toSet();
      return {
        ..._shareProperties([for (final t in enabled) if (want.contains(t.name)) detail(t)]),
        if (want.any((n) => !enabled.any((t) => t.name == n)))
          'unknown': [for (final n in want) if (!enabled.any((t) => t.name == n)) n.length > 60 ? n.substring(0, 60) : n],
      };
    }
    if (category != null) {
      if (!kToolCategories.any((c) => c.id == category)) {
        throw McpToolException(
            'Unknown category. Use one of: ${kToolCategories.map((c) => c.id).join(', ')}.');
      }
      return {
        'category': category,
        ..._shareProperties([
          for (final t in enabled)
            if (toolCategoryOf(t.name) == category) detail(t),
        ]),
      };
    }
    return {
      'categories': [
        for (final c in kToolCategories)
          () {
            final inCat = [for (final t in enabled) if (toolCategoryOf(t.name) == c.id) t];
            if (inCat.isEmpty) return null;
            return {
              'id': c.id,
              'about': c.description,
              'tools': [for (final t in inCat) t.readOnly ? t.name : '${t.name} (changes)'],
            };
          }(),
      ].whereType<Json>().toList(),
      'howTo':
          'Describe the tools you need with list_tools {category} or {names}, then run them with call_read_tool or call_write_tool {name, arguments}. Tools marked (changes) need call_write_tool.',
    };
  }

  Future<Json> _callTool(Json params, McpCaller caller) async {
    final name = params['name'];
    if (name is! String) throw _InvalidParams('Missing tool name');
    if (name == callReadName || name == callWriteName) {
      return _callViaMeta(name, params['arguments'], caller);
    }
    if (name == listToolsName) {
      final meta = _metaTools.first;
      if (!gate.isToolEnabled(meta, caller)) throw _InvalidParams('Unknown tool: $name');
      final raw = params['arguments'];
      if (raw != null && raw is! Map) throw _InvalidParams('arguments must be an object');
      final args = raw == null ? <String, dynamic>{} : Map<String, dynamic>.from(raw as Map);
      final started = DateTime.now();
      try {
        final result = _listTools(args, caller);
        final text = jsonEncode(result);
        _audit(meta, caller, args, started, ok: true, bytes: text.length);
        return {
          'content': [
            {'type': 'text', 'text': text},
          ],
          'isError': false,
        };
      } on McpToolException catch (e) {
        _audit(meta, caller, args, started, ok: false, error: e.message);
        return _toolError(e.message);
      }
    }
    final tool = _tools[name];
    // Disabled tools look exactly like unknown tools.
    if (tool == null || !gate.isToolEnabled(tool, caller)) {
      throw _InvalidParams('Unknown tool: $name');
    }
    final rawArgs = params['arguments'];
    if (rawArgs != null && rawArgs is! Map) {
      throw _InvalidParams('arguments must be an object');
    }
    final args =
        rawArgs == null ? <String, dynamic>{} : Map<String, dynamic>.from(rawArgs as Map);

    final started = DateTime.now();
    try {
      final result = await Future.sync(() => tool.handler(args, caller))
          .timeout(tool.timeout ?? callTimeout);
      final text = jsonEncode(result);
      if (text.length > maxResultBytes) {
        throw const McpToolException(
            'The result is too large. Ask for a shorter date range or a smaller limit.');
      }
      _audit(tool, caller, args, started, ok: true, bytes: text.length);
      return {
        'content': [
          {'type': 'text', 'text': text},
        ],
        'isError': false,
      };
    } on McpToolException catch (e) {
      _audit(tool, caller, args, started, ok: false, error: e.message);
      return _toolError(e.message);
    } on TimeoutException {
      _audit(tool, caller, args, started, ok: false, error: 'timeout');
      return _toolError('The request took too long. Try a shorter date range.');
    } catch (e) {
      _audit(tool, caller, args, started, ok: false, error: 'internal');
      return _toolError('The tool failed unexpectedly.');
    }
  }

  /// `call_read_tool` / `call_write_tool`: runs another tool by name through the
  /// normal path, so the same switches, approvals, limits and logging apply.
  /// Reads and writes go through separate entry points so a client that
  /// auto-allows read-only tools does not also auto-allow changes.
  Future<Json> _callViaMeta(String via, Object? rawArgs, McpCaller caller) async {
    final meta = _metaTools.firstWhere((m) => m.name == via);
    if (!gate.isToolEnabled(meta, caller)) throw _InvalidParams('Unknown tool: $via');
    if (rawArgs is! Map) return _toolError('Pass {"name": ..., "arguments": {...}}.');
    final inner = rawArgs['name'];
    if (inner is! String) return _toolError('"name" is required. Use list_tools to see the tools.');
    final innerArgs = rawArgs['arguments'];
    if (innerArgs != null && innerArgs is! Map) {
      return _toolError('"arguments" must be an object.');
    }
    final tool = _tools[inner];
    final short = inner.length > 60 ? inner.substring(0, 60) : inner;
    if (_metaNames.contains(inner) || tool == null || !gate.isToolEnabled(tool, caller)) {
      return _toolError('Unknown tool "$short". Use list_tools to see the available tools.');
    }
    if (via == callReadName && !tool.readOnly) {
      return _toolError('"$short" changes something. Run it with call_write_tool.');
    }
    if (via == callWriteName && tool.readOnly) {
      return _toolError('"$short" only reads. Run it with call_read_tool.');
    }
    return _callTool({'name': inner, 'arguments': innerArgs}, caller);
  }

  void _audit(McpTool tool, McpCaller caller, Json args, DateTime started,
      {required bool ok, int bytes = 0, String? error}) {
    final cb = onAudit;
    if (cb == null) return;
    cb(McpAuditEvent(
      time: started,
      clientName: caller.name,
      tool: tool.name,
      argsSummary: summarizeArgs(args),
      ok: ok,
      error: error,
      bytes: bytes,
      millis: DateTime.now().difference(started).inMilliseconds,
    ));
  }

  /// Compact, bounded `key=value` rendering of arguments for the log.
  static String summarizeArgs(Json args) {
    if (args.isEmpty) return '';
    // Only plain values are printed; a nested structure (which could be made
    // arbitrarily deep) is shown by its type.
    String show(Object? v) {
      if (v is String) return v.length > 60 ? '${v.substring(0, 59)}…' : v;
      if (v is num || v is bool || v == null) return '$v';
      return v is List ? '[…]' : '{…}';
    }

    final text = args.entries
        .take(12)
        .map((e) => '${e.key.length > 30 ? e.key.substring(0, 30) : e.key}=${show(e.value)}')
        .join(', ')
        .replaceAll(RegExp(r'[\u0000-\u001f\u007f]'), ' ');
    return text.length <= 120 ? text : '${text.substring(0, 119)}…';
  }

  static Json _toolError(String message) => {
        'content': [
          {'type': 'text', 'text': message},
        ],
        'isError': true,
      };

  static Json _ok(Object? id, Json result) =>
      {'jsonrpc': '2.0', 'id': id, 'result': result};

  static Json _error(Object? id, int code, String message) => {
        'jsonrpc': '2.0',
        'id': id,
        'error': {'code': code, 'message': message},
      };

  /// Public so the HTTP layer can produce protocol errors in the same shape.
  static Json errorResponse(Object? id, int code, String message) =>
      _error(id, code, message);
}

class _InvalidParams implements Exception {
  final String message;
  _InvalidParams(this.message);
}
