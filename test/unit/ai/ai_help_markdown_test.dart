import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_help.dart';
import 'package:screentime/ai/ui/ai_markdown.dart';
import 'package:screentime/sections/help.dart' show FaqCategory, FaqEntry;

void main() {
  group('AiHelp', () {
    final faqs = [
      FaqCategory(name: 'Alerts', icon: FluentIcons.info, faqs: const [
        FaqEntry(question: 'How do I set a daily limit?', answer: 'Open Alerts & Limits and add a limit.'),
        FaqEntry(question: 'Why is tracking off?', answer: 'Check private mode.'),
      ]),
    ];

    test('empty query lists the sections', () {
      final t = AiHelp.answer('', faqs);
      expect(t, contains('Focus Mode'));
      expect(t, contains('Alerts'));
    });

    test('finds the matching question first', () {
      final t = AiHelp.answer('set a daily limit', faqs);
      expect(t.indexOf('How do I set a daily limit?'), greaterThanOrEqualTo(0));
    });

    test('says so when nothing matches', () {
      expect(AiHelp.answer('zzzqqq', faqs), contains('Nothing in the help guide'));
    });

    test('punctuation-only query is handled', () {
      expect(AiHelp.answer('???', faqs), isNotEmpty);
    });
  });

  group('AiMarkdown', () {
    Future<void> render(WidgetTester tester, String md) async {
      await tester.pumpWidget(FluentApp(
        home: SizedBox(width: 500, child: SingleChildScrollView(child: AiMarkdown(md))),
      ));
    }

    testWidgets('renders common structures without errors', (tester) async {
      await render(tester, '''
# Title
Some **bold**, *italic* and `code`.

- one
  - nested
1. first
2. second

| App | Time |
|---|---|
| Chrome | 2h |

> quote

```dart
print("hi");
```
''');
      expect(tester.takeException(), isNull);
      expect(find.textContaining('Title', findRichText: true), findsWidgets);
    });

    testWidgets('survives half-streamed input', (tester) async {
      for (final md in ['**bol', '```\nunclosed code', '| a | b |\n|--', '[link](http', '', '\n\n\n', '#']) {
        await render(tester, md);
        expect(tester.takeException(), isNull, reason: md);
      }
    });

    testWidgets('long unbroken text and RTL do not overflow', (tester) async {
      await render(tester, 'x' * 400);
      expect(tester.takeException(), isNull);
      await render(tester, 'مرحبا بك في سكوليكت. وقت الشاشة اليوم ساعتان.');
      expect(tester.takeException(), isNull);
    });
  });
}
