import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../ai_models.dart';
import 'ai_http.dart';

/// Anthropic Messages API.
class AnthropicProvider implements AiProvider {
  AnthropicProvider({
    required this.baseUrl,
    required this.apiKey,
    this.headers = const {},
    http.Client? client,
  }) : _http = AiHttp(client: client);

  final String baseUrl;
  final String apiKey;
  final Map<String, String> headers;
  final AiHttp _http;

  static const int defaultMaxTokens = 8192;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
        // Needed when the request comes from a browser page (the extension).
        'anthropic-dangerous-direct-browser-access': 'true',
        ...headers,
      };

  /// Anthropic wants alternating roles, with tool results as user content.
  static List<Json> encodeMessages(AiRequest r) {
    final out = <Json>[];
    void push(String role, List<Json> blocks) {
      if (blocks.isEmpty) return;
      if (out.isNotEmpty && out.last['role'] == role) {
        (out.last['content'] as List).addAll(blocks);
      } else {
        out.add({'role': role, 'content': blocks});
      }
    }

    for (final m in r.messages) {
      switch (m.role) {
        case AiRole.user:
          if (m.text.trim().isNotEmpty) push('user', [{'type': 'text', 'text': m.text}]);
        case AiRole.assistant:
          push('assistant', [
            if (m.text.trim().isNotEmpty) {'type': 'text', 'text': m.text},
            for (final c in m.toolCalls)
              {'type': 'tool_use', 'id': c.id, 'name': c.name, 'input': c.args},
          ]);
        case AiRole.tool:
          push('user', [
            {
              'type': 'tool_result',
              'tool_use_id': m.toolCallId,
              'content': m.text,
              if (m.isError) 'is_error': true,
            },
          ]);
      }
    }
    return out;
  }

  @override
  Stream<AiEvent> stream(AiRequest r, AiCancelToken cancel) async* {
    final body = <String, dynamic>{
      'model': r.model,
      'max_tokens': r.maxTokens ?? defaultMaxTokens,
      'stream': true,
      if (r.system.isNotEmpty)
        'system': [
          {'type': 'text', 'text': r.system, 'cache_control': {'type': 'ephemeral'}},
        ],
      'messages': encodeMessages(r),
      if (r.tools.isNotEmpty)
        'tools': [
          for (var i = 0; i < r.tools.length; i++)
            {
              'name': r.tools[i].name,
              'description': r.tools[i].description,
              'input_schema': r.tools[i].schema,
              if (i == r.tools.length - 1) 'cache_control': {'type': 'ephemeral'},
            },
        ],
      if (r.temperature != null) 'temperature': r.temperature,
      // Effort steers how much the model thinks (adaptive thinking stays on).
      // There is no "off": the lowest level is the closest.
      if (r.effort != null)
        'output_config': {'effort': r.effort == AiEffort.off ? 'low' : r.effort!.name},
    };
    http.Client? client;
    final req = http.Request('POST', Uri.parse(joinUrl(baseUrl, '/v1/messages')))
      ..headers.addAll(_headers)
      ..body = jsonEncode(body);
    final res = await _http.send(req, cancel, track: (c) => client = c);
    try {
      if (res.statusCode ~/ 100 != 2) await AiHttp.fail(res);

      // content block index -> tool call being assembled
      final tools = <int, _Block>{};
      String? stop;
      int? inTokens;
      await for (final e in parseSse(AiHttp.withIdleTimeout(res.stream))) {
        Object? j;
        try {
          j = jsonDecode(e.data);
        } catch (_) {
          continue;
        }
        if (j is! Map) continue;
        switch (j['type']) {
          case 'message_start':
            final u = (j['message'] as Map?)?['usage'];
            if (u is Map) {
              inTokens = ((u['input_tokens'] as num?) ?? 0).toInt() +
                  ((u['cache_read_input_tokens'] as num?) ?? 0).toInt() +
                  ((u['cache_creation_input_tokens'] as num?) ?? 0).toInt();
            }
          case 'content_block_start':
            final i = (j['index'] as num?)?.toInt() ?? 0;
            final b = j['content_block'];
            if (b is Map && b['type'] == 'tool_use') {
              tools[i] = _Block(b['id'] as String? ?? '', b['name'] as String? ?? '');
            }
          case 'content_block_delta':
            final i = (j['index'] as num?)?.toInt() ?? 0;
            final d = j['delta'];
            if (d is! Map) break;
            switch (d['type']) {
              case 'text_delta':
                final t = d['text'];
                if (t is String && t.isNotEmpty) yield AiTextDelta(t);
              case 'thinking_delta':
                final t = d['thinking'];
                if (t is String && t.isNotEmpty) yield AiReasoningDelta(t);
              case 'input_json_delta':
                tools[i]?.args.write(d['partial_json'] as String? ?? '');
            }
          case 'message_delta':
            final d = j['delta'];
            if (d is Map && d['stop_reason'] is String) stop = d['stop_reason'] as String;
            final u = j['usage'];
            if (u is Map) {
              yield AiUsageEvent(
                inputTokens: inTokens,
                outputTokens: (u['output_tokens'] as num?)?.toInt(),
              );
            }
          case 'error':
            final err = j['error'];
            final type = err is Map ? err['type'] : null;
            final status = switch (type) {
              'overloaded_error' => 529,
              'rate_limit_error' => 429,
              'authentication_error' => 401,
              'permission_error' => 403,
              'not_found_error' => 404,
              'invalid_request_error' => 400,
              _ => 500,
            };
            throw httpFailure(status, jsonEncode({'error': err}), const {});
        }
      }
      if (cancel.isCancelled) throw AiException(AiErrorKind.cancelled, 'Stopped');

      final keys = tools.keys.toList()..sort();
      for (final k in keys) {
        final b = tools[k]!;
        if (b.name.isEmpty) continue;
        yield AiToolCallEvent(AiToolCall(id: b.id, name: b.name, args: _args(b.args.toString())));
      }
      yield AiDoneEvent(
        reason: switch (stop) {
          'tool_use' => 'tool_calls',
          'max_tokens' => 'length',
          'refusal' => 'filtered',
          _ => tools.isNotEmpty ? 'tool_calls' : 'stop',
        },
      );
    } on AiException {
      rethrow;
    } catch (e) {
      if (cancel.isCancelled) throw AiException(AiErrorKind.cancelled, 'Stopped');
      throw AiException(AiErrorKind.network, 'The connection was interrupted.');
    } finally {
      client?.close();
    }
  }

  static Json _args(String raw) {
    final s = raw.trim();
    if (s.isEmpty) return {};
    try {
      final v = jsonDecode(s);
      if (v is Map) return Map<String, dynamic>.from(v);
    } catch (_) {}
    return {'_invalid_arguments': s.length > 200 ? s.substring(0, 200) : s};
  }

  @override
  Future<List<String>> listModels() async {
    final res = jsonDecode(await _get('/v1/models?limit=100'));
    final data = res is Map ? res['data'] : null;
    if (data is! List) return const [];
    return [for (final m in data) if (m is Map && m['id'] is String) m['id'] as String];
  }

  @override
  Future<void> test() async {
    await _get('/v1/models?limit=1');
  }

  Future<String> _get(String path) async {
    http.Client? client;
    final req = http.Request('GET', Uri.parse(joinUrl(baseUrl, path)))..headers.addAll(_headers);
    final res = await _http.send(req, null, track: (c) => client = c);
    try {
      if (res.statusCode ~/ 100 != 2) await AiHttp.fail(res);
      return await res.stream.bytesToString().timeout(const Duration(seconds: 20));
    } on AiException {
      rethrow;
    } catch (_) {
      throw AiException(AiErrorKind.network, 'The connection was interrupted.');
    } finally {
      client?.close();
    }
  }
}

class _Block {
  _Block(this.id, this.name);
  final String id;
  final String name;
  final StringBuffer args = StringBuffer();
}
