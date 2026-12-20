import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mcp_guard.dart';
import 'mcp_protocol.dart';

/// An AI assistant allowed to call the MCP server.
class McpClientRecord {
  final String id;
  final String name;
  final String tokenHash;
  final DateTime createdAt;
  final DateTime? lastUsedAt;
  final int requestCount;

  /// Per-client history cap in days (0 = all); null follows the global cap.
  final int? rangeDays;

  const McpClientRecord({
    required this.id,
    required this.name,
    required this.tokenHash,
    required this.createdAt,
    this.lastUsedAt,
    this.requestCount = 0,
    this.rangeDays,
  });

  McpClientRecord copyWith({
    String? name,
    DateTime? lastUsedAt,
    int? requestCount,
    int? rangeDays,
    bool clearRangeDays = false,
  }) =>
      McpClientRecord(
        id: id,
        name: name ?? this.name,
        tokenHash: tokenHash,
        createdAt: createdAt,
        lastUsedAt: lastUsedAt ?? this.lastUsedAt,
        requestCount: requestCount ?? this.requestCount,
        rangeDays: clearRangeDays ? null : (rangeDays ?? this.rangeDays),
      );

  McpCaller toCaller() => McpCaller(id: id, name: name, rangeDays: rangeDays);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'hash': tokenHash,
        'createdAt': createdAt.millisecondsSinceEpoch,
        if (lastUsedAt != null) 'lastUsedAt': lastUsedAt!.millisecondsSinceEpoch,
        'requestCount': requestCount,
        if (rangeDays != null) 'rangeDays': rangeDays,
      };

  static McpClientRecord? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final name = raw['name'];
    final hash = raw['hash'];
    if (id is! String || name is! String || hash is! String) return null;
    final last = raw['lastUsedAt'];
    return McpClientRecord(
      id: id,
      name: name,
      tokenHash: hash,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
          (raw['createdAt'] as num?)?.toInt() ?? 0),
      lastUsedAt:
          last is num ? DateTime.fromMillisecondsSinceEpoch(last.toInt()) : null,
      requestCount: (raw['requestCount'] as num?)?.toInt() ?? 0,
      rangeDays: (raw['rangeDays'] as num?)?.toInt(),
    );
  }
}

/// Result of creating a client or issuing it a new token.
class NewMcpClient {
  final McpClientRecord record;
  final String token;
  const NewMcpClient(this.record, this.token);
}

/// Stores assistant clients and checks their bearer tokens.
///
/// Tokens are 256 random bits. The server checks only a SHA-256 hash
/// (constant-time comparison); the token itself is also kept separately so the
/// user can copy it again from Settings.
class McpClients extends ChangeNotifier {
  McpClients({Random? random}) : _random = random ?? Random.secure();

  static final McpClients instance = McpClients();

  static const String _prefsKey = 'mcp_clients_v1';

  /// Tokens kept so the user can copy one again later. The server itself only
  /// ever compares hashes; this copy lives in the app's own settings, next to
  /// the usage data it protects.
  static const String _tokensKey = 'mcp_client_tokens_v1';
  final Map<String, String> _tokens = {};

  /// The token to hand to the assistant, or null for assistants created before
  /// tokens were kept (they need a new token).
  String? tokenFor(String id) => _tokens[id];
  static const String tokenPrefix = 'scmcp_';
  static const int maxClients = 10;

  final Random _random;
  final List<McpClientRecord> _clients = [];

  List<McpClientRecord> get clients => List.unmodifiable(_clients);

  bool _loaded = false;

