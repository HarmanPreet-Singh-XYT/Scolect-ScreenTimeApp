import 'package:flutter/foundation.dart';

import 'app_blocking_service.dart';
import 'guardian_service.dart';

/// A child's "can I have more time?" request, waiting for the guardian.
class OverrideRequest {
  OverrideRequest({
    required this.id,
    required this.appId,
    required this.displayName,
    required this.createdAt,
  });

  final int id;
  final String appId;
  final String displayName;
  final DateTime createdAt;
}

/// Queue of override requests. The block overlay's "5 more minutes" and
/// "unblock for today" buttons land here on a managed device instead of
/// granting anything themselves.
class GuardianRequests extends ChangeNotifier {
  GuardianRequests({DateTime Function()? now}) : _now = now ?? DateTime.now;

  static final GuardianRequests instance = GuardianRequests();

  static const int maxPending = 10;

  final DateTime Function() _now;
  final List<OverrideRequest> _pending = [];
  int _nextId = 1;

  List<OverrideRequest> get pending => List.unmodifiable(_pending);

  /// Adds a request for [appId]; a second request for the same app while one
  /// is waiting is ignored.
  void submit(String appId, String displayName) {
    if (_pending.any((r) => r.appId == appId)) return;
    if (_pending.length >= maxPending) return;
    _pending.add(OverrideRequest(
      id: _nextId++,
      appId: appId,
      displayName: displayName.isEmpty ? appId : displayName,
      createdAt: _now(),
    ));
    notifyListeners();
  }

  /// Grants time for [id]. Only works in an unlocked guardian session, so the
  /// PIN is always the thing that decides.
  Future<bool> approve(int id, {Duration? extra, bool forToday = false}) async {
    if (!GuardianService.instance.isUnlocked) return false;
    final i = _pending.indexWhere((r) => r.id == id);
    if (i < 0) return false;
    final r = _pending.removeAt(i);
    await AppBlockingService()
        .grantOverride(r.appId, extra: extra, forToday: forToday);
    GuardianService.instance.logTamper(
        'override',
        '${r.displayName}: ${forToday ? 'today' : '${(extra ?? const Duration(minutes: 15)).inMinutes} min'}');
    notifyListeners();
    return true;
  }

  void deny(int id) {
    _pending.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void clear() {
    _pending.clear();
    notifyListeners();
  }
}
