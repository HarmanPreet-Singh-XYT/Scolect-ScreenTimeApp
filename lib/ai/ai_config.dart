import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ai_models.dart';
import 'ai_platform.dart';
import 'providers/anthropic_provider.dart';
import 'providers/gemini_provider.dart';
import 'providers/openai_provider.dart';

/// How a provider speaks.
enum AiKind { openai, anthropic, google }

/// A ready-made provider entry the user can pick instead of typing a URL.
class AiPreset {
  const AiPreset({
    required this.id,
    required this.name,
    required this.kind,
    required this.baseUrl,
    this.keyUrl,
    this.needsKey = true,
    this.suggested = const [],
  });

  final String id;
  final String name;
  final AiKind kind;
  final String baseUrl;

  /// Where the user gets a key.
  final String? keyUrl;
  final bool needsKey;
  final List<String> suggested;
}

const List<AiPreset> kAiPresets = [
  AiPreset(
    id: 'openai',
    name: 'OpenAI',
    kind: AiKind.openai,
    baseUrl: 'https://api.openai.com/v1',
    keyUrl: 'https://platform.openai.com/api-keys',
  ),
  AiPreset(
    id: 'anthropic',
    name: 'Anthropic',
    kind: AiKind.anthropic,
    baseUrl: 'https://api.anthropic.com',
    keyUrl: 'https://console.anthropic.com/settings/keys',
  ),
  AiPreset(
    id: 'google',
    name: 'Google Gemini',
    kind: AiKind.google,
    baseUrl: 'https://generativelanguage.googleapis.com',
    keyUrl: 'https://aistudio.google.com/apikey',
  ),
  AiPreset(
    id: 'openrouter',
    name: 'OpenRouter',
    kind: AiKind.openai,
    baseUrl: 'https://openrouter.ai/api/v1',
    keyUrl: 'https://openrouter.ai/keys',
  ),
  AiPreset(
    id: 'groq',
    name: 'Groq',
    kind: AiKind.openai,
    baseUrl: 'https://api.groq.com/openai/v1',
    keyUrl: 'https://console.groq.com/keys',
  ),
  AiPreset(
    id: 'aiapi-network',
    name: 'AI API (aiapi.network)',
    kind: AiKind.openai,
    baseUrl: 'https://api.aiapi.network/v1',
    keyUrl: 'https://aiapi.network/keys',
  ),
  AiPreset(
    id: 'ollama',
    name: 'Ollama (on this computer)',
    kind: AiKind.openai,
    baseUrl: 'http://localhost:11434/v1',
    needsKey: false,
  ),
  AiPreset(
    id: 'lmstudio',
    name: 'LM Studio (on this computer)',
    kind: AiKind.openai,
    baseUrl: 'http://localhost:1234/v1',
    needsKey: false,
  ),
  AiPreset(
    id: 'custom',
    name: 'Other (OpenAI-compatible)',
    kind: AiKind.openai,
    baseUrl: '',
  ),
];

/// One configured provider. The key is stored separately.
class AiProviderConfig {
  AiProviderConfig({
    required this.id,
    required this.name,
    required this.kind,
    required this.baseUrl,
    this.models = const [],
    this.defaultModel = '',
    this.preset = 'custom',
    this.needsKey = true,
  });

  final String id;
  String name;
  AiKind kind;
  String baseUrl;

  /// Model ids the user chose to show in the picker.
  List<String> models;
  String defaultModel;
  String preset;
  bool needsKey;

  /// Runs on this computer, so no data leaves it.
  bool get isLocal {
    final host = Uri.tryParse(baseUrl)?.host.toLowerCase() ?? '';
    return host == 'localhost' || host == '127.0.0.1' || host == '::1' || host == '[::1]';
  }

  bool get usesPlainHttp => Uri.tryParse(baseUrl)?.scheme == 'http';

  Json toJson() => {
        'id': id,
        'name': name,
        'kind': kind.name,
        'url': baseUrl,
        'models': models,
        'model': defaultModel,
        'preset': preset,
        'needsKey': needsKey,
      };

  static AiProviderConfig? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final url = raw['url'];
    if (id is! String || id.isEmpty || url is! String) return null;
    final kind = AiKind.values.where((k) => k.name == raw['kind']);
    return AiProviderConfig(
      id: id,
      name: raw['name'] as String? ?? id,
      kind: kind.isEmpty ? AiKind.openai : kind.first,
      baseUrl: url,
      models: [if (raw['models'] is List) ...(raw['models'] as List).whereType<String>()],
      defaultModel: raw['model'] as String? ?? '',
      preset: raw['preset'] as String? ?? 'custom',
      needsKey: raw['needsKey'] != false,
    );
  }
}

