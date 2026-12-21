import 'dart:convert';
import 'dart:math' as math;

import 'ai_models.dart';

/// Rough token count without a provider tokenizer: ASCII text averages about
/// 4 characters per token; non-ASCII characters (CJK, emoji) count as one
/// token each. Good enough for budgeting, and deliberately conservative.
int aiEstimateTokens(String text) {
  if (text.isEmpty) return 0;
  var ascii = 0;
  var other = 0;
  for (final r in text.runes) {
    if (r < 0x80) {
      ascii++;
    } else {
      other++;
    }
  }
  return ((ascii + 3) ~/ 4) + other;
}

/// Cuts [text] to roughly [maxTokens] tokens, adding an ellipsis when cut.
String aiClipToTokens(String text, int maxTokens) {
  if (text.isEmpty || maxTokens <= 0) return '';
  if (aiEstimateTokens(text) <= maxTokens) return text;
  final limit = math.max(1, maxTokens - 1);
  final out = StringBuffer();
  var ascii = 0;
  var tokens = 0;
  for (final r in text.runes) {
    if (r < 0x80) {
      ascii++;
      if (ascii == 4) {
        ascii = 0;
        tokens++;
      }
    } else {
      tokens++;
    }
    if (tokens >= limit) return '${out.toString()}…';
    out.writeCharCode(r);
  }
  return '${out.toString()}…';
}

/// Rough token cost of one message, including role framing and tool calls.
int aiEstimateMessageTokens(AiMessage m) {
  var total = 4 + aiEstimateTokens(m.text);
  for (final c in m.toolCalls) {
    total += 4 + aiEstimateTokens(c.name) + aiEstimateTokens(jsonEncode(c.args));
  }
  return total;
}

int aiEstimateMessagesTokens(Iterable<AiMessage> messages) {
  var total = 0;
  for (final m in messages) {
    total += aiEstimateMessageTokens(m);
  }
  return total;
}

int aiEstimateToolSpecsTokens(List<AiToolSpec> tools) {
  var total = 0;
  for (final t in tools) {
    total += 8 + aiEstimateTokens(t.name) + aiEstimateTokens(t.description) +
        aiEstimateTokens(jsonEncode(t.schema));
  }
  return total;
}

/// The context window we budget against. [override] (from settings) wins.
/// Known model families get their documented size; local servers default
/// conservatively because their loaded context can be much smaller than the
/// model's maximum.
int aiResolveContextWindow(
  String model, {
  int override = 0,
  bool isLocal = false,
}) {
  if (override > 0) return override;
  if (isLocal) return 8192;

  var m = model.toLowerCase().trim();
  final slash = m.lastIndexOf('/');
  if (slash >= 0) m = m.substring(slash + 1);

  if (m.contains('claude')) return m.contains('1m') ? 1000000 : 200000;
  if (m.contains('gemini')) return 1000000;
  if (m.contains('gpt-4.1') || m.contains('gpt-4.5')) return 1047576;
  if (m.contains('gpt-4o') || m.contains('gpt-4-turbo') || m.contains('chatgpt-4o')) {
    return 128000;
  }
  if (m.contains('gpt-4-32k')) return 32768;
  if (m.startsWith('o1') || m.startsWith('o3') || m.startsWith('o4') || m.contains('gpt-5')) {
    return 200000;
  }
  if (m.contains('gpt-4')) return 8192;
  if (m.contains('gpt-3.5')) return 16385;
  if (m.contains('deepseek')) return 65536;
  if (m.contains('grok')) return 131072;
  if (m.contains('command-r')) return 128000;
  if (m.contains('llama')) {
    if (m.contains('3.1') || m.contains('3.2') || m.contains('3.3') || m.contains('4')) {
      return 131072;
    }
    return 8192;
  }
  if (m.contains('qwen')) return 32768;
  if (m.contains('mistral') || m.contains('mixtral') || m.contains('codestral')) {
    return 32768;
  }
  if (m.contains('gemma')) return 8192;
  if (m.contains('phi')) return 16384;
  return 32768;
}

/// Tokens kept free for the model's reply.
int aiOutputReserveTokens(int contextWindow) {
  final quarter = (contextWindow * 0.25).round();
  return math.max(1024, math.min(8192, quarter));
}

/// Tokens available for system prompt, tools and conversation history.
int aiPromptBudgetTokens(int contextWindow) {
  final left = contextWindow - aiOutputReserveTokens(contextWindow);
  return math.max(1024, left);
}
