import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';

void main() {
  late MemoryGuardianStorage store;
  late DateTime clock;
  late Map<String, Object?> settings;
  late GuardianService g;

  GuardianService make() => GuardianService(
        storage: store,
        now: () => clock,
        iterations: 50,
        settingReader: (k) => settings[k],
        settingWriter: (k, v) => settings[k] = v,
      );

  setUp(() {
    store = MemoryGuardianStorage();
    clock = DateTime.utc(2026, 1, 5, 12);
    settings = {
      'limitsAlerts': {'blockingBehavior': 'hard'},
      'categoryLimits': <Object?>[],
      'categoryRules': <Object?>[],
      'privacyFilters': <Object?>[],
      'trackWindowTitles': false,
      'tracking.idleDetection': true,
      'tracking.idleTimeout': 300,
      'tracking.pauseOnWindowBlur': false,
      'tracking.resetHour': 0,
    };
    g = make();
  });

  tearDown(() => g.dispose());

  group('PIN', () {
    test('not managed until enabled; everything is allowed', () {
      expect(g.isManaged, isFalse);
      expect(g.allowsLoosening, isTrue);
      expect(g.permitSettingChange('limitsAlerts.blockingBehavior'), isTrue);
    });

    test('rejects a short PIN', () {
      expect(g.enable('12'), isNull);
      expect(g.isManaged, isFalse);
    });

    test('enable returns a recovery code and unlocks the first session', () {
      final code = g.enable('4821');
      expect(code, isNotNull);
      expect(code, matches(RegExp(r'^[A-Z2-9]{4}(-[A-Z2-9]{4}){3}$')));
      expect(g.isManaged, isTrue);
      expect(g.isUnlocked, isTrue);
    });

    test('PIN is stored hashed, not in clear', () {
      g.enable('4821');
      expect(store.data.values.whereType<String>().any((v) => v.contains('4821')),
          isFalse);
    });

    test('wrong PIN is refused and logged; right PIN unlocks', () {
      g.enable('4821');
      g.lock();
      expect(g.unlock('0000'), GuardianResult.wrong);
      expect(g.isUnlocked, isFalse);
      expect(g.unlock('4821'), GuardianResult.ok);
      expect(g.isUnlocked, isTrue);
      expect(g.tamperLog.where((e) => e.kind == 'wrong_pin'), hasLength(1));
    });

    test('five wrong PINs lock out, even the right one', () {
      g.enable('4821');
      g.lock();
      for (var i = 0; i < 4; i++) {
        expect(g.unlock('1111'), GuardianResult.wrong);
      }
      expect(g.unlock('1111'), GuardianResult.lockedOut);
      expect(g.unlock('4821'), GuardianResult.lockedOut);
      clock = clock.add(const Duration(minutes: 2));
      expect(g.unlock('4821'), GuardianResult.ok);
    });

    test('lockout grows with more failures', () {
      g.enable('4821');
      g.lock();
      for (var i = 0; i < 5; i++) {
        g.unlock('1111');
      }
      clock = clock.add(const Duration(minutes: 2));
      expect(g.unlock('1111'), GuardianResult.lockedOut);
      clock = clock.add(const Duration(minutes: 1));
      expect(g.unlock('4821'), GuardianResult.lockedOut);
    });

    test('session expires', () {
      g.enable('4821');
      expect(g.isUnlocked, isTrue);
      clock = clock.add(const Duration(minutes: 6));
      expect(g.isUnlocked, isFalse);
    });

    test('changePin needs the old PIN', () {
      g.enable('4821');
      expect(g.changePin('9999', '5555'), isFalse);
      expect(g.changePin('4821', '5555'), isTrue);
      g.lock();
      expect(g.unlock('4821'), GuardianResult.wrong);
      expect(g.unlock('5555'), GuardianResult.ok);
    });

    test('disable needs an unlocked session', () {
      g.enable('4821');
      g.lock();
      expect(g.disable(), isFalse);
      expect(g.isManaged, isTrue);
      g.unlock('4821');
      expect(g.disable(), isTrue);
      expect(g.isManaged, isFalse);
    });

    test('re-enabling over a managed device needs an unlocked session', () {
      g.enable('4821');
      g.lock();
      expect(g.enable('7777'), isNull);
      g.unlock('4821');
      expect(g.enable('7777'), isNotNull);
    });

    test('recovery code sets a new PIN once, and is replaced', () {
      final code = g.enable('4821')!;
      g.lock();
      expect(g.recover('WRONG-CODE', '5555'), isNull);
      final fresh = g.recover(code.toLowerCase(), '5555');
      expect(fresh, isNotNull);
      expect(fresh, isNot(code));
      expect(g.unlock('5555'), GuardianResult.ok);
      expect(g.recover(code, '6666'), isNull);
    });
  });

  group('gate', () {
    test('protects limits, tracking, assistants, guardian keys', () {
      for (final k in [
        'limitsAlerts.blockingBehavior',
        'limitsAlerts.overallLimit.enabled',
        'tracking.resetHour',
        'tracking.idleTimeout',
        'categoryRules',
        'categoryLimits',
        'privacyFilters',
        'trackWindowTitles',
        'launchAtStartup',
        'mcp.allowWrites',
        'mcp.tools',
        'ai.allowWrites',
        'ai.tools',
        'privacy.includePrivateInTotals',
        'guardian.pinHash',
        'guardian.downtime.enabled',
      ]) {
        expect(GuardianService.protectsSetting(k), isTrue, reason: k);
      }
    });

    test('leaves everyday settings alone', () {
      for (final k in [
        'theme.selected',
        'language.selected',
        'focusModeSettings.workDuration',
        'ai.memory',
        'ai.activeModel',
        'notifications.enabled',
        'dailyDigest.enabled',
      ]) {
        expect(GuardianService.protectsSetting(k), isFalse, reason: k);
      }
    });

    test('a managed, locked device refuses protected changes and logs them',
        () async {
      g.enable('4821');
      g.lock();
      var ticks = 0;
      g.denialTick.addListener(() => ticks++);
      expect(g.permitSettingChange('limitsAlerts.blockingBehavior'), isFalse);
      expect(g.permitSettingChange('theme.selected'), isTrue);
      // Listeners are told on a microtask (a refusal can come from a build).
      expect(ticks, 0);
      await Future<void>.delayed(Duration.zero);
      expect(ticks, 1);
      expect(g.tamperLog.any((e) => e.kind == 'blocked_change'), isTrue);
    });

    test('repeated attempts do not flood the log', () {
      g.enable('4821');
      g.lock();
      for (var i = 0; i < 10; i++) {
        g.permitSettingChange('tracking.resetHour');
      }
      expect(g.tamperLog.where((e) => e.kind == 'blocked_change'), hasLength(1));
    });

    test('an unlocked guardian may change things', () {
      g.enable('4821');
      expect(g.permitSettingChange('limitsAlerts.blockingBehavior'), isTrue);
      expect(g.check('import_backup'), isTrue);
    });

    test('check refuses loosening paths while locked', () {
      g.enable('4821');
      g.lock();
      expect(g.check('import_backup'), isFalse);
      expect(g.check('clear_all_data'), isFalse);
    });

    test('tamper log is capped and only a guardian may clear it', () {
      g.enable('4821');
      for (var i = 0; i < 250; i++) {
        g.logTamper('x', '$i');
      }
      expect(g.tamperLog.length, GuardianService.maxTamperEntries);
      g.lock();
      expect(g.clearTamperLog(), isFalse);
      g.unlock('4821');
      expect(g.clearTamperLog(), isTrue);
      expect(g.tamperLog, isEmpty);
    });
  });

  group('clock', () {
    test('a rollback is logged and corrected', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(hours: 1));
      g.tick();
      clock = clock.subtract(const Duration(hours: 3)); // 3h behind last seen
      g.tick();
      expect(g.tamperLog.any((e) => e.kind == 'clock_back'), isTrue);
      expect(g.clockOffsetMs, closeTo(3 * 3600 * 1000, 1000));
      final shifted = g.adjust(clock);
      expect(shifted.difference(clock).inMinutes, 180);
    });

    test('small backward steps (clock sync) are tolerated', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(minutes: 10));
      g.tick();
      clock = clock.subtract(const Duration(seconds: 30));
      g.tick();
      expect(g.clockOffsetMs, 0);
      expect(g.tamperLog.any((e) => e.kind == 'clock_back'), isFalse);
    });

    test('rollback made while the app was closed is caught at next start', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(minutes: 5));
      g.tick(); // persists lastSeen (>= 60s apart)
      final g2 = make();
      clock = clock.subtract(const Duration(hours: 5));
      g2.tick();
      expect(g2.clockOffsetMs, greaterThan(4 * 3600 * 1000));
      g2.dispose();
    });

    test('adjust is a no-op when not managed', () {
      expect(g.adjust(clock), clock);
    });

    test('only a guardian may reset the correction', () {
      g.enable('4821');
      g.tick();
      clock = clock.subtract(const Duration(hours: 1));
      g.tick();
      g.lock();
      expect(g.resetClockCorrection(), isFalse);
      g.unlock('4821');
      expect(g.resetClockCorrection(), isTrue);
      expect(g.clockOffsetMs, 0);
    });
  });

  group('snapshot', () {
    test('settings edited behind the app are restored and logged', () {
      g.enable('4821');
      g.lock();
      (settings['limitsAlerts'] as Map)['blockingBehavior'] = 'none';
      settings['tracking.idleTimeout'] = 99999;
      expect(g.verifyAndRestore(), isTrue);
      expect(g.tamperLog.any((e) => e.kind == 'policy_edited'), isTrue);
      expect((settings['limitsAlerts'] as Map)['blockingBehavior'], 'hard');
      expect(settings['tracking.idleTimeout'], 300);
    });

    test('untouched settings pass quietly', () {
      g.enable('4821');
      expect(g.verifyAndRestore(), isFalse);
    });

    test('a forged snapshot is noticed', () {
      g.enable('4821');
      final snap = Map<String, Object?>.from(store.data['snapshot'] as Map);
      snap['data'] = '{"limitsAlerts":{"blockingBehavior":"none"}}';
      store.data['snapshot'] = snap;
      expect(g.verifyAndRestore(), isTrue);
      expect(g.tamperLog.any((e) => e.detail == 'snapshot'), isTrue);
    });

    test('the guardian\'s own changes re-seal the policy', () {
      g.enable('4821');
      (settings['limitsAlerts'] as Map)['blockingBehavior'] = 'soft';
      g.onSettingChanged('limitsAlerts.blockingBehavior');
      g.lock();
      expect(g.verifyAndRestore(), isFalse);
      expect((settings['limitsAlerts'] as Map)['blockingBehavior'], 'soft');
    });
  });

  group('audit regressions', () {
    test('adjust leaves old dates alone and shifts moments near now', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(hours: 1));
      g.tick();
      clock = clock.subtract(const Duration(hours: 3));
      g.tick();
      expect(g.clockOffsetMs, greaterThan(0));
      final old = clock.subtract(const Duration(days: 20));
      expect(g.adjust(old), old);
      expect(g.adjust(clock), isNot(clock));
    });

    test('a forward jump that undoes the rollback cancels the correction', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(hours: 1));
      g.tick();
      clock = clock.subtract(const Duration(hours: 3));
      g.tick();
      final off = g.clockOffsetMs;
      expect(off, greaterThan(0));
      clock = clock.add(Duration(milliseconds: off));
      g.tick();
      expect(g.clockOffsetMs, 0);
      expect(g.tamperLog.any((e) => e.kind == 'clock_restored'), isTrue);
    });

    test('disabling forgets the clock correction', () {
      g.enable('4821');
      g.tick();
      clock = clock.add(const Duration(hours: 1));
      g.tick();
      clock = clock.subtract(const Duration(hours: 2));
      g.tick();
      expect(g.clockOffsetMs, greaterThan(0));
      expect(g.disable(), isTrue);
      expect(g.clockOffsetMs, 0);
    });

    test('lockoutMinutesLeft counts down and recover reports the lockout', () {
      g.enable('4821');
      g.lock();
      for (var i = 0; i < GuardianService.maxFailsBeforeLockout; i++) {
        g.unlock('0000');
      }
      expect(g.lockoutMinutesLeft, 1);
      expect(g.recover('AAAA-AAAA-AAAA-AAAA', '5555'), isNull);
      clock = clock.add(const Duration(minutes: 2));
      expect(g.lockoutMinutesLeft, 0);
    });

    test('denials from a background writer are quiet and rate limited',
        () async {
      g.enable('4821');
      g.lock();
      var ticks = 0;
      g.denialTick.addListener(() => ticks++);
      await GuardianService.runQuiet(() async {
        for (var i = 0; i < 20; i++) {
          expect(g.permitSettingChange('limitsAlerts.x$i'), isFalse);
        }
      });
      await Future<void>.delayed(Duration.zero);
      expect(ticks, 0, reason: 'no PIN prompt for a background writer');
      final blocked =
          g.tamperLog.where((e) => e.kind == 'blocked_change').toList();
      expect(blocked.length, 1);
      expect(blocked.single.detail.endsWith('(sync)'), isTrue);
    });
  });
}
