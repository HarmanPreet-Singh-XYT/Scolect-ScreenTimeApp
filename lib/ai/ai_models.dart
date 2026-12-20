import 'dart:async';

/// Plain data types shared by the AI assistant. Pure Dart (no Flutter, no
/// dart:io) so every platform, including the browser extension, can use them.

typedef Json = Map<String, dynamic>;

enum AiRole { user, assistant, tool }

/// One tool the model asked to run.
class AiToolCall {
  AiToolCall({
    required this.id,
    required this.name,
    required this.args,
    this.meta,
  });

  final String id;
  final String name;
  final Json args;

  /// Provider-specific data that must be sent back unchanged (for example a
  /// Gemini thought signature).
  final Json? meta;

  Json toJson() => {
        'id': id,
        'name': name,
        'args': args,
        if (meta != null) 'meta': meta,
      };

  static AiToolCall fromJson(Json j) => AiToolCall(
        id: j['id'] as String? ?? '',
        name: j['name'] as String? ?? '',
        args: j['args'] is Map ? Map<String, dynamic>.from(j['args'] as Map) : {},
        meta: j['meta'] is Map ? Map<String, dynamic>.from(j['meta'] as Map) : null,
      );
}

/// One message in a conversation. Tool results are messages with
/// [AiRole.tool] that point at the call they answer.
class AiMessage {
  AiMessage({
    required this.id,
    required this.role,
    this.text = '',
    List<AiToolCall>? toolCalls,
    this.toolCallId,
    this.toolName,
    this.isError = false,
    this.interrupted = false,
    this.denied = false,
    this.durationMs,
    DateTime? time,
  })  : toolCalls = toolCalls ?? [],
        time = time ?? DateTime.now();

  final String id;
  final AiRole role;
  String text;
  final List<AiToolCall> toolCalls;

  /// For [AiRole.tool]: the call this answers.
  final String? toolCallId;
  final String? toolName;
  bool isError;

  /// The reply was cut off (stopped, offline, step limit).
  bool interrupted;

  /// For tool messages: the user refused the change.
  bool denied;
  int? durationMs;
  final DateTime time;

  Json toJson() => {
        'id': id,
        'role': role.name,
        'text': text,
        if (toolCalls.isNotEmpty) 'calls': [for (final c in toolCalls) c.toJson()],
        if (toolCallId != null) 'callId': toolCallId,
        if (toolName != null) 'tool': toolName,
        if (isError) 'err': true,
        if (interrupted) 'cut': true,
        if (denied) 'denied': true,
        if (durationMs != null) 'ms': durationMs,
        't': time.millisecondsSinceEpoch,
      };

  static AiMessage? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final role = AiRole.values.where((r) => r.name == raw['role']);
    if (role.isEmpty) return null;
    final calls = raw['calls'];
    return AiMessage(
      id: raw['id'] as String? ?? '',
      role: role.first,
      text: raw['text'] as String? ?? '',
      toolCalls: [
        if (calls is List)
          for (final c in calls)
            if (c is Map) AiToolCall.fromJson(Map<String, dynamic>.from(c)),
      ],
      toolCallId: raw['callId'] as String?,
      toolName: raw['tool'] as String?,
      isError: raw['err'] == true,
      interrupted: raw['cut'] == true,
      denied: raw['denied'] == true,
      durationMs: (raw['ms'] as num?)?.toInt(),
      time: DateTime.fromMillisecondsSinceEpoch((raw['t'] as num?)?.toInt() ?? 0),
    );
  }
}

/// A tool as the model sees it.
class AiToolSpec {
  const AiToolSpec({required this.name, required this.description, required this.schema});
  final String name;
  final String description;
  final Json schema;
}

/// How much a reasoning-capable model should think before answering.
enum AiEffort { off, low, medium, high }

class AiRequest {
  AiRequest({
    required this.model,
    required this.system,
    required this.messages,
    this.tools = const [],
    this.temperature,
    this.maxTokens,
    this.effort,
  });

  final AiEffort? effort;
  final String model;
  final String system;
  final List<AiMessage> messages;
  final List<AiToolSpec> tools;
  final double? temperature;
  final int? maxTokens;
}

// ─── Stream events ──────────────────────────────────────────────────────────

sealed class AiEvent {
  const AiEvent();
}

class AiTextDelta extends AiEvent {
  const AiTextDelta(this.text);
  final String text;
}

class AiReasoningDelta extends AiEvent {
  const AiReasoningDelta(this.text);
  final String text;
}

/// A complete tool call (providers assemble streamed fragments first).
class AiToolCallEvent extends AiEvent {
  const AiToolCallEvent(this.call);
  final AiToolCall call;
}

class AiUsageEvent extends AiEvent {
  const AiUsageEvent({this.inputTokens, this.outputTokens});
  final int? inputTokens;
  final int? outputTokens;
}

class AiDoneEvent extends AiEvent {
  const AiDoneEvent({this.reason});

  /// `stop`, `tool_calls`, `length`, `filtered` or null when unknown.
  final String? reason;
}

// ─── Errors ─────────────────────────────────────────────────────────────────

enum AiErrorKind {
  /// Wrong or missing key (401/403).
  auth,

  /// Too many requests or out of credit (429/402).
  rateLimit,

  /// Endpoint or model not found (404).
  notFound,

  /// The conversation is longer than the model accepts.
  contextLength,

  /// The request was rejected (other 4xx).
  badRequest,

  /// Provider-side failure (5xx, overloaded).
  server,

  /// Could not reach the provider.
  network,

  /// The provider answered with something unreadable.
  malformed,

  /// The model refused or the content was filtered.
  filtered,

  cancelled,
}

class AiException implements Exception {
  AiException(this.kind, this.message, {this.status, this.retryAfter});
  final AiErrorKind kind;
  final String message;
  final int? status;
  final Duration? retryAfter;

  /// Safe to retry before anything has been done.
  bool get retryable =>
      kind == AiErrorKind.rateLimit && status != 402 ||
      kind == AiErrorKind.server ||
      kind == AiErrorKind.network;

  @override
  String toString() => message;
}

/// Lets the user stop a request that is waiting on the network.
class AiCancelToken {
  bool _cancelled = false;
  final List<void Function()> _hooks = [];

  bool get isCancelled => _cancelled;

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final h in List.of(_hooks)) {
      try {
        h();
      } catch (_) {}
    }
    _hooks.clear();
  }

  /// Runs [hook] on cancel (immediately if already cancelled).
  void onCancel(void Function() hook) {
    if (_cancelled) {
      hook();
    } else {
      _hooks.add(hook);
    }
  }

  void removeHook(void Function() hook) => _hooks.remove(hook);
}

/// A model backend.
abstract class AiProvider {
  /// Streams the reply. Throws [AiException] (also from inside the stream).
  Stream<AiEvent> stream(AiRequest request, AiCancelToken cancel);

  /// Model ids the key can use; empty when the endpoint has no listing.
  Future<List<String>> listModels();

  /// Cheap call that proves the URL and key work. Throws [AiException].
  Future<void> test();
}
