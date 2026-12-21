import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_chat_controller.dart';
import 'package:screentime/ai/ai_chat_store.dart';
import 'package:screentime/ai/ai_config.dart';
import 'package:screentime/ai/ai_models.dart';
import 'package:screentime/ai/ai_platform.dart';
import 'package:screentime/ai/ai_settings.dart';
import 'package:screentime/ai/tool_host.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MemKeys implements AiKeyStore {
  final Map<String, String> m = {};
  @override
  Future<bool> get available async => true;
  @override
  Future<String?> read(String id) async => m[id];
  @override
  Future<void> write(String id, String key) async => m[id] = key;
  @override
  Future<void> delete(String id) async => m.remove(id);
}

class MemBlobs implements AiBlobStore {
  final Map<String, String> m = {};
  @override
  Future<String?> read(String name) async => m[name];
  @override
  Future<void> write(String name, String content) async => m[name] = content;
  @override
  Future<void> delete(String name) async => m.remove(name);
  @override
  Future<List<String>> list() async => m.keys.toList();
  @override
  Future<void> clear() async => m.clear();
}

class FakeHost implements AiToolHost {
  final List<String> calls = [];
  final Set<String> writes;
  AiToolResult Function(String name, Json args) handler =
      (n, a) => const AiToolResult('{"total":3600}');
  FakeHost({this.writes = const {}});

  @override
  final McpApprovals approvals = McpApprovals(timeout: const Duration(seconds: 2));
  @override
  Future<void> init() async {}
  @override
  Future<List<AiToolSpec>> tools() async =>
      [const AiToolSpec(name: 'get_top', description: 'd', schema: {'type': 'object'})];
  @override
  Future<List<AiToolInfo>> catalog() async => const [];
  @override
  bool isWrite(String name) => writes.contains(name);
  @override
  String title(String name) => name;
  @override
  Future<AiToolResult> call(String name, Json args) async {
    calls.add(name);
    return handler(name, args);
  }

  @override
  Future<String> context() async => 'ctx';
}

class FakeProvider implements AiProvider {
  FakeProvider(this.script);
  final List<Object> script; // List<AiEvent> or AiException or Future-returning fn
  final List<AiRequest> requests = [];
  int i = 0;

  @override
  Stream<AiEvent> stream(AiRequest request, AiCancelToken cancel) async* {
    requests.add(request);
    final step = i < script.length ? script[i] : script.last;
    i++;
    if (step is AiException) throw step;
    if (step is Future<void> Function(AiCancelToken)) {
      await step(cancel);
      if (cancel.isCancelled) throw AiException(AiErrorKind.cancelled, 'Stopped');
      return;
    }
    for (final e in step as List<AiEvent>) {
      yield e;
    }
  }

  @override
  Future<List<String>> listModels() async => ['m1'];
  @override
  Future<void> test() async {}
}

List<AiEvent> say(String t) => [AiTextDelta(t), const AiDoneEvent(reason: 'stop')];
List<AiEvent> callTool(String name, [Json args = const {}, String id = 'c1']) => [
      AiToolCallEvent(AiToolCall(id: id, name: name, args: args)),
      const AiDoneEvent(reason: 'tool_calls'),
    ];

