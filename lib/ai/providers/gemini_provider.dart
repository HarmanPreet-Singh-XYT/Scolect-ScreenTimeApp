import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../ai_models.dart';
import 'ai_http.dart';
import 'schema.dart';

/// Google Gemini (Generative Language API).
class GeminiProvider implements AiProvider {
  GeminiProvider({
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
        // Header, not `?key=`, so the key never shows up in a URL or log.
        'x-goog-api-key': apiKey,
        ...headers,
      };

  static String _modelPath(String model) =>
      model.startsWith('models/') ? model : 'models/$model';

  static List<Json> encodeContents(AiRequest r) {
    final out = <Json>[];
    void push(String role, List<Json> parts) {
      if (parts.isEmpty) return;
      if (out.isNotEmpty && out.last['role'] == role) {
        (out.last['parts'] as List).addAll(parts);
      } else {
        out.add({'role': role, 'parts': parts});
      }
    }

    for (final m in r.messages) {
      switch (m.role) {
        case AiRole.user:
          if (m.text.trim().isNotEmpty) push('user', [{'text': m.text}]);
        case AiRole.assistant:
          push('model', [
            if (m.text.trim().isNotEmpty) {'text': m.text},
            for (final c in m.toolCalls)
              {
                'functionCall': {'name': c.name, 'args': c.args},
                if (c.meta?['thoughtSignature'] != null)
                  'thoughtSignature': c.meta!['thoughtSignature'],
              },
          ]);
        case AiRole.tool:
          Object? parsed;
          try {
            parsed = jsonDecode(m.text);
          } catch (_) {}
          push('user', [
            {
              'functionResponse': {
                'name': m.toolName ?? 'tool',
                'response': m.isError
                    ? {'error': m.text}
                    : parsed is Map
                        ? parsed
                        : {'result': m.text},
              },
            },
          ]);
      }
    }
    return out;
  }

  @override
  Stream<AiEvent> stream(AiRequest r, AiCancelToken cancel) async* {
    final body = <String, dynamic>{
      if (r.system.isNotEmpty)
        'systemInstruction': {
          'parts': [{'text': r.system}],
        },
      'contents': encodeContents(r),
      if (r.tools.isNotEmpty)
        'tools': [
          {
            'functionDeclarations': [
              for (final t in r.tools)
                {'name': t.name, 'description': t.description, 'parameters': geminiSchema(t.schema)},
            ],
          },
        ],
      if (r.temperature != null || r.maxTokens != null || r.effort != null)
        'generationConfig': {
          if (r.temperature != null) 'temperature': r.temperature,
          if (r.maxTokens != null) 'maxOutputTokens': r.maxTokens,
          if (r.effort != null)
            'thinkingConfig': {
              'thinkingBudget': switch (r.effort!) {
                AiEffort.off => 128, // 0 is rejected by models that cannot turn thinking off
                AiEffort.low => 1024,
                AiEffort.medium => 8192,
                AiEffort.high => 24576,
              },
            },
        },
    };
    http.Client? client;
    final url = joinUrl(baseUrl, '/v1beta/${_modelPath(r.model)}:streamGenerateContent?alt=sse');
    final req = http.Request('POST', Uri.parse(url))
      ..headers.addAll(_headers)
      ..body = jsonEncode(body);
    final res = await _http.send(req, cancel, track: (c) => client = c);
    try {
      if (res.statusCode ~/ 100 != 2) await AiHttp.fail(res);

      final calls = <AiToolCall>[];
      String? finish;
      await for (final e in parseSse(AiHttp.withIdleTimeout(res.stream))) {
        Object? j;
        try {
          j = jsonDecode(e.data);
        } catch (_) {
          continue;
        }
        if (j is! Map) continue;
        if (j['error'] != null) {
          throw httpFailure((j['error'] as Map?)?['code'] as int? ?? 500, e.data, const {});
        }
        final feedback = j['promptFeedback'];
        if (feedback is Map && feedback['blockReason'] != null) {
          throw AiException(AiErrorKind.filtered,
              'The request was blocked (${feedback['blockReason']}).');
        }
        final u = j['usageMetadata'];
        if (u is Map) {
          yield AiUsageEvent(
            inputTokens: (u['promptTokenCount'] as num?)?.toInt(),
            outputTokens: (u['candidatesTokenCount'] as num?)?.toInt(),
          );
        }
        final cands = j['candidates'];
        if (cands is! List || cands.isEmpty || cands.first is! Map) continue;
        final cand = cands.first as Map;
        if (cand['finishReason'] is String) finish = cand['finishReason'] as String;
        final content = cand['content'];
        final parts = content is Map ? content['parts'] : null;
        if (parts is! List) continue;
        for (final p in parts) {
          if (p is! Map) continue;
          if (p['functionCall'] is Map) {
            final fc = p['functionCall'] as Map;
            final args = fc['args'];
            calls.add(AiToolCall(
              id: 'call_${DateTime.now().microsecondsSinceEpoch}_${calls.length}',
              name: fc['name'] as String? ?? '',
              args: args is Map ? Map<String, dynamic>.from(args) : {},
              meta: p['thoughtSignature'] != null
                  ? {'thoughtSignature': p['thoughtSignature']}
                  : null,
            ));
          } else if (p['text'] is String && (p['text'] as String).isNotEmpty) {
            if (p['thought'] == true) {
              yield AiReasoningDelta(p['text'] as String);
            } else {
              yield AiTextDelta(p['text'] as String);
            }
          }
        }
      }
      if (cancel.isCancelled) throw AiException(AiErrorKind.cancelled, 'Stopped');

      for (final c in calls) {
        if (c.name.isNotEmpty) yield AiToolCallEvent(c);
      }
      yield AiDoneEvent(
        reason: calls.isNotEmpty
            ? 'tool_calls'
            : switch (finish) {
                'MAX_TOKENS' => 'length',
                'SAFETY' || 'RECITATION' || 'BLOCKLIST' || 'PROHIBITED_CONTENT' => 'filtered',
                _ => 'stop',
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

  @override
  Future<List<String>> listModels() async {
    final j = jsonDecode(await _get('/v1beta/models?pageSize=200'));
    final data = j is Map ? j['models'] : null;
    if (data is! List) return const [];
    return [
      for (final m in data)
        if (m is Map &&
            m['name'] is String &&
            (m['supportedGenerationMethods'] is! List ||
                (m['supportedGenerationMethods'] as List).contains('generateContent')))
          (m['name'] as String).replaceFirst('models/', ''),
    ];
  }

  @override
  Future<void> test() async {
    await _get('/v1beta/models?pageSize=1');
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
