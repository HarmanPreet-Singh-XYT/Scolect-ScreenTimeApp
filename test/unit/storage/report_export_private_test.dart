// What goes into an exported report when some apps are private: nothing about
// them unless it is asked for *and* Private Mode is unlocked.

// ignore_for_file: depend_on_referenced_packages

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/data_controllers/reports_controller.dart';
import 'package:screentime/sections/controller/services/data_export_services.dart';
import 'package:screentime/sections/controller/services/private_mode_service.dart';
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
  late UsageAnalyticsController controller;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    root = await Directory.systemTemp.createTemp('report_export_test');
    PathProviderPlatform.instance = _FakePathProvider(root.path);
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    if (!_desktop) return;

    final store = AppDataStore();
    expect(await store.init(), isTrue);
    final today = SettingsManager().getLogicalDate(DateTime.now());
    for (final (app, minutes, private) in [
      ('public.app', 30, false),
      ('secret.app', 90, true),
    ]) {
      await store.updateAppMetadata(app,
          category: private ? 'Secret' : 'Work',
          isProductive: true,
          isPrivate: private);
      final start = today.add(const Duration(hours: 9));
      await store.recordAppUsage(app, today, Duration(minutes: minutes), 1, [
        TimeRange(
            startTime: start, endTime: start.add(Duration(minutes: minutes))),
      ]);
    }

    await PrivateModeController().setPassword('pw');
    controller = UsageAnalyticsController();
    // "Include private items in totals" is on by default, so the on-screen
    // summary does carry the private app.
    await controller.getSpecificDayAnalytics(today);
  });

  tearDown(() async {
    PrivateModeController().lock();
    await AppDataStore().resetForTesting();
    await root.delete(recursive: true);
  });

  void expectPublicOnly(AnalyticsSummary s) {
    expect(s.appUsageDetails.map((a) => a.appId), ['public.app']);
    expect(s.totalScreenTime, const Duration(minutes: 30));
    expect(s.productiveTime, const Duration(minutes: 30));
    expect(s.dailyScreenTimeData.single.screenTime, const Duration(minutes: 30));
    expect(s.mostUsedApp, isNot(contains('secret')));
    expect(s.categoryBreakdown.keys, ['Work']);
  }

  test('private items are left out by default', () async {
    expectPublicOnly(
        (await controller.getSummaryForExport(includePrivate: false))!);
  }, skip: !_desktop);

  test('asking for private items while locked does not get them', () async {
    expectPublicOnly(
        (await controller.getSummaryForExport(includePrivate: true))!);
    expectPublicOnly((await controller.getSummaryForExport(
        includePrivate: true, privateOnly: true))!);
  }, skip: !_desktop);

  test('unlocked, they are included when asked for', () async {
    expect(PrivateModeController().unlock('pw'), isTrue);

    final all =
        (await controller.getSummaryForExport(includePrivate: true))!;
    expect(all.appUsageDetails.map((a) => a.appId),
        ['secret.app', 'public.app']);
    expect(all.totalScreenTime, const Duration(minutes: 120));

    final only = (await controller.getSummaryForExport(
        includePrivate: true, privateOnly: true))!;
    expect(only.appUsageDetails.map((a) => a.appId), ['secret.app']);

    // Unlocked is not the same as asked for.
    expectPublicOnly(
        (await controller.getSummaryForExport(includePrivate: false))!);
  }, skip: !_desktop);

  test('a backup keeps the private flag through a restore', () async {
    final store = AppDataStore();
    final service = DataExportService(store);
    final backup = await service.exportData();
    expect(backup.success, isTrue);

    await store.updateAppMetadata('secret.app', isPrivate: false);
    final restored = await service.importData(filePath: backup.filePath);

    expect(restored.success, isTrue);
    expect(store.getAppMetadata('secret.app')!.isPrivate, isTrue);
    expect(store.getAppMetadata('public.app')!.isPrivate, isFalse);
  }, skip: !_desktop);
}
