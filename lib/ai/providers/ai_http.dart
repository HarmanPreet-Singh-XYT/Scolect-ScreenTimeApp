import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../ai_models.dart';

/// One server-sent event.
class SseEvent {
  const SseEvent(this.event, this.data);
  final String? event;
  final String data;
}

/// Splits a byte stream into server-sent events. Handles chunks that split a
/// line or a UTF-8 character, comment lines, CRLF and the `[DONE]` marker.
Stream<SseEvent> parseSse(Stream<List<int>> bytes) async* {
  String? event;
  final data = StringBuffer();
  var hasData = false;
  await for (final line in utf8.decoder.bind(bytes).transform(const LineSplitter())) {
    if (line.isEmpty) {
      if (hasData) {
        final d = data.toString();
        yield SseEvent(event, d);
      }
      event = null;
      data.clear();
      hasData = false;
      continue;
    }
    if (line.startsWith(':')) continue;
    final i = line.indexOf(':');
    final field = i < 0 ? line : line.substring(0, i);
    var value = i < 0 ? '' : line.substring(i + 1);
    if (value.startsWith(' ')) value = value.substring(1);
    if (field == 'event') {
      event = value;
    } else if (field == 'data') {
      if (hasData) data.write('\n');
      data.write(value);
      hasData = true;
    }
  }
  if (hasData) yield SseEvent(event, data.toString());
}

/// Maps an HTTP failure to an [AiException] the UI can explain.
AiException httpFailure(int status, String body, Map<String, String> headers) {
  var message = '';
  try {
    final j = jsonDecode(body);
    if (j is Map) {
      final e = j['error'];
      if (e is Map && e['message'] is String) {
        message = e['message'] as String;
      } else if (e is String) {
        message = e;
      } else if (j['message'] is String) {
        message = j['message'] as String;
      }
    }
  } catch (_) {}
  if (message.isEmpty) {
    message = body.trim();
    if (message.length > 300) message = message.substring(0, 300);
  }
  final lower = message.toLowerCase();
  final retry = int.tryParse(headers['retry-after'] ?? '');
  final retryAfter = retry == null ? null : Duration(seconds: retry.clamp(1, 120));
  final overContext = status == 413 ||
      lower.contains('context length') ||
      lower.contains('context_length') ||
      lower.contains('context window') ||
      lower.contains('context limit') ||
      lower.contains('maximum context') ||
      lower.contains('too many tokens') ||
      lower.contains('prompt is too long') ||
      lower.contains('prompt length') ||
      lower.contains('input is too long') ||
      lower.contains('input length') ||
      lower.contains('maximum number of tokens') ||
      lower.contains('exceeds the context') ||
      lower.contains('exceeds the maximum') ||
      lower.contains('request too large') ||
      lower.contains('token limit');
  final kind = overContext
      ? AiErrorKind.contextLength
      : switch (status) {
          401 || 403 => AiErrorKind.auth,
          402 || 429 => AiErrorKind.rateLimit,
          404 => AiErrorKind.notFound,
          >= 500 => AiErrorKind.server,
          _ => status == 529 ? AiErrorKind.server : AiErrorKind.badRequest,
        };
  return AiException(kind, message.isEmpty ? 'HTTP $status' : message,
      status: status, retryAfter: retryAfter);
}

/// Sends [request] and returns the response, mapping failures. Closing the
/// client on cancel aborts the request in flight.
class AiHttp {
  AiHttp({http.Client? client}) : _factory = client == null ? http.Client.new : (() => client);
  final http.Client Function() _factory;

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration idleTimeout = Duration(seconds: 90);

  Future<http.StreamedResponse> send(
    http.BaseRequest request,
    AiCancelToken? cancel, {
    required void Function(http.Client) track,
  }) async {
    final client = _factory();
    track(client);
    void abort() => client.close();
    cancel?.onCancel(abort);
    try {
      final res = await client.send(request).timeout(connectTimeout);
      return res;
    } on TimeoutException {
      client.close();
      throw AiException(AiErrorKind.network, 'The provider did not answer in time.');
    } catch (e) {
      client.close();
      if (cancel?.isCancelled == true) {
        throw AiException(AiErrorKind.cancelled, 'Stopped');
      }
      if (e is AiException) rethrow;
      throw AiException(AiErrorKind.network, _networkMessage(e));
    }
  }

  static String _networkMessage(Object e) {
    final s = e.toString();
    return s.length > 200 ? s.substring(0, 200) : s;
  }

  /// Reads a non-2xx body and throws.
  static Future<Never> fail(http.StreamedResponse res) async {
    String body = '';
    try {
      body = await res.stream.bytesToString().timeout(const Duration(seconds: 10));
    } catch (_) {}
    throw httpFailure(res.statusCode, body, res.headers);
  }

  /// Wraps a byte stream so a stalled connection fails instead of hanging.
  static Stream<List<int>> withIdleTimeout(Stream<List<int>> s) => s.timeout(
        idleTimeout,
        onTimeout: (sink) {
          sink.addError(AiException(AiErrorKind.network, 'The provider stopped responding.'));
          sink.close();
        },
      );
}

/// Joins a base URL and a path without doubling slashes or `/v1`.
String joinUrl(String base, String path) {
  var b = base.trim();
  while (b.endsWith('/')) {
    b = b.substring(0, b.length - 1);
  }
  var p = path;
  if (!p.startsWith('/')) p = '/$p';
  if (b.endsWith('/v1') && p.startsWith('/v1/')) p = p.substring(3);
  return b + p;
}
