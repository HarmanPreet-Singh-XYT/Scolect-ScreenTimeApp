import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_config.dart';
import 'package:screentime/ai/ai_platform.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemKeys implements AiKeyStore {
  final Map<String, String> m = {};
  bool failWrites = false;
  @override
  Future<bool> get available async => true;
  @override
  Future<String?> read(String id) async => m[id];
  @override
  Future<void> write(String id, String key) async {
    if (failWrites) throw StateError('keychain denied');
    m[id] = key;
  }

  @override
  Future<void> delete(String id) async => m.remove(id);
}

AiProviderConfig _config(String id) => AiProviderConfig(
      id: id,
      name: 'P $id',
      kind: AiKind.openai,
      baseUrl: 'https://api.example.com/v1',
      models: ['m1'],
      defaultModel: 'm1',
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a failed key write does not leave a half-saved provider', () async {
    final keys = _MemKeys()..failWrites = true;
    final providers = AiProviders(keys: keys);
    await expectLater(providers.save(_config('p1'), key: 'secret'), throwsStateError);
    expect(providers.providers, isEmpty);
  });

  test('concurrent loads do not duplicate providers', () async {
    SharedPreferences.setMockInitialValues({
      'scolect_ai_providers_v1': jsonEncode([_config('p1').toJson()]),
    });
    final providers = AiProviders(keys: _MemKeys());
    await Future.wait([providers.load(), providers.load()]);
    expect(providers.providers.length, 1);
  });
}
