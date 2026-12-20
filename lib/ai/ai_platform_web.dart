import 'package:shared_preferences/shared_preferences.dart';

import 'ai_platform_types.dart';

/// Browser extension: keys and chats live in the extension's own storage,
/// which other sites cannot read.
AiKeyStore createKeyStore() => _PrefsKeyStore();
AiBlobStore createBlobStore() => _PrefsBlobStore();

class _PrefsKeyStore implements AiKeyStore {
  static String _k(String id) => 'scolect_ai_key_$id';

  @override
  Future<bool> get available async => true;

  @override
  Future<String?> read(String id) async =>
      (await SharedPreferences.getInstance()).getString(_k(id));

  @override
  Future<void> write(String id, String key) async {
    await (await SharedPreferences.getInstance()).setString(_k(id), key);
  }

  @override
  Future<void> delete(String id) async {
    await (await SharedPreferences.getInstance()).remove(_k(id));
  }
}

class _PrefsBlobStore implements AiBlobStore {
  static const _p = 'scolect_ai_chat_';

  @override
  Future<String?> read(String name) async =>
      (await SharedPreferences.getInstance()).getString('$_p$name');

  @override
  Future<void> write(String name, String content) async {
    await (await SharedPreferences.getInstance()).setString('$_p$name', content);
  }

  @override
  Future<void> delete(String name) async {
    await (await SharedPreferences.getInstance()).remove('$_p$name');
  }

  @override
  Future<List<String>> list() async {
    final p = await SharedPreferences.getInstance();
    return [for (final k in p.getKeys()) if (k.startsWith(_p)) k.substring(_p.length)];
  }

  @override
  Future<void> clear() async {
    final p = await SharedPreferences.getInstance();
    for (final k in p.getKeys().where((k) => k.startsWith(_p)).toList()) {
      await p.remove(k);
    }
  }
}
