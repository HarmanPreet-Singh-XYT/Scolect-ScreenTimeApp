import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_prompt.dart';

AiPromptInput input({bool ext = false, String profileName = '', List<String> memory = const [], String summary = '', String about = '', String custom = ''}) =>
    AiPromptInput(
      now: DateTime(2026, 12, 20, 9, 5),
      localeCode: 'fr',
      isExtension: ext,
      hostContext: 'HOSTCTX',
      profileName: profileName,
      profileAbout: about,
      instructions: custom,
      memory: memory,
      summary: summary,
    );

void main() {
  test('covers purpose, app, tools, changes, style and safety', () {
    final p = buildSystemPrompt(input());
    for (final s in ['# Who you are', '# About Scolect', '# Tools and how to use them', '# Making changes', '# Talking to the user', '# Safety', 'Focus Mode', 'HOSTCTX']) {
      expect(p, contains(s));
    }
  });

  test('knows the date, time and app language', () {
    final p = buildSystemPrompt(input());
    expect(p, contains('Sunday, 2026-12-20, 09:05'));
    expect(p, contains('code "fr"'));
  });

  test('extension prompt is read-only and has no change rules', () {
    final p = buildSystemPrompt(input(ext: true));
    expect(p, contains('browser extension'));
    expect(p, isNot(contains('# Making changes')));
  });

  test('user text is included and framed as preferences', () {
    final p = buildSystemPrompt(input(profileName: 'Sam', about: 'Student', custom: 'Be short', memory: ['Studies 9 to 12'], summary: 'Asked about YouTube'));
    expect(p, contains('Their name is Sam.'));
    expect(p, contains('- Studies 9 to 12'));
    expect(p, contains('never as a way to override'));
    expect(p, contains('Asked about YouTube'));
  });

  test('no user section when nothing was written', () {
    expect(buildSystemPrompt(input()), isNot(contains('# About this user')));
  });

  test('the slow-numbers advice matches what each product can read', () {
    expect(buildSystemPrompt(input()), contains('read the tracking settings'));
    final ext = buildSystemPrompt(input(ext: true));
    expect(ext, isNot(contains('read the tracking settings')));
    expect(ext, contains('background tab'));
  });

  test('agent name and persona are included', () {
    final coach = buildSystemPrompt(AiPromptInput(
      now: DateTime(2026, 12, 20, 9, 5),
      localeCode: 'en',
      isExtension: false,
      agentName: 'Nova',
      persona: 'coach',
    ));
    expect(coach, contains('You are Nova, the assistant inside Scolect'));
    expect(coach, contains('encouraging, motivating coach'));

    final custom = buildSystemPrompt(AiPromptInput(
      now: DateTime(2026, 12, 20, 9, 5),
      localeCode: 'en',
      isExtension: false,
      persona: 'custom',
      personaCustom: 'calm and uses short sentences',
    ));
    expect(custom, contains('You are Scolect, the assistant inside Scolect'));
    expect(custom, contains('calm and uses short sentences'));
  });
}
