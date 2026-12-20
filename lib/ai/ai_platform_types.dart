/// Where API keys and chat files live. The desktop app uses the system
/// keychain and files; the browser extension uses its own storage.
abstract class AiKeyStore {
  /// Whether secrets can be stored safely on this machine.
  Future<bool> get available;
  Future<String?> read(String id);

  /// Throws when the key cannot be stored (never falls back to plain text).
  Future<void> write(String id, String key);
  Future<void> delete(String id);
}

/// Named text blobs (one per chat).
abstract class AiBlobStore {
  Future<String?> read(String name);
  Future<void> write(String name, String content);
  Future<void> delete(String name);
  Future<List<String>> list();
  Future<void> clear();
}
