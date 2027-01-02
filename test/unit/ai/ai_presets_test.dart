import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_config.dart';

void main() {
  test('preset ids are unique and the fallback stays last', () {
    final ids = [for (final p in kAiPresets) p.id];
    expect(ids.toSet().length, ids.length);
    expect(ids.last, 'custom');
  });

  test('AI API uses its own address and needs a key', () {
    final p = kAiPresets.firstWhere((p) => p.id == 'aiapi-network');
    expect(p.kind, AiKind.openai);
    expect(p.baseUrl, 'https://api.aiapi.network/v1');
    expect(p.needsKey, isTrue);
  });
}
