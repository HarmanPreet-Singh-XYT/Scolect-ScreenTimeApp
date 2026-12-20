import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'ai_models.dart';
import 'ai_platform.dart';

class AiConversation {
  AiConversation({
    required this.id,
    this.title = '',
    DateTime? created,
    DateTime? updated,
    this.providerId = '',
    this.model = '',
    List<AiMessage>? messages,
    this.inputTokens = 0,
    this.outputTokens = 0,
    this.summary = '',
    this.summarizedCount = 0,
  })  : created = created ?? DateTime.now(),
        updated = updated ?? DateTime.now(),
        messages = messages ?? [];

  final String id;
  String title;
  final DateTime created;
  DateTime updated;
  String providerId;
  String model;
  final List<AiMessage> messages;
  int inputTokens;
  int outputTokens;

  /// Summary standing in for the first [summarizedCount] messages when the
  /// chat got long. The messages themselves stay for display.
  String summary;
  int summarizedCount;

  Json toJson() => {
        'v': 1,
        'id': id,
        'title': title,
        'created': created.millisecondsSinceEpoch,
        'updated': updated.millisecondsSinceEpoch,
        'provider': providerId,
        'model': model,
        'in': inputTokens,
        'out': outputTokens,
        if (summary.isNotEmpty) 'summary': summary,
        if (summarizedCount > 0) 'summarized': summarizedCount,
        'messages': [for (final m in messages) m.toJson()],
      };

  static AiConversation? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    if (id is! String || id.isEmpty) return null;
    final msgs = raw['messages'];
    return AiConversation(
      id: id,
      title: raw['title'] as String? ?? '',
      created: DateTime.fromMillisecondsSinceEpoch((raw['created'] as num?)?.toInt() ?? 0),
      updated: DateTime.fromMillisecondsSinceEpoch((raw['updated'] as num?)?.toInt() ?? 0),
      providerId: raw['provider'] as String? ?? '',
      model: raw['model'] as String? ?? '',
      inputTokens: (raw['in'] as num?)?.toInt() ?? 0,
      outputTokens: (raw['out'] as num?)?.toInt() ?? 0,
      summary: raw['summary'] as String? ?? '',
      summarizedCount: (raw['summarized'] as num?)?.toInt() ?? 0,
      messages: [
        if (msgs is List)
          for (final m in msgs)
            if (AiMessage.fromJson(m) case final AiMessage ok) ok,
      ],
    );
  }
}

class AiChatSummary {
  const AiChatSummary(this.id, this.title, this.updated, {this.pinned = false});
  final String id;
  final String title;
  final DateTime updated;
  final bool pinned;

  Json toJson() => {'id': id, 't': title, 'u': updated.millisecondsSinceEpoch, if (pinned) 'p': true};
  static AiChatSummary? fromJson(Object? j) {
    if (j is! Map || j['id'] is! String) return null;
    return AiChatSummary(
      j['id'] as String,
      j['t'] as String? ?? '',
      DateTime.fromMillisecondsSinceEpoch((j['u'] as num?)?.toInt() ?? 0),
      pinned: j['p'] == true,
    );
  }
}

/// Saves conversations, one blob per chat plus a small index so the history
/// list opens without reading every chat.
class AiChatStore {
  AiChatStore({AiBlobStore? blobs}) : _blobs = blobs ?? createBlobStore();
  static final AiChatStore instance = AiChatStore();

  static const _indexName = '_index';
  final AiBlobStore _blobs;
  List<AiChatSummary>? _index;
  Future<void> _lock = Future<void>.value();

  Future<T> _serial<T>(Future<T> Function() op) {
    final r = _lock.then((_) => op());
    _lock = r.then<void>((_) {}, onError: (_) {});
    return r;
  }

  Future<List<AiChatSummary>> index() => _serial(() async {
        if (_index != null) return List.of(_index!);
        final raw = await _blobs.read(_indexName);
        final out = <AiChatSummary>[];
        if (raw != null) {
          try {
            final j = jsonDecode(raw);
            if (j is List) {
              for (final e in j) {
                final s = AiChatSummary.fromJson(e);
                if (s != null) out.add(s);
              }
            }
          } catch (e) {
            debugPrint('⚠️ AI chat index unreadable, rebuilding: $e');
            out
              ..clear()
              ..addAll(await _rebuild());
          }
        } else {
          out.addAll(await _rebuild());
        }
        out.sort((a, b) => b.updated.compareTo(a.updated));
        _index = out;
        return List.of(out);
      });

