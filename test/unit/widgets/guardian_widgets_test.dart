// Widget tests for the parental-controls settings card and PIN prompts.

// ignore_for_file: depend_on_referenced_packages

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/UI sections/Guardian/guardian_dialogs.dart';
import 'package:screentime/sections/controller/services/guardian_requests.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/widgets/Settings/guardian_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Widget child) => FluentApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: ScaffoldPage(content: SingleChildScrollView(child: child)),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final g = GuardianService.instance;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    SettingsManager().activateGuardianGate();
    GuardianRequests.instance.clear();
  });

  tearDown(() {
    g.unlock('4821');
    g.disable();
  });

  testWidgets('set up parental controls from the settings card',
      (tester) async {
    addTearDown(g.lock);
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(const GuardianSection()));
    await tester.pumpAndSettle();
    expect(find.text('Off'), findsOneWidget);

    await tester.tap(find.text('Set up'));
    await tester.pumpAndSettle();

    final boxes = find.byType(TextBox);
    expect(boxes, findsNWidgets(2));
    await tester.enterText(boxes.at(0), '4821');
    await tester.enterText(boxes.at(1), '1111');
    await tester.tap(find.text('Set up').last);
    await tester.pumpAndSettle();
    expect(find.text('The two PINs do not match.'), findsOneWidget);

    await tester.enterText(boxes.at(1), '4821');
    await tester.tap(find.text('Set up').last);
    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
    await tester.pumpAndSettle();

    // Recovery code is shown once and must be acknowledged.
    expect(find.text('Save your recovery code'), findsOneWidget);
    final done = find.widgetWithText(FilledButton, 'Done');
    expect(tester.widget<FilledButton>(done).onPressed, isNull);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    await tester.tap(done);
    await tester.pumpAndSettle();

    expect(g.isManaged, isTrue);
    expect(find.text('On, unlocked'), findsOneWidget);
    // Blocking was switched from "none" so limits are enforced.
    expect(SettingsManager().getSetting('limitsAlerts.blockingBehavior'), 'hard');
  });

  testWidgets('PIN prompt refuses a wrong PIN and accepts the right one',
      (tester) async {
    addTearDown(g.lock);
    g.enable('4821');
    g.lock();
    late BuildContext ctx;
    await tester.pumpWidget(_app(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    })));
    await tester.pumpAndSettle();

    bool? result;
    // ignore: unawaited_futures
    GuardianPinDialog.ensureUnlocked(ctx).then((v) => result = v);
    await tester.pumpAndSettle();
    expect(find.text('Guardian PIN required'), findsOneWidget);

    await tester.enterText(find.byType(TextBox), '0000');
    await tester.tap(find.widgetWithText(FilledButton, 'Unlock'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
    await tester.pumpAndSettle();
    expect(find.text('Wrong PIN.'), findsOneWidget);
    expect(result, isNull);

    await tester.enterText(find.byType(TextBox), '4821');
    await tester.tap(find.widgetWithText(FilledButton, 'Unlock'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
    await tester.pumpAndSettle();
    expect(result, isTrue);
    expect(g.isUnlocked, isTrue);
  });

  testWidgets('Cancel leaves the device locked', (tester) async {
    addTearDown(g.lock);
    g.enable('4821');
    g.lock();
    late BuildContext ctx;
    await tester.pumpWidget(_app(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    })));
    await tester.pumpAndSettle();
    bool? result;
    // ignore: unawaited_futures
    GuardianPinDialog.ensureUnlocked(ctx).then((v) => result = v);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(result, isFalse);
    expect(g.isUnlocked, isFalse);
  });

  testWidgets('a waiting request shows the app name and needs the PIN to grant',
      (tester) async {
    addTearDown(g.lock);
    g.enable('4821');
    g.lock();
    GuardianRequests.instance.submit('com.game', 'Minecraft');
    late BuildContext ctx;
    await tester.pumpWidget(_app(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    })));
    await tester.pumpAndSettle();
    // ignore: unawaited_futures
    GuardianRequestsDialog.showPending(ctx);
    await tester.pumpAndSettle();
    expect(find.text('Minecraft wants more time.'), findsOneWidget);

    await tester.tap(find.text('15 min'));
    await tester.pumpAndSettle();
    // Locked: the PIN prompt appears and nothing is granted yet.
    expect(find.text('Guardian PIN required'), findsOneWidget);
    expect(GuardianRequests.instance.pending, hasLength(1));
  });
}
