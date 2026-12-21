import 'package:screentime/sections/help.dart' show FaqCategory;

import 'ai_models.dart';

/// Lets the assistant answer "how do I...?" questions about Scolect itself
/// from the help centre's questions plus a short map of the app.
class AiHelp {
  AiHelp._();

  static const String toolName = 'app_help';

  static const AiToolSpec spec = AiToolSpec(
    name: toolName,
    description:
        'Look up how Scolect works: where a feature is, how to set a limit, block an app, use Focus Mode, export data, connect the browser extension, fix tracking problems, and so on. Use it for any question about the app itself instead of guessing. Pass a short search phrase, or leave it empty for the list of topics.',
    schema: {
      'type': 'object',
      'properties': {
        'query': {'type': 'string', 'description': 'What the user wants to know, in a few words.'},
      },
    },
  );

  /// A map of the app. English on purpose: the model translates when it answers.
  static const List<(String, String)> guide = [
    ('Overview', 'Home screen. Today\'s total screen time, top apps and a summary of recent days.'),
    ('Applications', 'Every desktop app with its usage time, category and history. Open an app to see details, change its category or hide it from tracking.'),
    ('Alerts & Limits', 'Create daily limits for an app, a category or all apps. You get a warning near the limit and can choose to block the app when it is reached. Also holds notification and alert settings.'),
    ('Reports', 'Charts and totals for any period (day, week, month or a custom range), by app and by category, with export to a spreadsheet.'),
    ('Focus Mode', 'Start a focus session with a timer, block distracting apps or websites for its duration, and keep a history of sessions. Block lists can be set per app.'),
    ('Browser', 'Time spent on websites, collected by the Scolect browser extension and synced to the desktop app. Set website limits and block sites here.'),
    ('Settings', 'Language, theme and accent colours, notifications, daily digest, tracking options, private mode, window-title tracking, data backup and export, the browser extension connection and the AI assistant.'),
    ('Help', 'Frequently asked questions with search.'),
    ('Private mode', 'The lock icon in the title bar switches to a password-protected view. Apps and websites you marked private are hidden from the normal lists and totals until you unlock. Tracking is not paused.'),
    ('AI assistant', 'The Assistant button in the title bar opens a chat that can read usage data and, only with the user\'s approval, change limits and settings. It needs the user\'s own API key or a local model, set under the chat\'s settings button.'),
    ('Using Claude, ChatGPT or another AI app', 'In the assistant\'s settings there is an MCP server tab: turn sharing on, pick the app and copy the setup. Other apps can then read usage; changes always ask for approval in Scolect.'),
    ('Browser extension', 'Install it in the browser, keep it connected to the desktop app (hybrid mode) to sync website time, or use it on its own (standalone). It has the same dashboard pages and its own assistant, read-only.'),
  ];

  static List<String> _words(String s) => s
      .toLowerCase()
      .split(RegExp(r'[^\p{L}\p{N}]+', unicode: true))
      .where((w) => w.length > 1)
      .toList();

  /// Plain-text answer for [query]: the best matching help entries.
  static String answer(String? query, List<FaqCategory> faqs) {
    final q = (query ?? '').trim();
    final out = StringBuffer();
    if (q.isEmpty) {
      out.writeln('Sections of the app:');
      for (final g in guide) {
        out.writeln('- ${g.$1}: ${g.$2}');
      }
      if (faqs.isNotEmpty) {
        out.writeln('\nHelp topics: ${faqs.map((c) => c.name).join(', ')}. Call again with a query for details.');
      }
      return out.toString();
    }
    final words = _words(q);
    if (words.isEmpty) return 'Give a few words about what you want to know.';

    final scored = <(int, String)>[];
    for (final g in guide) {
      final hay = '${g.$1} ${g.$2}'.toLowerCase();
      final n = words.where(hay.contains).length;
      if (n > 0) scored.add((n * 2, '${g.$1}: ${g.$2}'));
    }
    for (final c in faqs) {
      for (final f in c.faqs) {
        final qh = f.question.toLowerCase();
        final ah = f.answer.toLowerCase();
        var n = 0;
        for (final w in words) {
          if (qh.contains(w)) n += 3;
          if (ah.contains(w)) n += 1;
        }
        if (n > 0) scored.add((n, '[${c.name}] ${f.question}\n${f.answer}'));
      }
    }
    if (scored.isEmpty) {
      return 'Nothing in the help guide matches "$q". Say so, and suggest the Help page in the sidebar. Do not make up how the app works.';
    }
    scored.sort((a, b) => b.$1.compareTo(a.$1));
    for (final s in scored.take(5)) {
      out.writeln(s.$2);
      out.writeln();
    }
    return out.toString().trim();
  }
}