  Future<List<AiChatSummary>> _rebuild() async {
    final out = <AiChatSummary>[];
    for (final name in await _blobs.list()) {
      if (name == _indexName) continue;
      final c = await _read(name);
      if (c != null) out.add(AiChatSummary(c.id, c.title, c.updated));
    }
    return out;
  }

  Future<AiConversation?> _read(String id) async {
    final raw = await _blobs.read(id);
    if (raw == null) return null;
    try {
      return AiConversation.fromJson(jsonDecode(raw));
    } catch (_) {
      return null; // a damaged chat is skipped, never fatal
    }
  }

  Future<AiConversation?> load(String id) => _serial(() => _read(id));

  Future<void> save(AiConversation c, {bool pinned = false}) => _serial(() async {
        if (c.messages.isEmpty) return;
        await _blobs.write(c.id, jsonEncode(c.toJson()));
        final idx = _index ??= [];
        final old = idx.where((s) => s.id == c.id).toList();
        idx.removeWhere((s) => s.id == c.id);
        idx.insert(0, AiChatSummary(c.id, c.title, c.updated, pinned: old.isNotEmpty && old.first.pinned));
        await _blobs.write(_indexName, jsonEncode([for (final s in idx) s.toJson()]));
      });

  Future<void> delete(String id) => _serial(() async {
        await _blobs.delete(id);
        final idx = _index ??= [];
        idx.removeWhere((s) => s.id == id);
        await _blobs.write(_indexName, jsonEncode([for (final s in idx) s.toJson()]));
      });

  Future<void> rename(String id, String title) => _serial(() async {
        final c = await _read(id);
        if (c == null) return;
        c.title = title;
        await _blobs.write(id, jsonEncode(c.toJson()));
        final idx = _index ??= [];
        final i = idx.indexWhere((s) => s.id == id);
        if (i >= 0) idx[i] = AiChatSummary(id, title, idx[i].updated, pinned: idx[i].pinned);
        await _blobs.write(_indexName, jsonEncode([for (final s in idx) s.toJson()]));
      });

  Future<void> setPinned(String id, bool pinned) => _serial(() async {
        final idx = _index ??= [];
        final i = idx.indexWhere((s) => s.id == id);
        if (i < 0) return;
        final o = idx[i];
        idx[i] = AiChatSummary(o.id, o.title, o.updated, pinned: pinned);
        await _blobs.write(_indexName, jsonEncode([for (final s in idx) s.toJson()]));
      });

  /// Ids of saved chats whose messages contain [query] (case-insensitive).
  /// Reads at most [maxChats] of the newest chats so it stays quick.
  Future<Set<String>> searchText(String query, {int maxChats = 300}) async {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return {};
    final ids = [for (final s in (await index()).take(maxChats)) s.id];
    final hits = <String>{};
    for (final id in ids) {
      final c = await load(id);
      if (c == null) continue;
      for (final m in c.messages) {
        if ((m.role == AiRole.user || m.role == AiRole.assistant) && m.text.toLowerCase().contains(q)) {
          hits.add(id);
          break;
        }
      }
    }
    return hits;
  }

  /// Removes saved chats not touched since [cutoff]; pinned ones stay.
  Future<int> purgeBefore(DateTime cutoff) => _serial(() async {
        final idx = _index ??= [];
        final old = [for (final x in idx) if (!x.pinned && x.updated.isBefore(cutoff)) x.id];
        if (old.isEmpty) return 0;
        for (final id in old) {
          await _blobs.delete(id);
        }
        idx.removeWhere((x) => old.contains(x.id));
        await _blobs.write(_indexName, jsonEncode([for (final x in idx) x.toJson()]));
        return old.length;
      });

  Future<void> clearAll() => _serial(() async {
        await _blobs.clear();
        _index = [];
      });
}
