// ignore_for_file: depend_on_referenced_packages

import 'package:fluent_ui/fluent_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ui/ai_setup_wizard.dart';
import 'package:screentime/l10n/app_localizations.dart';

Widget _app() => FluentApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Builder(
        builder: (context) => ScaffoldPage(
          content: Button(onPressed: () => AiSetupWizard.show(context), child: const Text('open')),
        ),
      ),
    );

void main() {
  testWidgets('the wizard walks from choosing a company to asking for a key', (t) async {
    await t.pumpWidget(_app());
    await t.pumpAndSettle();
    await t.tap(find.text('open'));
    await t.pumpAndSettle();

    expect(find.text('Step 1 of 3'), findsOneWidget);
    expect(find.text('Which model do you want to use?'), findsOneWidget);
    expect(find.text('OpenAI'), findsOneWidget);
    expect(find.text('On this computer'), findsOneWidget);

    await t.tap(find.text('OpenAI'));
    await t.pumpAndSettle();
    expect(find.text('Step 2 of 3'), findsOneWidget);
    expect(find.text('Add your OpenAI key'), findsOneWidget);
    expect(find.text('Open OpenAI\'s key page'), findsOneWidget);
  });

  testWidgets('next without a key explains what is missing and stays put', (t) async {
    await t.pumpWidget(_app());
    await t.pumpAndSettle();
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.text('OpenAI'));
    await t.pumpAndSettle();

    await t.tap(find.text('Next'));
    await t.pumpAndSettle();
    expect(find.text('Paste your key first.'), findsOneWidget);
    expect(find.text('Step 2 of 3'), findsOneWidget);
  });

  testWidgets('back returns to the choice and cancel closes', (t) async {
    await t.pumpWidget(_app());
    await t.pumpAndSettle();
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.text('Google Gemini'));
    await t.pumpAndSettle();
    await t.tap(find.text('Back'));
    await t.pumpAndSettle();
    expect(find.text('Step 1 of 3'), findsOneWidget);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(find.text('Step 1 of 3'), findsNothing);
  });
}
