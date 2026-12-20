import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:screentime/ai/ai_models.dart';
import 'package:screentime/ai/providers/ai_http.dart';
import 'package:screentime/ai/providers/anthropic_provider.dart';
import 'package:screentime/ai/providers/gemini_provider.dart';
import 'package:screentime/ai/providers/openai_provider.dart';
import 'package:screentime/ai/providers/schema.dart';

Stream<List<int>> chunked(String text, int size) async* {
  final bytes = utf8.encode(text);
  for (var i = 0; i < bytes.length; i += size) {
    yield bytes.sublist(i, i + size > bytes.length ? bytes.length : i + size);
  }
}

MockClient sse(String body, {int status = 200, Map<String, String> headers = const {}, void Function(http.BaseRequest)? onRequest, int chunk = 7}) {
  return MockClient.streaming((req, _) async {
    onRequest?.call(req);
    return http.StreamedResponse(chunked(body, chunk), status, headers: headers, request: req);
  });
}

Future<List<AiEvent>> collect(AiProvider p, AiRequest r) => p.stream(r, AiCancelToken()).toList();

AiRequest req({List<AiMessage>? messages, List<AiToolSpec> tools = const []}) => AiRequest(
      model: 'm',
      system: 'sys',
      messages: messages ?? [AiMessage(id: '1', role: AiRole.user, text: 'hi')],
      tools: tools,
    );

