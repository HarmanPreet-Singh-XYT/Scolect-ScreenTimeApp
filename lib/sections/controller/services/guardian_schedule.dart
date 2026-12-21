import 'package:flutter/foundation.dart';

import '../../../utils/app_profile.dart';
import '../settings_data_controller.dart';
import 'guardian_service.dart';

/// A recurring "downtime" window, e.g. weekdays 21:00-07:00.
class DowntimeWindow {
  const DowntimeWindow({
    required this.id,
    required this.name,
    required this.days,
    required this.startMinute,
    required this.endMinute,
    this.enabled = true,
  });

  final String id;
  final String name;

  /// [DateTime.weekday] values: 1 = Monday … 7 = Sunday.
  final Set<int> days;

  /// Minutes after midnight, 0-1439. When [endMinute] is before
  /// [startMinute] the window runs past midnight into the next day.
  final int startMinute;
  final int endMinute;
  final bool enabled;

  bool covers(DateTime t) {
    if (!enabled || startMinute == endMinute) return false;
    final minute = t.hour * 60 + t.minute;
    final today = t.weekday;
    final yesterday = today == 1 ? 7 : today - 1;
    if (startMinute < endMinute) {
      return days.contains(today) && minute >= startMinute && minute < endMinute;
    }
    // Crosses midnight: the evening part belongs to today, the morning part
    // to the window that started yesterday.
    return (days.contains(today) && minute >= startMinute) ||
        (days.contains(yesterday) && minute < endMinute);
  }

  DowntimeWindow copyWith({
    String? name,
    Set<int>? days,
    int? startMinute,
    int? endMinute,
    bool? enabled,
  }) =>
      DowntimeWindow(
        id: id,
        name: name ?? this.name,
        days: days ?? this.days,
        startMinute: startMinute ?? this.startMinute,
        endMinute: endMinute ?? this.endMinute,
        enabled: enabled ?? this.enabled,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'days': (days.toList()..sort()),
        'start': startMinute,
        'end': endMinute,
        'enabled': enabled,
      };

  static DowntimeWindow? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'], name = raw['name'], days = raw['days'];
    final start = raw['start'], end = raw['end'];
    if (id is! String || days is! List || start is! num || end is! num) {
      return null;
    }
    final set = {
      for (final d in days)
        if (d is num && d >= 1 && d <= 7) d.toInt(),
    };
    final s = start.toInt(), e = end.toInt();
    if (s < 0 || s > 1439 || e < 0 || e > 1439) return null;
    return DowntimeWindow(
      id: id,
      name: name is String ? name : '',
      days: set,
      startMinute: s,
      endMinute: e,
      enabled: raw['enabled'] != false,
    );
  }
}

/// Downtime schedule: while a window is active every app except the allowed
/// ones is blocked on a managed device.
class GuardianDowntime extends ChangeNotifier {
  GuardianDowntime({Object? Function(String key)? read, DateTime Function()? now})
      : _read = read,
        _now = now ?? DateTime.now;

  static final GuardianDowntime instance = GuardianDowntime();

  static const String _enabledKey = 'guardian.downtime.enabled';
  static const String _windowsKey = 'guardian.downtime.windows';
  static const String _allowedKey = 'guardian.downtime.allowed';

  /// Always allowed, so downtime can never lock the child out of the desktop
  /// itself or of Scolect's own request screen.
  static const List<String> builtinAllowed = [
    'scolect',
    // macOS desktop, lock screen and menu-bar surfaces.
    'com.apple.finder',
    'loginwindow',
    'com.apple.dock',
    'com.apple.controlcenter',
    'com.apple.notificationcenterui',
    'com.apple.systemuiserver',
    'com.apple.screensaver',
    // Windows shell, lock screen and sign-in surfaces.
    'explorer.exe',
    'lockapp',
    'logonui',
    'searchhost',
    'shellexperiencehost',
    'startmenuexperiencehost',
    'applicationframehost',
  ];

  final Object? Function(String key)? _read;
  final DateTime Function() _now;

  Object? _get(String key) {
    final r = _read;
    if (r != null) return r(key);
    try {
      return SettingsManager().getSetting(key);
    } catch (_) {
      return null;
    }
  }

  bool get enabled => _get(_enabledKey) == true;

  List<DowntimeWindow> get windows {
    final raw = _get(_windowsKey);
    if (raw is! List) return const [];
    return [
      for (final w in raw)
        if (DowntimeWindow.fromJson(w) case final win?) win,
    ];
  }

  List<String> get allowed {
    final raw = _get(_allowedKey);
    return raw is List ? raw.whereType<String>().toList() : const [];
  }

  /// Whether downtime is in force at [at] (default: now, corrected for any
  /// clock rollback).
  bool isActive([DateTime? at]) {
    if (!enabled) return false;
    final t = at ?? GuardianService.instance.adjust(_now());
    return windows.any((w) => w.covers(t));
  }

  /// The active window, for the overlay message.
  DowntimeWindow? activeWindow([DateTime? at]) {
    if (!enabled) return null;
    final t = at ?? GuardianService.instance.adjust(_now());
    for (final w in windows) {
      if (w.covers(t)) return w;
    }
    return null;
  }

  static String _baseName(String id) {
    final cut = id.lastIndexOf(RegExp(r'[\\/]'));
    return cut < 0 ? id : id.substring(cut + 1);
  }

  static String _stripExt(String n) =>
      n.replaceFirst(RegExp(r'\.(exe|app)$'), '');

  /// Built-in entries must match the app exactly (id, file name or name).
  /// A substring match would let a copied program in a folder or with a name
  /// containing "scolect" slip through downtime. The guardian's own entries
  /// are looser (they may type "chrome" for "Google Chrome") but still only
  /// look at the file and display names, never at the folder path.
  bool isAllowed(String appId, String displayName) {
    final id = appId.toLowerCase();
    final file = _baseName(id);
    final name = displayName.toLowerCase().trim();
    final exact = {id, file, _stripExt(file), name};
    // Scolect's own window title is "Scolect - Track Screen Time".
    if (name == 'scolect' || name.startsWith('scolect - ')) return true;
    // The development build must not be able to block itself.
    if (kDevBuild && id == 'com.harmanita.scolect.dev') return true;
    for (final b in builtinAllowed) {
      if (exact.contains(b) || exact.contains(_stripExt(b))) return true;
    }
    for (final a in allowed) {
      final needle = a.trim().toLowerCase();
      if (needle.isEmpty) continue;
      if (exact.contains(needle) ||
          file.contains(needle) ||
          name.contains(needle)) {
        return true;
      }
    }
    return false;
  }

  /// Whether [appId] must be blocked right now.
  bool blocks(String appId, String displayName) =>
      isActive() && !isAllowed(appId, displayName);

  // ── Guardian edits (SettingsManager enforces the unlock) ────────────────

  void setEnabled(bool value) {
    SettingsManager().updateSetting(_enabledKey, value);
    notifyListeners();
  }

  void saveWindows(List<DowntimeWindow> list) {
    SettingsManager().updateSetting(_windowsKey, [for (final w in list) w.toJson()]);
    notifyListeners();
  }

  void saveAllowed(List<String> list) {
    SettingsManager().updateSetting(_allowedKey, list);
    notifyListeners();
  }
}
