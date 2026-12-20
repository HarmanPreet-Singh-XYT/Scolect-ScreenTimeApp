/// Pure request-level checks for the MCP HTTP endpoint. Kept free of dart:io
/// so they can be unit tested directly.
class McpGuard {
  const McpGuard._();

  /// Hosts a request may be addressed to. Anything else (e.g. an attacker's
  /// domain rebound to 127.0.0.1) is rejected even when it carries a valid
  /// token.
  static bool hostAllowed(String? host, int port) {
    if (host == null || host.isEmpty) return false;
    final h = host.trim().toLowerCase();
    return h == '127.0.0.1:$port' ||
        h == 'localhost:$port' ||
        h == '[::1]:$port';
  }

  /// `Origin` is only sent by browsers. A request without one is a normal
  /// non-browser client and is fine. One with an origin must be on the
  /// allow-list (empty by default, so every web page is rejected).
  static bool originAllowed(String? origin, List<String> allowed) {
    if (origin == null || origin.isEmpty) return true;
    final o = origin.trim().toLowerCase();
    return allowed.any((a) => a.trim().toLowerCase() == o);
  }

  /// Extracts the token from `Authorization: Bearer <token>`.
  static String? bearerToken(String? header) {
    if (header == null) return null;
    final h = header.trim();
    if (h.length < 8 || h.substring(0, 7).toLowerCase() != 'bearer ') {
      return null;
    }
    final t = h.substring(7).trim();
    return t.isEmpty ? null : t;
  }
}

/// Sliding-window rate limiter keyed by an arbitrary string.
class McpRateLimiter {
  McpRateLimiter({
    required this.maxPerWindow,
    this.window = const Duration(minutes: 1),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final int maxPerWindow;
  final Duration window;
  final DateTime Function() _now;
  final Map<String, List<DateTime>> _hits = {};

  /// Records a hit and returns whether it is within the limit.
  bool allow(String key) {
    final now = _now();
    final cutoff = now.subtract(window);
    final list = _hits.putIfAbsent(key, () => []);
    list.removeWhere((t) => t.isBefore(cutoff));
    if (list.length >= maxPerWindow) return false;
    list.add(now);
    return true;
  }

  void forget(String key) => _hits.remove(key);
}

/// Locks authentication for a while after repeated failures. Everything
/// arrives from 127.0.0.1, so the lock is global rather than per source.
class McpAuthLockout {
  McpAuthLockout({
    this.maxFailures = 5,
    this.window = const Duration(minutes: 1),
    this.lockFor = const Duration(seconds: 30),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final int maxFailures;
  final Duration window;
  final Duration lockFor;
  final DateTime Function() _now;
  final List<DateTime> _failures = [];
  DateTime? _lockedUntil;

  bool get isLocked {
    final until = _lockedUntil;
    if (until == null) return false;
    if (_now().isBefore(until)) return true;
    _lockedUntil = null;
    return false;
  }

  Duration get remaining {
    final until = _lockedUntil;
    if (until == null) return Duration.zero;
    final left = until.difference(_now());
    return left.isNegative ? Duration.zero : left;
  }

  void recordFailure() {
    final now = _now();
    _failures.removeWhere((t) => t.isBefore(now.subtract(window)));
    _failures.add(now);
    if (_failures.length >= maxFailures) {
      _lockedUntil = now.add(lockFor);
      _failures.clear();
    }
  }

  void recordSuccess() => _failures.clear();
}

/// Removes control characters, collapses whitespace and caps the length of
/// text that originates outside Scolect (window titles, site and app names).
/// Those strings can be written by anyone who controls a web page or a
/// document name, so they are treated as untrusted data.
String sanitizeUntrustedText(String input, {int maxLength = 120}) {
  final cleaned = input
      .replaceAll(RegExp(r'[\u0000-\u001F\u007F-\u009F\u200B-\u200F\u202A-\u202E\u2066-\u2069]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (cleaned.length <= maxLength) return cleaned;
  return '${cleaned.substring(0, maxLength - 1)}…';
}
