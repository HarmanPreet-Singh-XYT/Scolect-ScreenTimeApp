import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mcp_protocol.dart';

/// Record of recent MCP tool calls, shown in Settings. Holds client name, tool
/// and a short argument summary — never tokens or result data. The last
/// [capacity] entries are kept across restarts.
class McpAuditLog extends ChangeNotifier {
  McpAuditLog({this.capacity = 200, this.persist = true});

  static final McpAuditLog instance = McpAuditLog();

  static const String _prefsKey = 'mcp_audit_v1';

  final int capacity;
  final bool persist;
  final List<McpAuditEvent> _events = [];
  Timer? _saveTimer;
  bool _loaded = false;

  /// Newest first.
  List<McpAuditEvent> get events => List.unmodifiable(_events.reversed);

  Future<void> load() async {
    if (_loaded || !persist) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw == null) return;
      final list = jsonDecode(raw);
      if (list is! List) return;
      final restored = <McpAuditEvent>[
        for (final item in list)
          if (_fromJson(item) case final e?) e,
      ];
      // Anything logged before the load finished stays newest.
      _events.insertAll(0, restored);
      if (_events.length > capacity) {
        _events.removeRange(0, _events.length - capacity);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('⚠️ McpAuditLog load failed: $e');
    }
  }

  void add(McpAuditEvent e) {
    _events.add(e);
    if (_events.length > capacity) {
      _events.removeRange(0, _events.length - capacity);
    }
    _scheduleSave();
    notifyListeners();
  }

  void clear() {
    _events.clear();
    _scheduleSave();
    notifyListeners();
  }

  void _scheduleSave() {
    if (!persist) return;
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(seconds: 2), _save);
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          _prefsKey, jsonEncode(_events.map(_toJson).toList()));
    } catch (e) {
      debugPrint('⚠️ McpAuditLog save failed: $e');
    }
  }

  static Map<String, dynamic> _toJson(McpAuditEvent e) => {
        't': e.time.millisecondsSinceEpoch,
        'c': e.clientName,
        'tool': e.tool,
        'a': e.argsSummary,
        'ok': e.ok,
        if (e.error != null) 'err': e.error,
        'b': e.bytes,
        'ms': e.millis,
      };

  static McpAuditEvent? _fromJson(Object? raw) {
    if (raw is! Map) return null;
    final t = raw['t'];
    final tool = raw['tool'];
    final client = raw['c'];
    if (t is! num || tool is! String || client is! String) return null;
    return McpAuditEvent(
      time: DateTime.fromMillisecondsSinceEpoch(t.toInt()),
      clientName: client,
      tool: tool,
      argsSummary: raw['a'] as String? ?? '',
      ok: raw['ok'] == true,
      error: raw['err'] as String?,
      bytes: (raw['b'] as num?)?.toInt() ?? 0,
      millis: (raw['ms'] as num?)?.toInt() ?? 0,
    );
  }
}