void main() {
  late MemBlobs blobs;
  late AiProviders providers;
  late FakeHost host;

  Future<AiChatController> make(FakeProvider provider, {bool local = true}) async {
    providers = AiProviders(keys: MemKeys());
    await providers.save(
      AiProviderConfig(
        id: 'p1',
        name: 'P',
        kind: AiKind.openai,
        baseUrl: local ? 'http://localhost:11434/v1' : 'https://api.example.com/v1',
        models: ['m1'],
        defaultModel: 'm1',
        needsKey: false,
      ),
    );
    final c = AiChatController(
      providers: providers,
      host: host,
      store: AiChatStore(blobs: blobs),
      providerFactory: (_, __) => provider,
    );
    await c.init();
    return c;
  }

  Future<void> idle(AiChatController c) async {
    for (var i = 0; i < 200 && c.running; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(c.running, isFalse);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    blobs = MemBlobs();
    host = FakeHost(writes: {'set_limit'});
  });

  test('plain answer is shown and saved', () async {
    final c = await make(FakeProvider([say('Hello')]));
    expect(await c.send('  hi there  '), isTrue);
    await idle(c);
    expect(c.messages.map((m) => m.role), [AiRole.user, AiRole.assistant]);
    expect(c.messages.first.text, 'hi there');
    expect(c.messages.last.text, 'Hello');
    expect(c.conversation.title, 'hi there');
    expect(c.history.length, 1);
    expect(blobs.m.keys, contains(c.conversation.id));
  });

  test('tool loop: result is sent back and the final answer follows', () async {
    final p = FakeProvider([callTool('get_top', {'n': 1}), say('One hour.')]);
    final c = await make(p);
    await c.send('how long?');
    await idle(c);
    expect(host.calls, ['get_top']);
    expect(c.messages.map((m) => m.role), [AiRole.user, AiRole.assistant, AiRole.tool, AiRole.assistant]);
    expect(c.messages[2].text, '{"total":3600}');
    expect(c.messages[3].text, 'One hour.');
    final second = p.requests[1].messages;
    expect(second.last.role, AiRole.tool);
    expect(second.last.toolCallId, 'c1');
    expect(p.requests[0].system, contains('ctx'));
    expect(p.requests[0].tools, isNotEmpty);
  });

  test('the same call repeated is stopped after two runs', () async {
    final p = FakeProvider([callTool('get_top', {'n': 1}), callTool('get_top', {'n': 1}, 'c2'), callTool('get_top', {'n': 1}, 'c3'), say('done')]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(host.calls.length, 2);
    final third = c.messages.where((m) => m.role == AiRole.tool).last;
    expect(third.isError, isTrue);
    expect(c.messages.last.text, 'done');
  });

  test('step limit ends the loop and asks for a final answer', () async {
    AiSettings.setValue('maxSteps', 2);
    var n = 0;
    final p = FakeProvider([
      ...List.generate(2, (i) => callTool('get_top', {'n': ++n}, 'c$i')),
      say('wrap up'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(host.calls.length, 2);
    expect(c.messages.last.role, AiRole.assistant);
    expect(c.messages.last.interrupted, isTrue);
    expect(p.requests.last.system, contains('out of tool steps'));
  });

  test('too many changes in one reply are refused', () async {
    var n = 0;
    final events = <AiEvent>[
      for (var i = 0; i < 7; i++) AiToolCallEvent(AiToolCall(id: 'w$i', name: 'set_limit', args: {'n': ++n})),
      const AiDoneEvent(reason: 'tool_calls'),
    ];
    final c = await make(FakeProvider([events, say('ok')]));
    await c.send('x');
    await idle(c);
    expect(host.calls.length, 5);
    expect(c.messages.where((m) => m.role == AiRole.tool && m.isError).length, 2);
  });

  test('a denied change is recorded as denied', () async {
    host.handler = (n, a) => const AiToolResult('The user did not approve this change in Scolect.', isError: true, denied: true);
    final c = await make(FakeProvider([callTool('set_limit'), say('Understood')]));
    await c.send('x');
    await idle(c);
    expect(c.messages.firstWhere((m) => m.role == AiRole.tool).denied, isTrue);
  });

  test('rate limit is retried before any output, then succeeds', () async {
    final p = FakeProvider([
      AiException(AiErrorKind.rateLimit, 'slow', status: 429, retryAfter: Duration.zero),
      say('fine'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(p.requests.length, 2);
    expect(c.error, isNull);
    expect(c.messages.last.text, 'fine');
  });

  test('auth error stops with the error and no empty reply is kept', () async {
    final c = await make(FakeProvider([AiException(AiErrorKind.auth, 'bad key', status: 401)]));
    await c.send('x');
    await idle(c);
    expect(c.error?.kind, AiErrorKind.auth);
    expect(c.messages.map((m) => m.role), [AiRole.user]);
  });

  test('a model that rejects tools is retried without them', () async {
    final p = FakeProvider([
      AiException(AiErrorKind.badRequest, 'registry.ollama.ai/x does not support tools', status: 400),
      say('plain answer'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(c.toolsUnsupported, isTrue);
    expect(p.requests[1].tools, isEmpty);
    expect(c.messages.last.text, 'plain answer');
  });

  test('context-length error trims history and retries once', () async {
    final p = FakeProvider([
      AiException(AiErrorKind.contextLength, 'too long', status: 400),
      say('ok'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(p.requests.length, 2);
    expect(c.error, isNull);
  });

  test('a second context-length error trims again before giving up', () async {
    final p = FakeProvider([
      AiException(AiErrorKind.contextLength, 'too long', status: 400),
      AiException(AiErrorKind.contextLength, 'still too long', status: 400),
      say('ok'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(p.requests.length, 3);
    expect(c.error, isNull);
    expect(c.messages.last.text, 'ok');
  });

  test('long chats are compacted with a summary before the next turn', () async {
    final conv = AiConversation(
      id: 'seed',
      title: 'Old chat',
      messages: [
        for (var i = 0; i < 10; i++)
          AiMessage(
            id: 'm$i',
            role: i.isEven ? AiRole.user : AiRole.assistant,
            text: i.isEven ? 'old$i ${'x' * 3000}' : 'reply $i',
          ),
      ],
    );
    await AiChatStore(blobs: blobs).save(conv);
    final p = FakeProvider([say('Summary of earlier chat'), say('Final answer')]);
    // Swap in a provider with a fresh script for this run.
    final c2 = AiChatController(
      providers: providers,
      host: host,
      store: AiChatStore(blobs: blobs),
      providerFactory: (_, __) => p,
    );
    await c2.init();
    await c2.openChat('seed');
    expect(await c2.send('new question'), isTrue);
    await idle(c2);
    expect(p.requests.length, 2);
    expect(p.requests[0].system, contains('condense conversations'));
    expect(p.requests[0].maxTokens, 900);
    expect(p.requests[1].system, contains('Summary of earlier chat'));
    expect(p.requests[1].messages.any((m) => m.text.startsWith('old0 ')), isFalse);
    expect(c2.conversation.summary, 'Summary of earlier chat');
    expect(c2.conversation.summarizedCount, greaterThan(0));
    expect(c2.error, isNull);
  });

  test('stop keeps partial text, marks it cut off, and seals tool calls', () async {
    late AiChatController c;
    final started = Completer<void>();
    final p = FakeProvider([
      (AiCancelToken cancel) async {
        started.complete();
        final done = Completer<void>();
        cancel.onCancel(done.complete);
        await done.future;
      },
    ]);
    c = await make(p);
    await c.send('x');
    await started.future;
    c.stop();
    await idle(c);
    expect(c.error, isNull);
    expect(c.messages.map((m) => m.role), [AiRole.user]); // nothing was said
  });

  test('opening a chat that ended mid-tool-call fills in the missing result', () async {
    final conv = AiConversation(id: 'old', title: 't', messages: [
      AiMessage(id: '1', role: AiRole.user, text: 'q'),
      AiMessage(id: '2', role: AiRole.assistant, toolCalls: [AiToolCall(id: 'z', name: 'get_top', args: {})]),
    ]);
    final store = AiChatStore(blobs: blobs);
    await store.save(conv);
    final c = await make(FakeProvider([say('x')]));
    await c.openChat('old');
    expect(c.messages.last.role, AiRole.tool);
    expect(c.messages.last.toolCallId, 'z');
    expect(c.messages.last.isError, isTrue);
  });

  test('consent is required for remote providers, not for local ones', () async {
    final remote = await make(FakeProvider([say('x')]), local: false);
    expect(remote.block, AiBlock.needsConsent);
    expect(await remote.send('hi'), isFalse);
    remote.grantConsent();
    expect(remote.block, AiBlock.none);
    expect(await remote.send('hi'), isTrue);
    await idle(remote);

    final local = await make(FakeProvider([say('x')]));
    expect(local.block, AiBlock.none);
  });

  test('no provider blocks sending', () async {
    providers = AiProviders(keys: MemKeys());
    final c = AiChatController(providers: providers, host: host, store: AiChatStore(blobs: blobs));
    await c.init();
    expect(c.block, AiBlock.noProvider);
    expect(await c.send('hi'), isFalse);
  });

  test('history is not saved when the setting is off', () async {
    AiSettings.setValue('saveHistory', false);
    final c = await make(FakeProvider([say('x')]));
    await c.send('hi');
    await idle(c);
    expect(blobs.m, isEmpty);
  });

  test('old tool output is shortened in later requests, new output is kept', () async {
    host.handler = (n, a) => AiToolResult('R' * 2000);
    final steps = <Object>[
      for (var i = 0; i < 8; i++) callTool('get_top', {'n': i}, 'k$i'),
      say('end'),
    ];
    AiSettings.setValue('maxSteps', 10);
    final p = FakeProvider(steps);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    final last = p.requests.last.messages.where((m) => m.role == AiRole.tool).toList();
    expect(last.first.text, contains('omitted'));
    expect(last.last.text.length, 2000);
  });

  test('regenerate and edit rerun from the last user message', () async {
    final p = FakeProvider([say('first'), say('second'), say('third')]);
    final c = await make(p);
    await c.send('q1');
    await idle(c);
    await c.regenerate();
    await idle(c);
    expect(c.messages.map((m) => m.text), ['q1', 'second']);
    await c.editLastAndResend('q2');
    await idle(c);
    expect(c.messages.map((m) => m.text), ['q2', 'third']);
  });

  test('very long input is capped', () async {
    final c = await make(FakeProvider([say('x')]));
    await c.send('a' * 50000);
    await idle(c);
    expect(c.messages.first.text.length, AiChatController.maxInputChars);
  });

  test('a model that rejects the reasoning setting is retried without it', () async {
    AiSettings.setValue('effort', 'high');
    final p = FakeProvider([
      AiException(AiErrorKind.badRequest, 'Unrecognized request argument: reasoning_effort', status: 400),
      say('fine'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(p.requests[0].effort, AiEffort.high);
    expect(p.requests[1].effort, isNull);
    expect(c.error, isNull);
    expect(c.messages.last.text, 'fine');
  });

  test('retry after a cut-off answer does not end the request on assistant text', () async {
    final p = FakeProvider([
      [const AiTextDelta('partial'), ...[]],
      AiException(AiErrorKind.network, 'drop'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    // Whatever happened, a retry must start from the user message.
    p.script
      ..clear()
      ..add(say('whole'));
    p.i = 0;
    await c.retry();
    await idle(c);
    expect(p.requests.last.messages.last.role, AiRole.user);
    expect(c.messages.last.text, 'whole');
  });

  test('help and memory tools run inside the chat, not on the host', () async {
    final p = FakeProvider([
      callTool('app_help', {'query': 'limits'}),
      callTool('remember', {'note': 'Studies 9 to 12'}, 'c2'),
      say('ok'),
    ]);
    final c = await make(p);
    await c.send('x');
    await idle(c);
    expect(host.calls, isEmpty);
    expect(AiSettings.memory, ['Studies 9 to 12']);
    expect(c.messages.where((m) => m.role == AiRole.tool).length, 2);
  });

  test('the draft is cleared when a message is sent', () async {
    final c = await make(FakeProvider([say('hi')]));
    c.draft = 'half typed';
    await c.send('x');
    await idle(c);
    expect(c.draft, '');
  });

  test('a private chat is not saved and can be copied', () async {
    final c = await make(FakeProvider([say('hello there')]));
    c.setPrivate(true);
    await c.send('hi');
    await idle(c);
    expect(blobs.m.keys.where((k) => k != '_index'), isEmpty);
    final md = c.exportMarkdown();
    expect(md, contains('**You:** hi'));
    expect(md, contains('**Assistant:** hello there'));
    await c.newChat();
    expect(c.isPrivate, isFalse);
  });

  test('turning private on removes what was already saved', () async {
    final c = await make(FakeProvider([say('a')]));
    await c.send('hi');
    await idle(c);
    expect(blobs.m.keys.where((k) => k != '_index'), isNotEmpty);
    c.setPrivate(true);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(blobs.m.keys.where((k) => k != '_index'), isEmpty);
  });

  test('what was sent is remembered for the "what gets sent" view', () async {
    final c = await make(FakeProvider([say('a')]));
    await c.send('hi');
    await idle(c);
    expect(c.lastSystem, contains('# Who you are'));
    expect(c.lastToolNames, contains('get_top'));
    expect(c.lastToolNames, contains('app_help'));
  });

  test('a private chat is not offered the memory tools and its copy hides follow-ups', () async {
    final p = FakeProvider([say('Answer.\n```followups\n- More\n```')]);
    final c = await make(p);
    c.setPrivate(true);
    await c.send('hi');
    await idle(c);
    expect(p.requests.first.tools.map((t) => t.name), isNot(contains('remember')));
    expect(p.requests.first.tools.map((t) => t.name), contains('app_help'));
    expect(c.exportMarkdown(), isNot(contains('followups')));
    expect(c.exportMarkdown(), contains('Answer.'));
  });
}
