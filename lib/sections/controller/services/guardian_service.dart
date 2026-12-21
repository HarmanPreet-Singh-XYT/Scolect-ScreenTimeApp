import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

import '../settings_data_controller.dart';

/// Where the guardian state lives. A seam so tests can run without
/// SharedPreferences; the app uses [SettingsGuardianStorage].
abstract class GuardianStorage {
  Object? read(String key);
  void write(String key, Object? value);
}

/// Persists under `guardian.*` in [SettingsManager], bypassing the guardian
/// gate itself (the service decides who may write).
class SettingsGuardianStorage implements GuardianStorage {
  @override
  Object? read(String key) {
    try {
      return SettingsManager().getSetting('guardian.$key');
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String key, Object? value) =>
      SettingsManager().updateSettingUnguarded('guardian.$key', value);
}

class MemoryGuardianStorage implements GuardianStorage {
  final Map<String, Object?> data = {};
  @override
  Object? read(String key) => data[key];
  @override
  void write(String key, Object? value) => data[key] = value;
}

enum GuardianResult { ok, wrong, lockedOut, notSetUp }

/// One line of the guardian-visible tamper log.
class TamperEvent {
  const TamperEvent(this.time, this.kind, this.detail);

  final DateTime time;

  /// `wrong_pin`, `blocked_change`, `clock_back`, `policy_edited`,
  /// `gap`, `pin_changed`, `enabled`, `disabled`, `recovered`, `override`.
  final String kind;
  final String detail;

  Map<String, Object?> toJson() => {
        't': time.millisecondsSinceEpoch,
        'k': kind,
        'd': detail,
      };

  static TamperEvent? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final t = raw['t'], k = raw['k'], d = raw['d'];
    if (t is! num || k is! String) return null;
    return TamperEvent(
        DateTime.fromMillisecondsSinceEpoch(t.toInt()), k, d is String ? d : '');
  }
}

/// PBKDF2-HMAC-SHA256 with a single 32-byte block.
List<int> guardianPbkdf2(
    List<int> password, List<int> salt, int iterations) {
  final hmac = Hmac(sha256, password);
  var u = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
  final t = List<int>.from(u);
  for (var i = 1; i < iterations; i++) {
    u = hmac.convert(u).bytes;
    for (var j = 0; j < t.length; j++) {
      t[j] ^= u[j];
    }
  }
  return t;
}

bool _constantTimeEquals(String a, String b) {
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
  }
  return diff == 0;
}

/// Guardian (parental) lock for a managed device.
///
/// While managed, anything that would *loosen* a rule (raise or remove a
/// limit, switch blocking off, hide usage, edit tracking, let an assistant
/// change settings, restore a backup…) needs the guardian PIN. Everything
/// that tightens, or just reads, stays free.
///
/// The guard sits in the data layer ([SettingsManager.updateSetting],
/// [AppDataStore.updateAppMetadata], import/clear, the MCP/AI tool policy),
/// never in the UI or the model prompt, so a UI shortcut, a confused
/// assistant or a prompt-injected web page cannot go around it.
///
/// Honest limit: this is software on the child's own account. It stops every
/// route that goes *through* Scolect and records attempts to go around it,
/// but it cannot stop someone with admin rights from killing or deleting the
/// app. Make the child a standard (non-admin) user.
class GuardianService extends ChangeNotifier {
  GuardianService({
    GuardianStorage? storage,
    DateTime Function()? now,
    int? iterations,
    Object? Function(String key)? settingReader,
    void Function(String key, Object? value)? settingWriter,
  })  : _storageOverride = storage,
        _now = now ?? DateTime.now,
        _iterationsOverride = iterations,
        _readSetting = settingReader ?? _defaultRead,
        _writeSetting = settingWriter ?? _defaultWrite;

  static Object? _defaultRead(String key) => SettingsManager().getSetting(key);
  static void _defaultWrite(String key, Object? value) =>
      SettingsManager().updateSettingUnguarded(key, value);

  final Object? Function(String key) _readSetting;
  final void Function(String key, Object? value) _writeSetting;

  static final GuardianService instance = GuardianService();

  static const int defaultIterations = 30000;
  static const int minPinLength = 4;
  static const int maxFailsBeforeLockout = 5;
  static const int maxTamperEntries = 200;
  static const Duration clockJumpTolerance = Duration(seconds: 120);

  final GuardianStorage? _storageOverride;
  GuardianStorage? _storage;
  final DateTime Function() _now;
  final int? _iterationsOverride;