  /// Reads stored assistants once. Loading again would drop one that was
  /// created while the read was still in flight.
  Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawTokens = prefs.getString(_tokensKey);
      _tokens.clear();
      if (rawTokens != null) {
        final m = jsonDecode(rawTokens);
        if (m is Map) {
          m.forEach((k, v) {
            if (k is String && v is String) _tokens[k] = v;
          });
        }
      }
      final raw = prefs.getString(_prefsKey);
      _clients.clear();
      if (raw == null) return;
      final list = jsonDecode(raw);
      if (list is List) {
        for (final item in list) {
          final c = McpClientRecord.fromJson(item);
          if (c != null) _clients.add(c);
        }
      }
    } catch (e) {
      debugPrint('⚠️ McpClients load failed: $e');
    }
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          _prefsKey, jsonEncode(_clients.map((c) => c.toJson()).toList()));
      _tokens.removeWhere((id, _) => !_clients.any((c) => c.id == id));
      await prefs.setString(_tokensKey, jsonEncode(_tokens));
    } catch (e) {
      debugPrint('⚠️ McpClients save failed: $e');
    }
  }

  static String hashToken(String token) =>
      sha256.convert(utf8.encode(token)).toString();

  String _randomString(int bytes) {
    final data = List<int>.generate(bytes, (_) => _random.nextInt(256));
    return base64Url.encode(data).replaceAll('=', '');
  }

  /// Creates a client and returns its token. Returns null at [maxClients].
  Future<NewMcpClient?> create(String name, {int? rangeDays}) async {
    if (_clients.length >= maxClients) return null;
    final cleanName = sanitizeUntrustedText(name, maxLength: 40).isEmpty
        ? 'Assistant'
        : sanitizeUntrustedText(name, maxLength: 40);
    final token = '$tokenPrefix${_randomString(32)}';
    final record = McpClientRecord(
      id: _randomString(9),
      name: cleanName,
      tokenHash: hashToken(token),
      createdAt: DateTime.now(),
      rangeDays: rangeDays,
    );
    _clients.add(record);
    _tokens[record.id] = token;
    await _save();
    notifyListeners();
    return NewMcpClient(record, token);
  }

  Future<void> revoke(String id) async {
    _clients.removeWhere((c) => c.id == id);
    await _save();
    notifyListeners();
  }

  /// Replaces a client's token, keeping its name and settings. Old token stops
  /// working immediately.
  Future<NewMcpClient?> regenerate(String id) async {
    final i = _clients.indexWhere((c) => c.id == id);
    if (i < 0) return null;
    final token = '$tokenPrefix${_randomString(32)}';
    final old = _clients[i];
    final record = McpClientRecord(
      id: old.id,
      name: old.name,
      tokenHash: hashToken(token),
      createdAt: old.createdAt,
      rangeDays: old.rangeDays,
    );
    _clients[i] = record;
    _tokens[record.id] = token;
    await _save();
    notifyListeners();
    return NewMcpClient(record, token);
  }

  Future<void> setRangeDays(String id, int? days) async {
    final i = _clients.indexWhere((c) => c.id == id);
    if (i < 0) return;
    _clients[i] = days == null
        ? _clients[i].copyWith(clearRangeDays: true)
        : _clients[i].copyWith(rangeDays: days);
    await _save();
    notifyListeners();
  }

  /// Returns the client owning [token], or null. Every stored hash is compared
  /// (no early exit) so timing does not reveal which client matched.
  McpClientRecord? authenticate(String? token) {
    if (token == null || token.isEmpty || token.length > 200) return null;
    final hash = hashToken(token);
    McpClientRecord? match;
    for (final c in _clients) {
      if (_constantTimeEquals(c.tokenHash, hash)) match = c;
    }
    return match;
  }

  /// Updates usage counters. Saved lazily: counters are informational, so a
  /// crash that loses a few increments is acceptable.
  DateTime? _lastSave;
  void touch(String id) {
    final i = _clients.indexWhere((c) => c.id == id);
    if (i < 0) return;
    final c = _clients[i];
    _clients[i] =
        c.copyWith(lastUsedAt: DateTime.now(), requestCount: c.requestCount + 1);
    final now = DateTime.now();
    if (_lastSave == null || now.difference(_lastSave!).inSeconds > 30) {
      _lastSave = now;
      _save();
    }
    notifyListeners();
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
