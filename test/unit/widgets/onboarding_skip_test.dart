import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('Skip jumps to the last slide', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // The test font is wider than the real one, so the slide mockups overflow.
    // This test is only about the tap.
    final report = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      report?.call(details);
    };

    await tester.pumpWidget(FluentApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: OnboardingScreen(setLocale: (_) {}),
    ));
    await tester.pump(const Duration(seconds: 1));
    final l10n = AppLocalizations.of(
        tester.element(find.byType(OnboardingScreen)))!;

    await tester.tap(find.text(l10n.onboardingSkip));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text(l10n.onboardingGetStarted), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    FlutterError.onError = report;
  });
}
