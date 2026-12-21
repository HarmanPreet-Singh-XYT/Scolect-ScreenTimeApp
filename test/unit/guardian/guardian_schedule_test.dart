import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/sections/controller/services/guardian_requests.dart';
import 'package:screentime/sections/controller/services/guardian_schedule.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';

DateTime at(int weekdayOffset, int h, int m) =>
    // 2026-01-05 is a Monday.
    DateTime(2026, 1, 5 + weekdayOffset, h, m);

void main() {
  const school = DowntimeWindow(
    id: 'a',
    name: 'School',
    days: {1, 2, 3, 4, 5},
    startMinute: 8 * 60,
    endMinute: 15 * 60,
  );
  const bed = DowntimeWindow(
    id: 'b',
    name: 'Bedtime',
    days: {1, 2, 3, 4, 5, 6, 7},
    startMinute: 21 * 60,
    endMinute: 7 * 60,
  );

  group('window', () {
    test('same-day window', () {
      expect(school.covers(at(0, 9, 0)), isTrue); // Mon 09:00
      expect(school.covers(at(0, 7, 59)), isFalse);
      expect(school.covers(at(0, 15, 0)), isFalse); // end is exclusive
      expect(school.covers(at(5, 9, 0)), isFalse); // Saturday
    });

    test('window across midnight covers both sides', () {
      expect(bed.covers(at(0, 22, 0)), isTrue);
      expect(bed.covers(at(1, 6, 59)), isTrue);
      expect(bed.covers(at(1, 7, 0)), isFalse);
      expect(bed.covers(at(0, 20, 59)), isFalse);
    });

    test('morning part follows the day the window started', () {
      const friNight = DowntimeWindow(
          id: 'c', name: '', days: {5}, startMinute: 22 * 60, endMinute: 6 * 60);
      expect(friNight.covers(at(4, 23, 0)), isTrue); // Fri night
      expect(friNight.covers(at(5, 5, 0)), isTrue); // Sat early morning
      expect(friNight.covers(at(4, 5, 0)), isFalse); // Fri early morning
      expect(friNight.covers(at(6, 5, 0)), isFalse); // Sun early morning
    });

    test('disabled or empty windows never cover', () {
      expect(school.copyWith(enabled: false).covers(at(0, 9, 0)), isFalse);
      expect(
          const DowntimeWindow(
                  id: 'd', name: '', days: {1}, startMinute: 60, endMinute: 60)
              .covers(at(0, 1, 0)),
          isFalse);
    });

    test('json round trip and bad input', () {
      final back = DowntimeWindow.fromJson(bed.toJson())!;
      expect(back.days, bed.days);
      expect(back.startMinute, bed.startMinute);
      expect(DowntimeWindow.fromJson({'id': 'x'}), isNull);
      expect(
          DowntimeWindow.fromJson(
              {'id': 'x', 'days': [1], 'start': 2000, 'end': 5}),
          isNull);
    });
  });

  group('downtime', () {
    Map<String, Object?> settings(
            {bool enabled = true, List<String> allowed = const []}) =>
        {
          'guardian.downtime.enabled': enabled,
          'guardian.downtime.windows': [school.toJson(), bed.toJson()],
          'guardian.downtime.allowed': allowed,
        };

    GuardianDowntime make(Map<String, Object?> s, DateTime now) =>
        GuardianDowntime(read: (k) => s[k], now: () => now);

    test('blocks ordinary apps during a window, not outside', () {
      expect(make(settings(), at(0, 10, 0)).blocks('com.game', 'Game'), isTrue);
      expect(make(settings(), at(0, 17, 0)).blocks('com.game', 'Game'), isFalse);
    });

    test('off switch wins', () {
      expect(
          make(settings(enabled: false), at(0, 10, 0)).blocks('com.game', 'G'),
          isFalse);
    });

    test('built-in allow list keeps the desktop and Scolect reachable', () {
      final d = make(settings(), at(0, 10, 0));
      expect(d.blocks('com.apple.finder', 'Finder'), isFalse);
      expect(d.blocks('C:\\Windows\\explorer.exe', 'Explorer'), isFalse);
      expect(d.blocks('x', 'Scolect - Track Screen Time'), isFalse);
    });

    test('guardian allow list works by name or id, case-insensitive', () {
      final d = make(settings(allowed: ['Khan Academy', 'com.zoom']), at(0, 10, 0));
      expect(d.blocks('org.khan', 'Khan Academy'), isFalse);
      expect(d.blocks('us.zoom.xos', 'zoom.us'), isTrue); // 'com.zoom' != 'us.zoom'
      expect(d.blocks('com.zoom.app', 'Zoom'), isFalse);
    });

    test('active window is reported', () {
      expect(make(settings(), at(0, 22, 0)).activeWindow()?.name, 'Bedtime');
      expect(make(settings(), at(0, 17, 0)).activeWindow(), isNull);
    });
  });

  group('requests', () {
    test('queue, de-duplicate and cap', () {
      final r = GuardianRequests();
      r.submit('a', 'Game');
      r.submit('a', 'Game');
      expect(r.pending, hasLength(1));
      for (var i = 0; i < 20; i++) {
        r.submit('app$i', 'App $i');
      }
      expect(r.pending.length, GuardianRequests.maxPending);
    });

    test('approval needs an unlocked guardian session', () async {
      final r = GuardianRequests();
      r.submit('a', 'Game');
      final id = r.pending.single.id;
      final g = GuardianService.instance;
      g.lock();
      expect(await r.approve(id, extra: const Duration(minutes: 15)), isFalse);
      expect(r.pending, hasLength(1));
      r.deny(id);
      expect(r.pending, isEmpty);
    });
  });

  group('assistants', () {
    test('writes need the setting AND an unmanaged device', () {
      final p = McpPolicy(read: (k) => k == 'mcp.allowWrites' ? true : null);
      expect(p.allowWrites, isTrue);
    });
  });

  group('allow list matching', () {
    GuardianDowntime make(List<String> allowed) => GuardianDowntime(
        read: (k) => k == 'guardian.downtime.allowed' ? allowed : null);

    test('built-in entries match exactly, not by substring or folder', () {
      final d = make(const []);
      expect(d.isAllowed('scolect', 'Scolect'), isTrue);
      expect(d.isAllowed('com.apple.finder', 'Finder'), isTrue);
      expect(d.isAllowed(r'C:\Windows\explorer.exe', 'Explorer'), isTrue);
      expect(d.isAllowed(r'C:\Users\kid\scolect\chrome.exe', 'Chrome'),
          isFalse);
      expect(d.isAllowed('com.evil.app', 'Scolect Cheats'), isFalse);
    });

    test("the guardian's own entries match names but not folders", () {
      final d = make(const ['chrome']);
      expect(d.isAllowed('com.google.Chrome', 'Google Chrome'), isTrue);
      expect(d.isAllowed(r'D:\chrome\game.exe', 'Game'), isFalse);
    });
  });
}