  GuardianStorage get _s =>
      _storageOverride ?? (_storage ??= SettingsGuardianStorage());

  DateTime? _unlockExpiry;
  Timer? _tickTimer;
  Timer? _relockTimer;
  int _lastSavedSeenMs = 0;
  int _lastSeenMs = 0;
  final Map<String, DateTime> _recentDenials = {};
  DateTime? _lastQuietLog;
  bool _disposed = false;

  /// Ticks every time a protected change was refused, so the app shell can
  /// ask for the PIN.
  final ValueNotifier<int> denialTick = ValueNotifier<int>(0);
  String lastDeniedWhat = '';

  /// Listeners are told on a microtask: a refused setting can be reported
  /// from inside a widget build, where notifying (and setState in a
  /// listener) would throw.
  void _notify() {
    scheduleMicrotask(() {
      if (!_disposed) notifyListeners();
    });
  }

  /// Runs [body] with denials made quiet: a refused change is still refused,
  /// but it neither pops up the PIN prompt nor floods the log. Used for
  /// background writers (the browser extension's sync) that the guardian
  /// cannot answer.
  static Future<T> runQuiet<T>(Future<T> Function() body) =>
      Zone.current.fork(zoneValues: {#guardianQuiet: true}).run(body);

  static bool get _inQuietZone => Zone.current[#guardianQuiet] == true;

  // ── Typed storage access ────────────────────────────────────────────────

  bool _bool(String k) => _s.read(k) == true;
  int _int(String k, int fallback) {
    final v = _s.read(k);
    return v is num ? v.toInt() : fallback;
  }

  String _str(String k) {
    final v = _s.read(k);
    return v is String ? v : '';
  }

  int get _iterations => _iterationsOverride ?? _int('iterations', defaultIterations);

  // ── State ───────────────────────────────────────────────────────────────

  /// Guardian mode is on and a PIN exists.
  bool get isManaged => _bool('enabled') && _str('pinHash').isNotEmpty;

  bool get isUnlocked {
    final e = _unlockExpiry;
    if (e == null) return false;
    if (_now().isBefore(e)) return true;
    _unlockExpiry = null;
    return false;
  }

  /// Whether a loosening change may go ahead right now.
  bool get allowsLoosening => !isManaged || isUnlocked;

  int get sessionMinutes => _int('sessionMinutes', 5).clamp(1, 60);

  DateTime? get lockedUntil {
    final ms = _int('lockedUntil', 0);
    if (ms <= 0) return null;
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    return d.isAfter(_now()) ? d : null;
  }

  int get failedAttempts => _int('failed', 0);

  /// Whole minutes until another PIN try is allowed (0 when not locked out).
  int get lockoutMinutesLeft {
    final until = lockedUntil;
    if (until == null) return 0;
    final secs = until.difference(_now()).inSeconds;
    return secs <= 0 ? 0 : ((secs + 59) ~/ 60).clamp(1, 60);
  }

  /// Guardian-only: how long an unlocked session lasts.
  void setSessionMinutes(int minutes) {
    if (!allowsLoosening) return;
    _s.write('sessionMinutes', minutes.clamp(1, 60));
    _notify();
  }

  bool get hasRecoveryCode => _str('recoveryHash').isNotEmpty;

  /// Settings roots/keys that a managed device protects. Matching is by
  /// prefix on the dotted key.
  static const List<String> protectedSettingPrefixes = [
    'limitsAlerts',
    'tracking',
    'categoryLimits',
    'categoryRules',
    'categoryVisibility',
    'customCategories',
    'privacyFilters',
    'trackWindowTitles',
    'launchAtStartup',
    'browserExtensionEnabled',
    'browserExtensionRequireApproval',
    'browserServerPort',
    'privacy.includePrivateInTotals',
    'guardian',
    'mcp',
    'ai.allowWrites',
    'ai.tools',
    'ai.scope',
  ];

  static bool protectsSetting(String key) {
    for (final p in protectedSettingPrefixes) {
      if (key == p || key.startsWith('$p.')) return true;
    }
    return false;
  }

  /// Keys whose current values are sealed into the tamper-evident snapshot.
  static const List<String> sealedKeys = [
    'limitsAlerts',
    'categoryLimits',
    'categoryRules',
    'privacyFilters',
    'trackWindowTitles',
    'tracking.idleDetection',
    'tracking.idleTimeout',
    'tracking.pauseOnWindowBlur',
    'tracking.resetHour',
  ];

  // ── Gate ────────────────────────────────────────────────────────────────

  /// Used by [SettingsManager.updateSetting]. Returns false (and logs) when a
  /// protected key may not change right now.
  bool permitSettingChange(String key) {
    if (!isManaged) return true;
    if (!protectsSetting(key)) return true;
    // The service's own bookkeeping writes through the unguarded path, so
    // anything reaching here under `guardian.*` is outside code.
    if (isUnlocked) return true;
    _deny(key);
    return false;
  }

  /// Gate for code paths that are not settings writes (backup import,
  /// clear data, per-app limits…). Returns whether the caller may proceed.
  bool check(String what) {
    if (allowsLoosening) return true;
    _deny(what);
    return false;
  }

  void _deny(String what) {
    final now = _now();
    if (_inQuietZone) {
      // At most one line every ten minutes, however often a background
      // writer retries.
      final last = _lastQuietLog;
      if (last == null || now.difference(last) > const Duration(minutes: 10)) {
        _lastQuietLog = now;
        logTamper('blocked_change', '$what (sync)');
      }
      return;
    }
    final last = _recentDenials[what];
    if (last == null || now.difference(last) > const Duration(seconds: 30)) {
      logTamper('blocked_change', what);
    }
    _recentDenials[what] = now;
    if (_recentDenials.length > 100) {
      _recentDenials.removeWhere(
          (_, t) => now.difference(t) > const Duration(minutes: 5));
    }
    lastDeniedWhat = what;
    // Deferred for the same reason as [_notify].
    scheduleMicrotask(() {
      if (!_disposed) denialTick.value++;
    });
  }

  // ── PIN ─────────────────────────────────────────────────────────────────

  String _newSalt() {
    final rand = Random.secure();
    return List<int>.generate(16, (_) => rand.nextInt(256))
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
  }

  String _derive(String secret, String salt, int iterations) => base64Encode(
      guardianPbkdf2(utf8.encode(secret), utf8.encode(salt), iterations));

  static bool isValidPin(String pin) =>
      pin.length >= minPinLength && pin.length <= 64;

  String _newRecoveryCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    String group() =>
        List.generate(4, (_) => chars[rand.nextInt(chars.length)]).join();
    return '${group()}-${group()}-${group()}-${group()}';
  }

  static String _normalizeCode(String c) =>
      c.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  void _storeRecovery(String code) {
    final salt = _newSalt();
    _s.write('recoverySalt', salt);
    _s.write('recoveryHash', _derive(_normalizeCode(code), salt, _iterations));
  }

  /// Turns guardian mode on with [pin]. Returns the one-time recovery code
  /// (show it once; only its hash is kept), or null when refused.
  String? enable(String pin) {
    if (!isValidPin(pin)) return null;
    if (isManaged && !isUnlocked) return null;
    final salt = _newSalt();
    _s.write('iterations', _iterations);
    _s.write('pinSalt', salt);
    _s.write('pinHash', _derive(pin, salt, _iterations));
    _s.write('enabled', true);
    _s.write('failed', 0);
    _s.write('lockedUntil', 0);
    final code = _newRecoveryCode();
    _storeRecovery(code);
    _startSession();
    seal();
    logTamper('enabled', '');
    _notify();
    return code;
  }

  /// Turns guardian mode off. Needs an unlocked session.
  bool disable() {
    if (!isManaged) return true;
    if (!isUnlocked) return false;
    logTamper('disabled', '');
    _s.write('offsetMs', 0);
    _s.write('lastSeenMs', 0);
    _lastSeenMs = 0;
    _lastSavedSeenMs = 0;
    _s.write('enabled', false);
    _s.write('pinHash', '');
    _s.write('pinSalt', '');
    _s.write('recoveryHash', '');
    _s.write('recoverySalt', '');
    _s.write('snapshot', null);
    _unlockExpiry = null;
    _notify();
    return true;
  }

  GuardianResult unlock(String pin) {
    if (!isManaged) return GuardianResult.notSetUp;
    final until = lockedUntil;
    if (until != null) return GuardianResult.lockedOut;
    final ok = _constantTimeEquals(
        _derive(pin, _str('pinSalt'), _iterations), _str('pinHash'));
    if (!ok) {
      final fails = failedAttempts + 1;
      _s.write('failed', fails);
      logTamper('wrong_pin', '$fails');
      if (fails >= maxFailsBeforeLockout) {
        final extra = fails - maxFailsBeforeLockout;
        final minutes = min(60, 1 << min(extra, 6));
        _s.write('lockedUntil',
            _now().add(Duration(minutes: minutes)).millisecondsSinceEpoch);
      }
      _notify();
      return fails >= maxFailsBeforeLockout
          ? GuardianResult.lockedOut
          : GuardianResult.wrong;
    }
    _s.write('failed', 0);
    _s.write('lockedUntil', 0);
    _startSession();
    return GuardianResult.ok;
  }

  /// Changes the PIN. Needs the current PIN even when already unlocked.
  bool changePin(String oldPin, String newPin) {
    if (!isValidPin(newPin)) return false;
    if (unlock(oldPin) != GuardianResult.ok) return false;
    final salt = _newSalt();
    _s.write('pinSalt', salt);
    _s.write('pinHash', _derive(newPin, salt, _iterations));
    logTamper('pin_changed', '');
    seal();
    _notify();
    return true;
  }

  /// Forgot the PIN: the recovery code sets a new one. The code is consumed
  /// and a fresh one returned.
  String? recover(String code, String newPin) {
    if (!isManaged || !hasRecoveryCode || !isValidPin(newPin)) return null;
    if (lockedUntil != null) return null;
    final ok = _constantTimeEquals(
        _derive(_normalizeCode(code), _str('recoverySalt'), _iterations),
        _str('recoveryHash'));
    if (!ok) {
      final fails = failedAttempts + 1;
      _s.write('failed', fails);
      logTamper('wrong_pin', 'recovery $fails');
      if (fails >= maxFailsBeforeLockout) {
        _s.write('lockedUntil',
            _now().add(const Duration(minutes: 15)).millisecondsSinceEpoch);
      }
      return null;
    }
    final salt = _newSalt();
    _s.write('pinSalt', salt);
    _s.write('pinHash', _derive(newPin, salt, _iterations));
    _s.write('failed', 0);
    _s.write('lockedUntil', 0);
    final fresh = _newRecoveryCode();
    _storeRecovery(fresh);
    logTamper('recovered', '');
    _startSession();
    seal();
    return fresh;
  }

  void _startSession() {
    _unlockExpiry = _now().add(Duration(minutes: sessionMinutes));
    _relockTimer?.cancel();
    _relockTimer = Timer(Duration(minutes: sessionMinutes), lock);
    _notify();
  }

  /// Keeps an unlocked session alive while the guardian is working.
  void extendSession() {
    if (isUnlocked) _startSession();
  }

  void lock() {
    _relockTimer?.cancel();
    _relockTimer = null;
    _unlockExpiry = null;
    _notify();
  }

  // ── Tamper log ──────────────────────────────────────────────────────────

  List<TamperEvent> get tamperLog {
    final raw = _s.read('tamper');
    if (raw is! List) return const [];
    return [
      for (final e in raw)
        if (TamperEvent.fromJson(e) case final ev?) ev,
    ];
  }

  void logTamper(String kind, String detail) {
    final raw = _s.read('tamper');
    final list = raw is List ? List<Object?>.from(raw) : <Object?>[];
    list.add(TamperEvent(_now(), kind, detail).toJson());
    if (list.length > maxTamperEntries) {
      list.removeRange(0, list.length - maxTamperEntries);
    }
    _s.write('tamper', list);
    _notify();
  }

  /// Only an unlocked guardian may clear the log.
  bool clearTamperLog() {
    if (!allowsLoosening) return false;
    _s.write('tamper', <Object?>[]);
    _notify();
    return true;
  }

  // ── Clock integrity ─────────────────────────────────────────────────────

  int get clockOffsetMs => _int('offsetMs', 0);

  int _effectiveUtcMs() =>
      _now().toUtc().millisecondsSinceEpoch + clockOffsetMs;

  /// Shifts [d] by the correction learnt from clock rollbacks, so moving the
  /// system clock back cannot reopen a day that was already used up.
  ///
  /// Only moments close to now are shifted: `getLogicalDate` is also asked
  /// about older timestamps (history, reports) and those must stay as they
  /// are.
  DateTime adjust(DateTime d) {
    final off = clockOffsetMs;
    if (!isManaged || off == 0) return d;
    final drift = (d.millisecondsSinceEpoch - _now().millisecondsSinceEpoch).abs();
    if (drift > const Duration(hours: 36).inMilliseconds) return d;
    return d.add(Duration(milliseconds: off));
  }

  /// Compares the clock with the last time it was seen. Call on a timer and
  /// once at startup.
  void tick() {
    if (!isManaged) return;
    final nowMs = _effectiveUtcMs();
    final last = _lastSeenMs > 0 ? _lastSeenMs : _int('lastSeenMs', 0);
    if (last > 0 && nowMs < last - clockJumpTolerance.inMilliseconds) {
      final back = last - nowMs;
      _s.write('offsetMs', clockOffsetMs + back);
      logTamper('clock_back', '${(back / 60000).round()} min');
      _lastSeenMs = last;
      _s.write('lastSeenMs', last);
      _lastSavedSeenMs = last;
      return;
    }
    // The clock that was set back is put right again: a forward jump that
    // matches the learnt correction cancels it, so the day does not end
    // early afterwards.
    final off = clockOffsetMs;
    final jump = last > 0 ? nowMs - last : 0;
    if (off > 0 &&
        _lastSeenMs > 0 &&
        (jump - off).abs() <= clockJumpTolerance.inMilliseconds) {
      _s.write('offsetMs', 0);
      logTamper('clock_restored', '${(off / 60000).round()} min');
      _lastSeenMs = nowMs - off;
      _lastSavedSeenMs = 0;
      _s.write('lastSeenMs', _lastSeenMs);
      return;
    }
    if (_lastSeenMs == 0 && last > 0 && nowMs - last > 60 * 60 * 1000) {
      logTamper('gap', '${((nowMs - last) / 60000).round()} min');
    }
    _lastSeenMs = max(nowMs, last);
    if (_lastSeenMs - _lastSavedSeenMs >= 60000) {
      _s.write('lastSeenMs', _lastSeenMs);
      _lastSavedSeenMs = _lastSeenMs;
    }
  }

  /// Guardian-only: forget the learnt clock correction (e.g. after fixing a
  /// genuinely wrong clock).
  bool resetClockCorrection() {
    if (!allowsLoosening) return false;
    _s.write('offsetMs', 0);
    _lastSeenMs = 0;
    _s.write('lastSeenMs', 0);
    _notify();
    return true;
  }

  // ── Tamper-evident snapshot ─────────────────────────────────────────────

  String _snapshotPayload() {
    final m = <String, Object?>{};
    for (final k in sealedKeys) {
      m[k] = _readSetting(k);
    }
    return jsonEncode(m);
  }

  String _mac(String payload) => base64Encode(Hmac(
          sha256, utf8.encode('${_str('pinHash')}|${_str('pinSalt')}'))
      .convert(utf8.encode(payload))
      .bytes);

  /// Records the current protected settings as the approved policy. Called
  /// whenever the guardian changes something.
  void seal() {
    if (!isManaged) return;
    final payload = _snapshotPayload();
    _s.write('snapshot', {'data': payload, 'mac': _mac(payload)});
  }

  /// At startup: if the protected settings no longer match the approved
  /// policy (edited in the settings file while the app was closed), restore
  /// the approved values and log it. Returns whether something was restored.
  bool verifyAndRestore() {
    if (!isManaged) return false;
    final snap = _s.read('snapshot');
    if (snap is! Map) {
      seal();
      return false;
    }
    final data = snap['data'], mac = snap['mac'];
    if (data is! String || mac is! String) {
      seal();
      return false;
    }
    if (!_constantTimeEquals(_mac(data), mac)) {
      // The snapshot itself was altered; cannot be trusted. Re-seal what is
      // there, and say so.
      logTamper('policy_edited', 'snapshot');
      seal();
      return true;
    }
    if (data == _snapshotPayload()) return false;
    try {
      final approved = jsonDecode(data) as Map<String, dynamic>;
      approved.forEach((k, v) {
        _writeSetting(k, v);
      });
      logTamper('policy_edited', 'restored');
      return true;
    } catch (e) {
      debugPrint('⚠️ Guardian snapshot restore failed: $e');
      return false;
    }
  }

  /// Called after any permitted write to a protected key, so the snapshot
  /// follows the guardian's changes.
  void onSettingChanged(String key) {
    if (!isManaged || !isUnlocked) return;
    if (key.startsWith('guardian')) return;
    seal();
  }

  // ── Lifecycle ───────────────────────────────────────────────────────────

  /// Starts the periodic clock check. Safe to call repeatedly.
  void start() {
    verifyAndRestore();
    tick();
    _tickTimer?.cancel();
    _tickTimer = Timer.periodic(const Duration(seconds: 15), (_) => tick());
  }

  @override
  void dispose() {
    _disposed = true;
    _tickTimer?.cancel();
    _relockTimer?.cancel();
    super.dispose();
  }
}
