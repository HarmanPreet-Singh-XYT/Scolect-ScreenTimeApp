import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_context.dart';
import 'package:screentime/ai/ai_models.dart';
import 'package:screentime/ai/providers/ai_http.dart';

void main() {
  test('token estimate grows with text and counts non-ASCII conservatively', () {
    expect(aiEstimateTokens(''), 0);
    expect(aiEstimateTokens('hello world'), greaterThan(0));
    final ascii = aiEstimateTokens('a' * 400);
    final cjk = aiEstimateTokens('你' * 400);
    expect(ascii, 100);
    expect(cjk, 400);
  });

  test('message tokens include tool calls', () {
    final plain = AiMessage(id: '1', role: AiRole.assistant, text: 'hi');
    final call = AiMessage(
      id: '2',
      role: AiRole.assistant,
      toolCalls: [AiToolCall(id: 'c', name: 'get_usage', args: {'days': 7})],
    );
    expect(aiEstimateMessageTokens(call), greaterThan(aiEstimateMessageTokens(plain)));
  });

  test('resolves known model windows and respects overrides and local servers', () {
    expect(aiResolveContextWindow('claude-sonnet-4-5'), 200000);
    expect(aiResolveContextWindow('openai/gpt-4o'), 128000);
    expect(aiResolveContextWindow('gemini-2.5-pro'), 1000000);
    expect(aiResolveContextWindow('llama3.1:8b', isLocal: true), 8192);
    expect(aiResolveContextWindow('some-unknown-model'), 32768);
    expect(aiResolveContextWindow('gpt-4o', override: 16000), 16000);
  });

  test('prompt budget always leaves room for the reply', () {
    for (final window in [8000, 32768, 200000]) {
      final budget = aiPromptBudgetTokens(window);
      expect(budget, lessThan(window));
      expect(budget, greaterThan(0));
    }
  });

  test('clipping respects tokens for both ASCII and non-ASCII text', () {
    final ascii = aiClipToTokens('a' * 4000, 100);
    expect(aiEstimateTokens(ascii), lessThanOrEqualTo(101));
    expect(ascii, endsWith('…'));
    final cjk = aiClipToTokens('你' * 4000, 100);
    expect(aiEstimateTokens(cjk), lessThanOrEqualTo(101));
    expect(cjk, endsWith('…'));
    expect(aiClipToTokens('short', 100), 'short');
  });

  test('provider context-limit messages are recognized', () {
    final bodies = [
      {'error': {'message': 'prompt is too long: 210000 tokens > 200000 maximum'}},
      {'error': {'message': 'This model maximum context length is 8192 tokens'}},
      {'error': {'message': 'The input token count (9000) exceeds the maximum number of tokens allowed (8000).'}},
      {'error': {'message': 'input length and max_tokens exceed context limit'}},
    ];
    for (final b in bodies) {
      expect(httpFailure(400, jsonEncode(b), const {}).kind, AiErrorKind.contextLength);
    }
    expect(httpFailure(413, '', const {}).kind, AiErrorKind.contextLength);
  });
}
