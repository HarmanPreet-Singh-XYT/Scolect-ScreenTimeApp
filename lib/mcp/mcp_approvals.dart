import 'dart:async';

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mcp_change.dart';

/// How the user answered an approval request.
enum McpDecision { deny, once, session }

class McpApprovalRequest {
  McpApprovalRequest({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.tool,
    required this.summary,
    required this.createdAt,
    this.change,
  });

  /// Structured form of [summary] for showing in the user's language.
  final McpChange? change;

  final int id;
  final String clientId;
  final String clientName;
  final String tool;

  /// Plain-language description of the exact change, including the current
  /// value, e.g. `Set the daily limit for "Slack" to 1h (now: no limit)`.
  final String summary;
  final DateTime createdAt;
  final Completer<McpDecision> _completer = Completer<McpDecision>();
}

/// Queue of changes an assistant wants to make, waiting for the user.
///
/// Approval happens inside Scolect rather than through MCP elicitation because
/// client support for elicitation is uneven; this works with every client.
/// Fails closed: no answer within [timeout] means denied.
class McpApprovals extends ChangeNotifier {
  McpApprovals({
    this.timeout = const Duration(seconds: 45),
    this.sessionGrant = const Duration(minutes: 30),
    this.maxPending = 3,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  static final McpApprovals instance = McpApprovals();

  final Duration timeout;
  final Duration sessionGrant;
  final int maxPending;
  final DateTime Function() _now;

  final List<McpApprovalRequest> _pending = [];
  final Map<String, DateTime> _grants = {};
  int _nextId = 1;

  /// Called when a request is queued, so the app can bring its window forward.
  void Function()? onRequest;

  List<McpApprovalRequest> get pending => List.unmodifiable(_pending);

  String _grantKey(String clientId, String tool) => '$clientId|$tool';

  bool _hasGrant(String clientId, String tool) {
    final key = _grantKey(clientId, tool);
    final until = _grants[key];
    if (until == null) return false;
    if (_now().isBefore(until)) return true;
    _grants.remove(key);
    return false;
  }

  /// Returns whether the change may go ahead. Throws [StateError] when too many
  /// approvals are already waiting.
  Future<bool> request({
    required String clientId,
    required String clientName,
    required String tool,
    required String summary,
    McpChange? change,
  }) async {
    if (_hasGrant(clientId, tool)) return true;
    if (_pending.length >= maxPending) {
      throw StateError('too many pending approvals');
    }
    final req = McpApprovalRequest(
      id: _nextId++,
      clientId: clientId,
      clientName: clientName,
      tool: tool,
      summary: summary,
      change: change,
      createdAt: _now(),
    );
    _pending.add(req);
    notifyListeners();
    try {
      onRequest?.call();
    } catch (e) {
      // Failing to raise the window must not leave a request stuck in the queue.
      debugPrint('⚠️ MCP approval window failed to show: $e');
    }

    McpDecision decision;
    try {
      decision = await req._completer.future.timeout(timeout);
    } on TimeoutException {
      decision = McpDecision.deny;
    }
    _pending.remove(req); // already gone if the user answered
    if (decision == McpDecision.session) {
      _grants[_grantKey(clientId, tool)] = _now().add(sessionGrant);
    }
    notifyListeners();
    return decision != McpDecision.deny;
  }

  void decide(int id, McpDecision decision) {
    for (final r in List.of(_pending)) {
      if (r.id == id && !r._completer.isCompleted) {
        // Remove first so a dialog loop never sees an answered request again.
        _pending.remove(r);
        r._completer.complete(decision);
        notifyListeners();
        return;
      }
    }
  }

  /// Denies everything waiting and forgets session grants (server stopped or
  /// an assistant was revoked).
  void reset() {
    for (final r in List.of(_pending)) {
      if (!r._completer.isCompleted) r._completer.complete(McpDecision.deny);
    }
    _grants.clear();
  }

  void revokeClient(String clientId) {
    _grants.removeWhere((k, _) => k.startsWith('$clientId|'));
    for (final r in List.of(_pending)) {
      if (r.clientId == clientId && !r._completer.isCompleted) {
        r._completer.complete(McpDecision.deny);
      }
    }
  }
}

/// One change an assistant made, kept so the user can undo it.
class McpChangeEntry {
  McpChangeEntry({
    required this.time,
    required this.clientName,
    required this.tool,
    required this.summary,
    this.change,
    this.undo,
    this.undoSpec,
    this.undone = false,
    this.noteCode,
  });

  final DateTime time;
  final String clientName;
  final String tool;
  final String summary;
  final McpChange? change;

  /// Null when the change cannot be undone (focus changes, entries too old).
  Future<void> Function()? undo;

  /// How to rebuild [undo] after a restart (see McpWriteTools.undoFrom).
  final Map<String, dynamic>? undoSpec;
  bool undone;

  /// Why the last undo attempt was refused (an [McpUndoRefused] code, or
  /// `failed`).
  String? noteCode;

  Map<String, dynamic> toJson() => {
        't': time.millisecondsSinceEpoch,
        'c': clientName,
        'tool': tool,
        's': summary,
        if (change != null) 'ch': change!.toJson(),
        if (undoSpec != null && !undone) 'us': undoSpec,
        'u': undone,
        if (noteCode != null) 'n': noteCode,
      };
}

/// The changes assistants made. The list is kept across restarts; undo also
/// works after a restart for a week, as long as the value has not been changed
/// again since (it is refused otherwise).
class McpChangeLog extends ChangeNotifier {
  McpChangeLog({this.capacity = 50, this.persist = false});

  static final McpChangeLog instance = McpChangeLog(persist: true);

  static const String _prefsKey = 'mcp_changes_v1';
  static const Duration undoWindow = Duration(days: 7);

  final int capacity;
  final bool persist;
  final List<McpChangeEntry> _entries = [];
  bool _loaded = false;

  Future<void> Function()? Function(Map<String, dynamic> spec)? _resolver;

  /// Lets restored entries become undoable again.
  set resolver(Future<void> Function()? Function(Map<String, dynamic> spec)? r) {
    _resolver = r;
    _rebind();
  }

  void _rebind() {
    final r = _resolver;
    if (r == null) return;
    final cutoff = DateTime.now().subtract(undoWindow);
    for (final e in _entries) {
      if (e.undo == null && e.undoSpec != null && !e.undone && e.time.isAfter(cutoff)) {
        e.undo = r(e.undoSpec!);
      }
    }
    notifyListeners();
  }

  /// Newest first.
  List<McpChangeEntry> get entries => List.unmodifiable(_entries.reversed);

  Future<void> load() async {
    if (_loaded || !persist) return;
    _loaded = true;
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_prefsKey);
      if (raw == null) return;
      final list = jsonDecode(raw);
      if (list is! List) return;
      final restored = <McpChangeEntry>[
        for (final m in list)
          if (m is Map &&
              m['t'] is num &&
              m['c'] is String &&
              m['tool'] is String &&
              m['s'] is String)
            McpChangeEntry(
              time: DateTime.fromMillisecondsSinceEpoch((m['t'] as num).toInt()),
              clientName: m['c'] as String,
              tool: m['tool'] as String,
              summary: m['s'] as String,
              change: McpChange.fromJson(m['ch']),
              undoSpec: m['us'] is Map ? Map<String, dynamic>.from(m['us'] as Map) : null,
              undone: m['u'] == true,
              noteCode: m['n'] as String?,
            ),
      ];
      _entries.insertAll(0, restored);
      if (_entries.length > capacity) {
        _entries.removeRange(0, _entries.length - capacity);
      }
      _rebind();
    } catch (e) {
      debugPrint('⚠️ McpChangeLog load failed: $e');
    }
  }

  Future<void> _save() async {
    if (!persist) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          _prefsKey, jsonEncode(_entries.map((e) => e.toJson()).toList()));
    } catch (e) {
      debugPrint('⚠️ McpChangeLog save failed: $e');
    }
  }

  void add(McpChangeEntry e) {
    _entries.add(e);
    if (_entries.length > capacity) {
      _entries.removeRange(0, _entries.length - capacity);
    }
    _save();
    notifyListeners();
  }

  /// Reverses a change. If the value was changed again since, nothing is
  /// touched and the entry says why.
  Future<void> undo(McpChangeEntry e) async {
    if (e.undone || e.undo == null) return;
    try {
      await e.undo!();
      e.undone = true;
      e.noteCode = null;
    } on McpUndoRefused catch (x) {
      e.noteCode = x.code;
    } catch (_) {
      e.noteCode = 'failed';
    }
    _save();
    notifyListeners();
  }

  void clear() {
    _entries.clear();
    _save();
    notifyListeners();
  }
}