void main() {
  group('SSE parser', () {
    test('handles split chunks, CRLF, comments and multibyte characters', () async {
      const body = ': keep-alive\r\nevent: a\r\ndata: {"x":"héllo ✓"}\r\n\r\ndata: one\ndata: two\n\n';
      for (final size in [1, 2, 3, 5, 50]) {
        final events = await parseSse(chunked(body, size)).toList();
        expect(events.length, 2, reason: 'size $size');
        expect(events[0].event, 'a');
        expect(jsonDecode(events[0].data)['x'], 'héllo ✓');
        expect(events[1].data, 'one\ntwo');
      }
    });

    test('a final event without a blank line is still delivered', () async {
      final events = await parseSse(chunked('data: tail', 4)).toList();
      expect(events.single.data, 'tail');
    });
  });

  group('error mapping', () {
    test('auth, rate limit with Retry-After, context length, server', () {
      expect(httpFailure(401, '{"error":{"message":"bad key"}}', {}).kind, AiErrorKind.auth);
      final rl = httpFailure(429, '{"error":{"message":"slow down"}}', {'retry-after': '7'});
      expect(rl.kind, AiErrorKind.rateLimit);
      expect(rl.retryAfter, const Duration(seconds: 7));
      expect(rl.retryable, isTrue);
      expect(httpFailure(402, '{"error":"no credit"}', {}).retryable, isFalse);
      expect(httpFailure(400, '{"error":{"message":"maximum context length is 8192 tokens"}}', {}).kind,
          AiErrorKind.contextLength);
      expect(httpFailure(503, 'down', {}).kind, AiErrorKind.server);
      expect(httpFailure(404, 'nope', {}).kind, AiErrorKind.notFound);
    });

    test('a long html error body is shortened', () {
      final e = httpFailure(500, 'x' * 5000, {});
      expect(e.message.length, lessThanOrEqualTo(300));
    });
  });

  group('url join', () {
    test('does not double slashes or /v1', () {
      expect(joinUrl('https://a.com/v1/', '/v1/chat/completions'), 'https://a.com/v1/chat/completions');
      expect(joinUrl('https://a.com', '/v1/models'), 'https://a.com/v1/models');
      expect(joinUrl('http://localhost:11434/v1', '/v1/models'), 'http://localhost:11434/v1/models');
    });
  });

  group('OpenAI-compatible', () {
    test('streams text, usage and an assembled tool call', () async {
      const body = '''
data: {"choices":[{"delta":{"content":"Hel"}}]}

data: {"choices":[{"delta":{"content":"lo"}}]}

data: {"choices":[{"delta":{"tool_calls":[{"index":0,"id":"c1","function":{"name":"get_top","arguments":"{\\"li"}}]}}]}

data: {"choices":[{"delta":{"tool_calls":[{"index":0,"function":{"arguments":"mit\\":3}"}}]},"finish_reason":"tool_calls"}]}

data: {"choices":[],"usage":{"prompt_tokens":10,"completion_tokens":4}}

data: [DONE]

''';
      http.BaseRequest? seen;
      final p = OpenAiProvider(
          baseUrl: 'https://x.test/v1', apiKey: 'sk-secret', client: sse(body, onRequest: (r) => seen = r));
      final ev = await collect(p, req(tools: const [AiToolSpec(name: 'get_top', description: 'd', schema: {'type': 'object'})]));
      expect(ev.whereType<AiTextDelta>().map((e) => e.text).join(), 'Hello');
      final call = ev.whereType<AiToolCallEvent>().single.call;
      expect(call.id, 'c1');
      expect(call.name, 'get_top');
      expect(call.args, {'limit': 3});
      expect(ev.whereType<AiUsageEvent>().single.outputTokens, 4);
      expect((ev.last as AiDoneEvent).reason, 'tool_calls');
      expect(seen!.url.toString(), 'https://x.test/v1/chat/completions');
      expect(seen!.headers['Authorization'], 'Bearer sk-secret');
      expect(seen!.url.toString().contains('sk-secret'), isFalse);
    });

    test('broken tool arguments are reported, not thrown', () async {
      const body = 'data: {"choices":[{"delta":{"tool_calls":[{"index":0,"id":"c","function":{"name":"t","arguments":"{oops"}}]},"finish_reason":"tool_calls"}]}\n\ndata: [DONE]\n\n';
      final ev = await collect(OpenAiProvider(baseUrl: 'https://x.test', apiKey: 'k', client: sse(body)), req());
      expect(ev.whereType<AiToolCallEvent>().single.call.args.containsKey('_invalid_arguments'), isTrue);
    });

    test('missing tool call id is generated', () async {
      const body = 'data: {"choices":[{"delta":{"tool_calls":[{"index":0,"function":{"name":"t","arguments":"{}"}}]}}]}\n\ndata: [DONE]\n\n';
      final ev = await collect(OpenAiProvider(baseUrl: 'https://x.test', apiKey: 'k', client: sse(body)), req());
      expect(ev.whereType<AiToolCallEvent>().single.call.id, isNotEmpty);
    });

    test('HTTP error becomes AiException and never echoes the key', () async {
      final p = OpenAiProvider(
          baseUrl: 'https://x.test', apiKey: 'sk-secret', client: sse('{"error":{"message":"Incorrect API key"}}', status: 401));
      try {
        await collect(p, req());
        fail('should throw');
      } on AiException catch (e) {
        expect(e.kind, AiErrorKind.auth);
        expect(e.message.contains('sk-secret'), isFalse);
      }
    });

    test('error object inside the stream is raised', () async {
      const body = 'data: {"error":{"message":"overloaded"}}\n\n';
      expect(collect(OpenAiProvider(baseUrl: 'https://x.test', apiKey: 'k', client: sse(body)), req()),
          throwsA(isA<AiException>()));
    });

    test('encodes tool history for the API', () {
      final msgs = [
        AiMessage(id: '1', role: AiRole.user, text: 'q'),
        AiMessage(id: '2', role: AiRole.assistant, toolCalls: [AiToolCall(id: 'c1', name: 't', args: {'a': 1})]),
        AiMessage(id: '3', role: AiRole.tool, text: '{"ok":1}', toolCallId: 'c1', toolName: 't'),
      ];
      final out = OpenAiProvider.encodeMessages(req(messages: msgs));
      expect(out.first['role'], 'system');
      expect(out[2]['content'], isNull);
      expect(out[2]['tool_calls'][0]['function']['arguments'], '{"a":1}');
      expect(out[3]['tool_call_id'], 'c1');
    });

    test('listModels reads data[].id and sorts', () async {
      final client = MockClient((r) async => http.Response('{"data":[{"id":"b"},{"id":"a"}]}', 200));
      expect(await OpenAiProvider(baseUrl: 'https://x.test/v1', apiKey: 'k', client: client).listModels(), ['a', 'b']);
    });

    test('cancel stops the stream with a cancelled error', () async {
      final cancel = AiCancelToken();
      final client = MockClient.streaming((r, _) async {
        Stream<List<int>> slow() async* {
          yield utf8.encode('data: {"choices":[{"delta":{"content":"a"}}]}\n\n');
          await Future<void>.delayed(const Duration(milliseconds: 50));
          cancel.cancel();
          yield utf8.encode('data: {"choices":[{"delta":{"content":"b"}}]}\n\n');
        }

        return http.StreamedResponse(slow(), 200, request: r);
      });
      final p = OpenAiProvider(baseUrl: 'https://x.test', apiKey: 'k', client: client);
      await expectLater(p.stream(req(), cancel).toList(), throwsA(isA<AiException>().having((e) => e.kind, 'kind', AiErrorKind.cancelled)));
    });
  });

  group('Anthropic', () {
    test('streams text and a tool_use block', () async {
      const body = '''
event: message_start
data: {"type":"message_start","message":{"usage":{"input_tokens":12}}}

event: content_block_start
data: {"type":"content_block_start","index":0,"content_block":{"type":"text","text":""}}

event: content_block_delta
data: {"type":"content_block_delta","index":0,"delta":{"type":"text_delta","text":"Let me check"}}

event: content_block_start
data: {"type":"content_block_start","index":1,"content_block":{"type":"tool_use","id":"tu1","name":"get_top"}}

event: content_block_delta
data: {"type":"content_block_delta","index":1,"delta":{"type":"input_json_delta","partial_json":"{\\"n\\":"}}

event: content_block_delta
data: {"type":"content_block_delta","index":1,"delta":{"type":"input_json_delta","partial_json":"2}"}}

event: message_delta
data: {"type":"message_delta","delta":{"stop_reason":"tool_use"},"usage":{"output_tokens":9}}

event: message_stop
data: {"type":"message_stop"}

''';
      http.BaseRequest? seen;
      final p = AnthropicProvider(baseUrl: 'https://api.anthropic.com', apiKey: 'sk-ant', client: sse(body, onRequest: (r) => seen = r));
      final ev = await collect(p, req(tools: const [AiToolSpec(name: 'get_top', description: 'd', schema: {'type': 'object'})]));
      expect(ev.whereType<AiTextDelta>().single.text, 'Let me check');
      final call = ev.whereType<AiToolCallEvent>().single.call;
      expect(call.id, 'tu1');
      expect(call.args, {'n': 2});
      final u = ev.whereType<AiUsageEvent>().single;
      expect(u.inputTokens, 12);
      expect(u.outputTokens, 9);
      expect((ev.last as AiDoneEvent).reason, 'tool_calls');
      expect(seen!.headers['x-api-key'], 'sk-ant');
      expect(seen!.headers['anthropic-version'], isNotEmpty);
      final sent = jsonDecode((seen as http.Request).body);
      expect(sent['max_tokens'], greaterThan(0));
      expect(sent['tools'].last['cache_control'], isNotNull);
    });

    test('in-stream overloaded error is a retryable server error', () async {
      const body = 'event: error\ndata: {"type":"error","error":{"type":"overloaded_error","message":"Overloaded"}}\n\n';
      try {
        await collect(AnthropicProvider(baseUrl: 'https://a.test', apiKey: 'k', client: sse(body)), req());
        fail('should throw');
      } on AiException catch (e) {
        expect(e.kind, AiErrorKind.server);
        expect(e.retryable, isTrue);
      }
    });

    test('merges consecutive tool results into one user message and skips empty text', () {
      final msgs = [
        AiMessage(id: '1', role: AiRole.user, text: 'q'),
        AiMessage(id: '2', role: AiRole.assistant, toolCalls: [
          AiToolCall(id: 'a', name: 't', args: {}),
          AiToolCall(id: 'b', name: 't', args: {}),
        ]),
        AiMessage(id: '3', role: AiRole.tool, text: 'r1', toolCallId: 'a', toolName: 't'),
        AiMessage(id: '4', role: AiRole.tool, text: 'r2', toolCallId: 'b', toolName: 't', isError: true),
      ];
      final out = AnthropicProvider.encodeMessages(req(messages: msgs));
      expect(out.length, 3);
      expect(out[1]['content'].length, 2); // no empty text block
      expect(out[2]['role'], 'user');
      expect(out[2]['content'].length, 2);
      expect(out[2]['content'][1]['is_error'], true);
    });
  });

  group('Gemini', () {
    test('streams text and function calls, keeps the thought signature', () async {
      const body = '''
data: {"candidates":[{"content":{"parts":[{"text":"Checking"}]}}]}

data: {"candidates":[{"content":{"parts":[{"functionCall":{"name":"get_top","args":{"n":2}},"thoughtSignature":"sig"}]},"finishReason":"STOP"}],"usageMetadata":{"promptTokenCount":5,"candidatesTokenCount":3}}

''';
      http.BaseRequest? seen;
      final p = GeminiProvider(baseUrl: 'https://g.test', apiKey: 'g-key', client: sse(body, onRequest: (r) => seen = r));
      final ev = await collect(p, req());
      expect(ev.whereType<AiTextDelta>().single.text, 'Checking');
      final c = ev.whereType<AiToolCallEvent>().single.call;
      expect(c.args, {'n': 2});
      expect(c.meta!['thoughtSignature'], 'sig');
      expect((ev.last as AiDoneEvent).reason, 'tool_calls');
      expect(seen!.url.toString().contains('g-key'), isFalse);
      expect(seen!.headers['x-goog-api-key'], 'g-key');
      expect(seen!.url.path.endsWith('models/m:streamGenerateContent'), isTrue);

      final enc = GeminiProvider.encodeContents(req(messages: [
        AiMessage(id: '1', role: AiRole.user, text: 'q'),
        AiMessage(id: '2', role: AiRole.assistant, toolCalls: [c]),
        AiMessage(id: '3', role: AiRole.tool, text: '{"a":1}', toolCallId: c.id, toolName: 'get_top'),
      ]));
      expect(enc[1]['parts'][0]['thoughtSignature'], 'sig');
      expect(enc[2]['parts'][0]['functionResponse']['response'], {'a': 1});
    });

    test('blocked prompt is a filtered error', () async {
      const body = 'data: {"promptFeedback":{"blockReason":"SAFETY"}}\n\n';
      try {
        await collect(GeminiProvider(baseUrl: 'https://g.test', apiKey: 'k', client: sse(body)), req());
        fail('should throw');
      } on AiException catch (e) {
        expect(e.kind, AiErrorKind.filtered);
      }
    });

    test('schema sanitizer removes unsupported keywords', () {
      final s = geminiSchema({
        'type': 'object',
        'additionalProperties': false,
        'properties': {
          'a': {'type': ['string', 'null'], 'default': 'x', 'description': 'd'},
          'b': {'type': 'integer', 'minimum': 0, 'format': 'int32'},
          'c': {'type': 'array', 'items': {'type': 'string', 'additionalProperties': false}},
          'e': {'type': 'object', 'properties': <String, dynamic>{}},
        },
        'required': ['a', 'zzz'],
      });
      final props = s['properties'] as Map;
      expect(s.containsKey('additionalProperties'), isFalse);
      expect(props['a'], {'type': 'string', 'description': 'd', 'nullable': true});
      expect((props['b'] as Map).containsKey('format'), isFalse);
      expect(s['required'], ['a']);
      expect((props['e'] as Map).containsKey('properties'), isFalse);
    });
  });
}
