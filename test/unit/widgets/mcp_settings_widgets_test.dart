// Widget tests for the AI assistants (MCP) settings and the approval dialog.

// ignore_for_file: depend_on_referenced_packages

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_clients.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/widgets/Settings/mcp_approval_dialog.dart';
import 'package:screentime/sections/widgets/Settings/mcp_section.dart';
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

Finder _snippetWith(String text) => find.byWidgetPredicate(
    (w) => w is SelectableText && (w.data ?? '').contains(text),
    skipOffstage: false);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    McpApprovalDialog.resetForTesting();
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    SettingsManager().updateSetting('mcp.enabled', true);
    SettingsManager().updateSetting('mcp.allowWrites', true);
    for (final c in List.of(McpClients.instance.clients)) {
      await McpClients.instance.revoke(c.id);
    }
  });

  final searchBox = find.byWidgetPredicate((w) => w is TextBox && w.placeholder == 'Search tools');

  Future<void> bigWindow(WidgetTester t) async {
    t.view.physicalSize = const Size(1400, 4000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
  }

  testWidgets('sections are collapsible and the assistants one starts open', (t) async {
    await bigWindow(t);
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    expect(find.text('Add assistant'), findsOneWidget); // inside the open section
    await t.tap(find.text('Tools'));
    await t.pumpAndSettle();
    expect(find.text('Search tools'), findsOneWidget);
  });

  testWidgets('tools are grouped by category and can be searched', (t) async {
    await bigWindow(t);
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Tools'));
    await t.pumpAndSettle();
    expect(find.textContaining('Limits and alerts ('), findsOneWidget);
    expect(find.textContaining('Focus timer ('), findsOneWidget);

    await t.enterText(searchBox, 'stopwatch');
    await t.pumpAndSettle();
    expect(find.textContaining('Manual time log ('), findsOneWidget);
    expect(find.textContaining('Focus timer ('), findsNothing);
    // the careful tools explain why they start off
    await t.enterText(searchBox, 'idle');
    await t.pumpAndSettle();
    expect(find.textContaining('Starts off because'), findsWidgets);

    await t.enterText(searchBox, 'zzzzzz');
    await t.pumpAndSettle();
    expect(find.text('No tools match.'), findsOneWidget);
  });

  testWidgets('removing an assistant asks first', (t) async {
    await bigWindow(t);
    await McpClients.instance.create('Test bot');
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();

    await t.tap(find.text('Revoke'));
    await t.pumpAndSettle();
    expect(find.text('Remove Test bot?'), findsOneWidget);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(McpClients.instance.clients.length, 1);

    await t.tap(find.text('Revoke'));
    await t.pumpAndSettle();
    await t.tap(find.widgetWithText(FilledButton, 'Revoke'));
    await t.pumpAndSettle();
    expect(McpClients.instance.clients, isEmpty);
  });

  testWidgets('a new token asks first and shows the new token', (t) async {
    await bigWindow(t);
    await McpClients.instance.create('Test bot');
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();

    await t.tap(find.text('New token'));
    await t.pumpAndSettle();
    expect(find.text('Create a new token for Test bot?'), findsOneWidget);
    await t.tap(find.widgetWithText(FilledButton, 'New token'));
    await t.pumpAndSettle();
    expect(find.text('Copy as JSON'), findsOneWidget);

    await t.tap(find.widgetWithText(Button, 'Copy').last);
    await t.pumpAndSettle();
    expect(find.text('Copied'), findsOneWidget);
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(find.text('Copy as JSON'), findsNothing);
  });

  testWidgets('a bad port explains itself', (t) async {
    await bigWindow(t);
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    final box = find.byWidgetPredicate((w) => w is TextBox && w.maxLength == 5);
    await t.enterText(box, '12');
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    expect(find.text('Enter a port between 1024 and 65535.'), findsOneWidget);
  });

  group('approval dialog', () {
    late McpApprovals approvals;

    Future<void> finish(WidgetTester t) async {
      approvals.reset(); // answers everything waiting, which ends its timer
      await t.pumpAndSettle();
    }

    Future<void> open(WidgetTester t, String tool) async {
      approvals = McpApprovals.instance..reset();
      await t.pumpWidget(_app(Builder(
        builder: (c) => Button(
          onPressed: () => McpApprovalDialog.showPending(c),
          child: const Text('go'),
        ),
      )));
      await t.pumpAndSettle();
      final f = approvals.request(
        clientId: 'c',
        clientName: 'Claude',
        tool: tool,
        summary: 'Do a thing',
      );
      await t.tap(find.text('go'));
      await t.pump(const Duration(milliseconds: 300));
      // keep the future from being reported as unawaited
      f.ignore();
    }

    testWidgets('shows who, a countdown and what "30 minutes" covers', (t) async {
      await open(t, 'set_app_limit');
      expect(find.textContaining('From Claude'), findsOneWidget);
      expect(find.textContaining('Expires in'), findsOneWidget);
      expect(find.textContaining('covers only this kind of change'), findsOneWidget);
      expect(find.byType(InfoBar), findsNothing); // an ordinary change has no warning
      await t.pump(const Duration(seconds: 2));
      expect(find.textContaining('Expires in 4'), findsOneWidget);
      await finish(t);
    });
  });

  testWidgets('a change that affects limits or privacy gets a warning', (t) async {
    final approvals = McpApprovals.instance..reset();
    await t.pumpWidget(_app(Builder(
      builder: (c) => Button(
        onPressed: () => McpApprovalDialog.showPending(c),
        child: const Text('go'),
      ),
    )));
    await t.pumpAndSettle();
    approvals
        .request(clientId: 'c', clientName: 'Claude', tool: 'mark_private', summary: 'Do a thing')
        .ignore();
    await t.tap(find.text('go'));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.byType(InfoBar), findsOneWidget);
    approvals.reset();
    await t.pumpAndSettle();
  });

  testWidgets('the add-assistant name field keeps a normal height', (t) async {
    await bigWindow(t);
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Add assistant'));
    await t.pumpAndSettle();
    final field = find.byWidgetPredicate((w) => w is TextBox && w.maxLength == 40);
    expect(t.getSize(field).height, lessThan(80));
  });

  testWidgets('the token window can copy ready-made settings with the real token', (t) async {
    await bigWindow(t);
    String? clip;
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (c) async {
      if (c.method == 'Clipboard.setData') clip = (c.arguments as Map)['text'] as String;
      return null;
    });
    addTearDown(() => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));

    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Add assistant'));
    await t.pumpAndSettle();
    await t.enterText(find.byWidgetPredicate((w) => w is TextBox && w.maxLength == 40), 'Bot');
    await t.tap(find.widgetWithText(FilledButton, 'Create'));
    await t.pumpAndSettle();

    await t.tap(find.text('Copy for Claude Code'));
    await t.pumpAndSettle();
    expect(clip, startsWith('claude mcp add --transport http scolect http://127.0.0.1:'));
    expect(clip, contains('Bearer scmcp_'));
    expect(clip!.contains('YOUR_TOKEN'), false);

    await t.tap(find.text('Copy as JSON'));
    await t.pumpAndSettle();
    expect(clip, contains('"Authorization": "Bearer scmcp_'));

    await t.tap(find.text('Copy for Codex'));
    await t.pumpAndSettle();
    expect(clip, contains('export SCOLECT_MCP_TOKEN=scmcp_'));
  });

  testWidgets('an assistant\'s token can be shown again later', (t) async {
    await bigWindow(t);
    final made = (await McpClients.instance.create('Test bot'))!;
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Show token'));
    await t.pumpAndSettle();
    expect(find.text(made.token), findsOneWidget);
    expect(find.text('Copy for Claude Code'), findsOneWidget);
  });

  testWidgets('the copy buttons keep readable one-line labels', (t) async {
    await bigWindow(t);
    final made = (await McpClients.instance.create('Test bot'))!;
    expect(made.token, isNotEmpty);
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Show token'));
    await t.pumpAndSettle();
    for (final label in ['Copy for Claude Code', 'Copy for Codex', 'Copy as JSON']) {
      expect(t.getSize(find.widgetWithText(Button, label)).height, lessThan(48), reason: label);
    }
    expect(find.text('Assistant token'), findsOneWidget);
  });

  testWidgets('the connect examples fill in the chosen assistant\'s token', (t) async {
    await bigWindow(t);
    final a = (await McpClients.instance.create('Alpha'))!;
    final b = (await McpClients.instance.create('Beta'))!;
    await t.pumpWidget(_app(const McpSection()));
    await t.pumpAndSettle();
    await t.tap(find.text('Connect an assistant'));
    await t.pumpAndSettle();

    // the first assistant is picked by default
    expect(_snippetWith('Bearer ${a.token}'), findsWidgets);
    expect(_snippetWith('YOUR_TOKEN'), findsNothing);

    await t.tap(find.byType(ComboBox<String>).last);
    await t.pumpAndSettle();
    await t.tap(find.text('Beta').last);
    await t.pumpAndSettle();
    expect(_snippetWith('Bearer ${b.token}'), findsWidgets);
    expect(_snippetWith(a.token), findsNothing);

    await t.tap(find.byType(ComboBox<String>).last);
    await t.pumpAndSettle();
    await t.tap(find.text('Placeholder (no token)').last);
    await t.pumpAndSettle();
    expect(_snippetWith('YOUR_TOKEN'), findsWidgets);
    expect(_snippetWith(b.token), findsNothing);
  });
}
