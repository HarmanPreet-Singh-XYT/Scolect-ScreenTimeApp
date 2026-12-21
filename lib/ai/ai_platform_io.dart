import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

import '../../utils/app_profile.dart';
import 'ai_platform_types.dart';

AiKeyStore createKeyStore() => _SecureKeyStore();
AiBlobStore createBlobStore() => _FileBlobStore();

class _SecureKeyStore implements AiKeyStore {
  // The app is not sandboxed, so the login keychain works without the
  // keychain-access-groups entitlement (which needs a provisioning profile).
  static const _storage = FlutterSecureStorage(
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );
  static String _k(String id) =>
      'scolect_ai_key${isDevProfile ? '_dev' : ''}_$id';

  @override
  Future<bool> get available async {
    try {
      await _storage.containsKey(key: _k('_probe'));
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String?> read(String id) async {
    try {
      return await _storage.read(key: _k(id));
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(String id, String key) => _storage.write(key: _k(id), value: key);

  @override
  Future<void> delete(String id) async {
    try {
      await _storage.delete(key: _k(id));
    } catch (_) {}
  }
}

class _FileBlobStore implements AiBlobStore {
  Directory? _dir;

  Future<Directory> _root() async {
    final cached = _dir;
    if (cached != null) return cached;
    final base = await getApplicationSupportDirectory();
    final d = Directory(
        '${base.path}${Platform.pathSeparator}ai_chats$devFileSuffix');
    if (!await d.exists()) await d.create(recursive: true);
    return _dir = d;
  }

  // Names are ours (hex ids), but never let one escape the folder.
  static String _safe(String name) => name.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');

  Future<File> _file(String name) async =>
      File('${(await _root()).path}${Platform.pathSeparator}${_safe(name)}.json');

  @override
  Future<String?> read(String name) async {
    try {
      final f = await _file(name);
      if (!await f.exists()) return null;
      return await f.readAsString();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(String name, String content) async {
    final f = await _file(name);
    final tmp = File('${f.path}.tmp');
    await tmp.writeAsString(content, flush: true);
    await tmp.rename(f.path); // atomic replace: a crash never leaves half a chat
  }

  @override
  Future<void> delete(String name) async {
    try {
      final f = await _file(name);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }

  @override
  Future<List<String>> list() async {
    try {
      final d = await _root();
      return [
        await for (final e in d.list())
          if (e is File && e.path.endsWith('.json'))
            e.uri.pathSegments.last.replaceAll(RegExp(r'\.json$'), ''),
      ];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> clear() async {
    try {
      final d = await _root();
      await for (final e in d.list()) {
        if (e is File) await e.delete();
      }
    } catch (_) {}
  }
}
