// The guardian gate against the real stores: a locked, managed device must
// refuse every route that would loosen a rule, and let tightening through.
//
// Desktop init only works on macOS/Windows, so this is skipped elsewhere.

// ignore_for_file: depend_on_referenced_packages

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/data_controllers/alerts_limits_data_controller.dart';
import 'package:screentime/sections/controller/services/data_export_services.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePathProvider extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  _FakePathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => '$root/docs';

  @override
  Future<String?> getApplicationSupportPath() async => '$root/support';
}

final _desktop = Platform.isMacOS || Platform.isWindows;

void main() {
  late Directory root;
  final g = GuardianService.instance;
  final store = AppDataStore();

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    root = await Directory.systemTemp.createTemp('guardian_enforcement');
    PathProviderPlatform.instance = _FakePathProvider(root.path);
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    SettingsManager().activateGuardianGate();
    if (!_desktop) return;
    expect(await store.init(), isTrue);
    await store.updateAppMetadata('app.game',
        category: 'Games',
        dailyLimit: const Duration(minutes: 60),
        limitStatus: true);
  });

  tearDown(() async {
    g.unlock('4821');
    g.disable();
    if (_desktop) await store.resetForTesting();
    await root.delete(recursive: true);
  });

  Duration limit() => store.getAppMetadata('app.game')!.dailyLimit;

  group('per-app metadata', () {
    test('locked: cannot raise, remove or disable a limit', () async {
      g.enable('4821');
      g.lock();
      expect(
          await store.updateAppMetadata('app.game',
              dailyLimit: const Duration(hours: 5)),
          isFalse);
      expect(
          await store.updateAppMetadata('app.game', dailyLimit: Duration.zero),
          isFalse);
      expect(await store.updateAppMetadata('app.game', limitStatus: false),
          isFalse);
      expect(limit(), const Duration(minutes: 60));
      expect(store.getAppMetadata('app.game')!.limitStatus, isTrue);
    });

    test('locked: cannot hide, untrack or mark private', () async {
      g.enable('4821');
      g.lock();
      expect(await store.updateAppMetadata('app.game', isVisible: false),
          isFalse);
      expect(await store.updateAppMetadata('app.game', isTracking: false),
          isFalse);
      expect(await store.updateAppMetadata('app.game', isPrivate: true),
          isFalse);
      final m = store.getAppMetadata('app.game')!;
      expect(m.isVisible, isTrue);
      expect(m.isTracking, isTrue);
      expect(m.isPrivate, isFalse);
    });

    test('locked: tightening and the tracker\'s own updates still work',
        () async {
      g.enable('4821');
      g.lock();
      expect(
          await store.updateAppMetadata('app.game',
              dailyLimit: const Duration(minutes: 30)),
          isTrue);
      expect(limit(), const Duration(minutes: 30));
      expect(await store.updateAppMetadata('app.game', displayName: 'Game'),
          isTrue);
      expect(
          await store.updateAppMetadata('app.new', category: 'Games'), isTrue);
    });

    test('unlocked guardian can loosen', () async {
      g.enable('4821');
      expect(
          await store.updateAppMetadata('app.game',
              dailyLimit: const Duration(hours: 2)),
          isTrue);
      expect(limit(), const Duration(hours: 2));
    });

    test('not managed: nothing changes', () async {
      expect(
          await store.updateAppMetadata('app.game', limitStatus: false), isTrue);
    });
  });

  group('settings', () {
    test('locked: blocking, tracking and assistant settings do not change', () {
      SettingsManager().updateSetting('limitsAlerts.blockingBehavior', 'hard');
      g.enable('4821');
      g.lock();
      final s = SettingsManager();
      s.updateSetting('limitsAlerts.blockingBehavior', 'none');
      s.updateSetting('tracking.resetHour', 5);
      s.updateSetting('tracking.idleTimeout', 99999);
      s.updateSetting('mcp.allowWrites', true);
      s.updateSetting('ai.allowWrites', true);
      s.updateSetting('guardian.enabled', false);
      s.updateSetting('guardian.pinHash', '');
      expect(s.getSetting('limitsAlerts.blockingBehavior'), 'hard');
      expect(s.getSetting('tracking.resetHour'), 0);
      expect(s.getSetting('mcp.allowWrites'), false);
      expect(g.isManaged, isTrue);
    });

    test('locked: everyday settings still change', () {
      g.enable('4821');
      g.lock();
      SettingsManager().updateSetting('focusModeSettings.workDuration', 30.0);
      expect(SettingsManager().getSetting('focusModeSettings.workDuration'),
          30.0);
    });

    test('unlocked: guardian changes stick and stay sealed', () {
      g.enable('4821');
      SettingsManager().updateSetting('limitsAlerts.blockingBehavior', 'soft');
      g.lock();
      expect(g.verifyAndRestore(), isFalse);
      expect(SettingsManager().getSetting('limitsAlerts.blockingBehavior'),
          'soft');
    });

    test('settings edited while the app was closed are put back', () {
      SettingsManager().updateSetting('limitsAlerts.blockingBehavior', 'hard');
      g.enable('4821');
      g.lock();
      SettingsManager()
          .updateSettingUnguarded('limitsAlerts.blockingBehavior', 'none');
      expect(g.verifyAndRestore(), isTrue);
      expect(SettingsManager().getSetting('limitsAlerts.blockingBehavior'),
          'hard');
    });
  });

  group('data routes', () {
    test('locked: clear all data and backup restore are refused', () async {
      g.enable('4821');
      g.lock();
      expect(await store.clearAllData(), isFalse);
      final r = await DataExportService(store).importData(filePath: '/nope');
      expect(r.success, isFalse);
      expect(r.error ?? '', contains('Guardian'));
      expect(g.tamperLog.map((e) => e.detail),
          containsAll(['clear_all_data', 'import_backup']));
    });
  });

  group('assistants', () {
    test('writes are impossible on a managed device, whatever the settings',
        () {
      final p = McpPolicy(read: (k) {
        if (k == 'mcp.allowWrites' || k == 'mcp.enabled') return true;
        return null;
      });
      expect(p.allowWrites, isTrue);
      g.enable('4821');
      expect(p.allowWrites, isFalse);
      g.lock();
      expect(p.allowWrites, isFalse);
    });
  });

  group('overall limit', () {
    test('locked: cannot raise or switch off, can lower, and it persists', () {
      final c = ScreenTimeDataController();
      c.updateOverallLimit(const Duration(hours: 2), true);
      g.enable('4821');
      g.lock();

      c.updateOverallLimit(const Duration(hours: 5), true);
      expect(c.overallLimit, const Duration(hours: 2));
      c.updateOverallLimit(Duration.zero, false);
      expect(c.overallLimitEnabled, isTrue);

      c.updateOverallLimit(const Duration(hours: 1), true);
      expect(c.overallLimit, const Duration(hours: 1));
      expect(SettingsManager().getSetting('limitsAlerts.overallLimit.hours'), 1);
      // The tighter value is part of the approved policy, not "tampering".
      expect(g.verifyAndRestore(), isFalse);
      expect(c.overallLimit, const Duration(hours: 1));
    });
  });
}
