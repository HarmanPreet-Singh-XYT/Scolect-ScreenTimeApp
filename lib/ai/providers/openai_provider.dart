import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../ai_models.dart';
import 'ai_http.dart';

/// Chat Completions API. Also covers OpenRouter, Groq, Together, Mistral,
/// DeepSeek, LM Studio, Ollama's `/v1` and most other hosted services.
class OpenAiProvider implements AiProvider {
  OpenAiProvider({
    required this.baseUrl,
    required this.apiKey,
    this.headers = const {},
    http.Client? client,
  }) : _http = AiHttp(client: client);

  final String baseUrl;
  final String apiKey;
  final Map<String, String> headers;
  final AiHttp _http;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (apiKey.isNotEmpty) 'Authorization': 'Bearer $apiKey',
        ...headers,
      };

  static List<Json> encodeMessages(AiRequest r) {
    final out = <Json>[];
    if (r.system.isNotEmpty) out.add({'role': 'system', 'content': r.system});
    for (final m in r.messages) {
      switch (m.role) {
        case AiRole.user:
          out.add({'role': 'user', 'content': m.text});
        case AiRole.assistant:
          out.add({
            'role': 'assistant',
            'content': m.text.isEmpty && m.toolCalls.isNotEmpty ? null : m.text,
            if (m.toolCalls.isNotEmpty)
              'tool_calls': [
                for (final c in m.toolCalls)
                  {
                    'id': c.id,
                    'type': 'function',
                    'function': {'name': c.name, 'arguments': jsonEncode(c.args)},
                  },
              ],
          });
        case AiRole.tool:
          out.add({'role': 'tool', 'tool_call_id': m.toolCallId, 'content': m.text});
      }
    }
    return out;
  }

  @override
  Stream<AiEvent> stream(AiRequest r, AiCancelToken cancel) async* {
    final body = <String, dynamic>{
      'model': r.model,
      'messages': encodeMessages(r),
      'stream': true,
      'stream_options': {'include_usage': true},
      if (r.tools.isNotEmpty)
        'tools': [
          for (final t in r.tools)
            {
              'type': 'function',
              'function': {'name': t.name, 'description': t.description, 'parameters': t.schema},
            },
        ],
      if (r.temperature != null) 'temperature': r.temperature,
      if (r.maxTokens != null) 'max_tokens': r.maxTokens,
      if (r.effort != null && r.effort != AiEffort.off) 'reasoning_effort': r.effort!.name,
    };
    http.Client? client;
    final req = http.Request('POST', Uri.parse(joinUrl(baseUrl, '/v1/chat/completions')))
      ..headers.addAll(_headers)
      ..body = jsonEncode(body);
    final res = await _http.send(req, cancel, track: (c) => client = c);
    try {
      if (res.statusCode ~/ 100 != 2) await AiHttp.fail(res);

      final calls = <int, _PartialCall>{};
      String? finish;
      await for (final e in parseSse(AiHttp.withIdleTimeout(res.stream))) {
        if (e.data.trim() == '[DONE]') break;
        Object? j;
        try {
          j = jsonDecode(e.data);
        } catch (_) {
          continue; // keep-alive or partial noise
        }
        if (j is! Map) continue;
        final err = j['error'];
        if (err != null) {
          throw httpFailure(500, jsonEncode({'error': err}), const {});
        }
        final usage = j['usage'];
        if (usage is Map) {
          yield AiUsageEvent(
            inputTokens: (usage['prompt_tokens'] as num?)?.toInt(),
            outputTokens: (usage['completion_tokens'] as num?)?.toInt(),
          );
        }
        final choices = j['choices'];
        if (choices is! List || choices.isEmpty || choices.first is! Map) continue;
        final choice = choices.first as Map;
        final delta = choice['delta'];
        if (delta is Map) {
          final text = delta['content'];
          if (text is String && text.isNotEmpty) yield AiTextDelta(text);
          final reasoning = delta['reasoning_content'] ?? delta['reasoning'];
          if (reasoning is String && reasoning.isNotEmpty) yield AiReasoningDelta(reasoning);
          final tc = delta['tool_calls'];
          if (tc is List) {
            for (final t in tc) {
              if (t is! Map) continue;
              final index = (t['index'] as num?)?.toInt() ?? calls.length;
              final p = calls.putIfAbsent(index, _PartialCall.new);
              if (t['id'] is String && (t['id'] as String).isNotEmpty) p.id = t['id'] as String;
              final f = t['function'];
              if (f is Map) {
                if (f['name'] is String) p.name += f['name'] as String;
                if (f['arguments'] is String) p.args.write(f['arguments'] as String);
              }
            }
          }
        }
        if (choice['finish_reason'] is String) finish = choice['finish_reason'] as String;
      }
      if (cancel.isCancelled) throw AiException(AiErrorKind.cancelled, 'Stopped');

      final keys = calls.keys.toList()..sort();
      for (final k in keys) {
        final p = calls[k]!;
        if (p.name.isEmpty) continue;
        yield AiToolCallEvent(AiToolCall(
          id: p.id.isEmpty ? 'call_${DateTime.now().microsecondsSinceEpoch}_$k' : p.id,
          name: p.name,
          args: _parseArgs(p.args.toString()),
        ));
      }
      yield AiDoneEvent(
        reason: switch (finish) {
          'tool_calls' || 'function_call' => 'tool_calls',
          'length' => 'length',
          'content_filter' => 'filtered',
          _ => calls.isNotEmpty ? 'tool_calls' : 'stop',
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

  /// Models sometimes send empty, partial or non-object arguments.
  static Json _parseArgs(String raw) {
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
    final res = await _get('/v1/models');
    final j = jsonDecode(res);
    final data = j is Map ? j['data'] : null;
    if (data is! List) {
      // Ollama's native list, in case the user pointed at it.
      final models = j is Map ? j['models'] : null;
      if (models is List) {
        return [for (final m in models) if (m is Map && m['name'] is String) m['name'] as String]..sort();
      }
      return const [];
    }
    return [for (final m in data) if (m is Map && m['id'] is String) m['id'] as String]..sort();
  }

  @override
  Future<void> test() async {
    await _get('/v1/models');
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

class _PartialCall {
  String id = '';
  String name = '';
  final StringBuffer args = StringBuffer();
}