/// Validates a base URL the user typed. Returns an error code or null.
String? validateBaseUrl(String raw) {
  final s = raw.trim();
  if (s.isEmpty) return 'empty';
  final u = Uri.tryParse(s);
  if (u == null || !u.hasScheme || u.host.isEmpty) return 'invalid';
  if (u.scheme != 'https' && u.scheme != 'http') return 'scheme';
  if (u.userInfo.isNotEmpty) return 'credentials';
  return null;
}

/// All configured providers, their keys and which one is active.
class AiProviders extends ChangeNotifier {
  AiProviders({AiKeyStore? keys}) : _keys = keys ?? createKeyStore();
  static final AiProviders instance = AiProviders();

  static const _prefsKey = 'scolect_ai_providers_v1';

  final AiKeyStore _keys;
  final List<AiProviderConfig> _providers = [];
  bool _loaded = false;
  Future<void>? _loading;

  List<AiProviderConfig> get providers => List.unmodifiable(_providers);
  bool get loaded => _loaded;
  bool get hasProvider => _providers.isNotEmpty;

  AiProviderConfig? byId(String id) {
    for (final p in _providers) {
      if (p.id == id) return p;
    }
    return null;
  }

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    if (_loaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null) {
        final list = jsonDecode(raw);
        if (list is List) {
          for (final j in list) {
            final c = AiProviderConfig.fromJson(j);
            if (c != null && byId(c.id) == null) _providers.add(c);
          }
        }
      }
    } catch (e) {
      debugPrint('⚠️ AI providers could not be read: $e');
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode([for (final p in _providers) p.toJson()]));
    notifyListeners();
  }

  static String newId() {
    final r = Random.secure();
    return List.generate(8, (_) => r.nextInt(16).toRadixString(16)).join();
  }

  /// Adds or replaces a provider. Changing the address of an existing one
  /// forgets its key, so a key is never sent to a host the user did not enter
  /// it for.
  Future<void> save(AiProviderConfig config, {String? key}) async {
    final i = _providers.indexWhere((p) => p.id == config.id);
    final previous = List<AiProviderConfig>.of(_providers);
    try {
      // Store or clear the key before mutating the list, so a failed secure
      // write never leaves a half-added provider behind.
      if (key != null) {
        if (key.isEmpty) {
          await _keys.delete(config.id);
        } else {
          await _keys.write(config.id, key); // throws if it cannot be stored safely
        }
      } else if (i >= 0 && _origin(_providers[i].baseUrl) != _origin(config.baseUrl)) {
        await _keys.delete(config.id);
      }
      if (i >= 0) {
        _providers[i] = config;
      } else {
        _providers.add(config);
      }
      await _save();
    } catch (_) {
      _providers
        ..clear()
        ..addAll(previous);
      rethrow;
    }
  }

  static String _origin(String url) {
    final u = Uri.tryParse(url.trim());
    return u == null ? url : '${u.scheme}://${u.host}:${u.hasPort ? u.port : ''}';
  }

  Future<void> remove(String id) async {
    _providers.removeWhere((p) => p.id == id);
    await _keys.delete(id);
    await _save();
  }

  /// The saved key (empty when none). Only used to build requests.
  Future<String> keyFor(String id) async => (await _keys.read(id)) ?? '';

  Future<bool> hasKey(String id) async => ((await _keys.read(id)) ?? '').isNotEmpty;
  Future<bool> get secureStorageAvailable => _keys.available;

  /// Removes every provider and key (Reset).
  Future<void> clearAll() async {
    for (final p in List.of(_providers)) {
      await _keys.delete(p.id);
    }
    _providers.clear();
    await _save();
  }

  Future<AiProvider> create(AiProviderConfig c) async {
    final key = (await _keys.read(c.id)) ?? '';
    if (c.needsKey && key.isEmpty) {
      throw AiException(AiErrorKind.auth, 'No API key is saved for ${c.name}.');
    }
    return buildProvider(c, key);
  }

  /// Builds a provider with an explicit key (used by "Test" before saving).
  static AiProvider buildProvider(AiProviderConfig c, String key) {
    switch (c.kind) {
      case AiKind.openai:
        return OpenAiProvider(baseUrl: c.baseUrl, apiKey: key);
      case AiKind.anthropic:
        return AnthropicProvider(baseUrl: c.baseUrl, apiKey: key);
      case AiKind.google:
        return GeminiProvider(baseUrl: c.baseUrl, apiKey: key);
    }
  }
}
