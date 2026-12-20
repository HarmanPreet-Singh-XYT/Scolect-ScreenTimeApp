import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_chat_store.dart';
import 'package:screentime/ai/ai_models.dart';
import 'package:screentime/ai/ai_platform.dart';
import 'package:screentime/ai/ui/ai_markdown.dart';

class _Blobs implements AiBlobStore {
  final Map<String, String> m = {};
  @override
  Future<String?> read(String n) async => m[n];
  @override
  Future<void> write(String n, String c) async => m[n] = c;
  @override
  Future<void> delete(String n) async => m.remove(n);
  @override
  Future<List<String>> list() async => m.keys.toList();
  @override
  Future<void> clear() async => m.clear();
}

void main() {
  group('chart block', () {
    test('parses items, drops bad ones and caps at 12', () {
      final spec = AiChartSpec.tryParse(
          '{"title":"Top","unit":"min","items":[{"label":"A","value":5},{"label":"","value":3},{"label":"B","value":"x"},{"label":"C","value":-1},{"label":"D","value":2.5}]}');
      expect(spec!.items.map((e) => e.label), ['A', 'D']);
      final many = '{"items":[${List.generate(30, (i) => '{"label":"l$i","value":$i}').join(',')}]}';
      expect(AiChartSpec.tryParse(many)!.items.length, 12);
    });

    test('invalid json or no items is not a chart', () {
      expect(AiChartSpec.tryParse('not json'), isNull);
      expect(AiChartSpec.tryParse('{"items":[]}'), isNull);
      expect(AiChartSpec.tryParse('[1,2]'), isNull);
    });

    test('markdown turns a chart fence into a chart block', () {
      final b = AiMarkdown.parseBlocks('Intro\n\n```chart\n{"items":[{"label":"A","value":1}]}\n```\n');
      expect(b.map((e) => e.kind), [MdKind.paragraph, MdKind.chart]);
    });
  });

  group('follow-ups', () {
    const full = 'Answer here.\n\n```followups\n- Compare with last week\n2. Set a limit\nShow Safari only\n```';
    test('are stripped from the shown answer and extracted', () {
      expect(AiFollowUps.strip(full), 'Answer here.');
      expect(AiFollowUps.extract(full), ['Compare with last week', 'Set a limit', 'Show Safari only']);
    });

    test('an unfinished block shows nothing while streaming', () {
      const partial = 'Answer.\n\n```followups\n- Compare';
      expect(AiFollowUps.strip(partial), 'Answer.');
      expect(AiFollowUps.extract(partial), isEmpty);
    });

    test('text after a finished block is kept', () {
      expect(AiFollowUps.strip('A.\n```followups\n- x\n```\nThanks!'), 'A.\n\nThanks!');
    });

    test('text without the block is untouched; long lines are ignored', () {
      expect(AiFollowUps.strip('plain'), 'plain');
      expect(AiFollowUps.extract('x\n```followups\n${'a' * 200}\nok\n```'), ['ok']);
    });

    test('the markdown renderer hides the block even if it slips through', () {
      final b = AiMarkdown.parseBlocks(full);
      expect(b.every((e) => e.kind != MdKind.code), isTrue);
    });
  });

  group('old chats', () {
    test('purgeBefore removes only old, unpinned chats', () async {
      final store = AiChatStore(blobs: _Blobs());
      Future<void> put(String id, int daysAgo) => store.save(AiConversation(
            id: id,
            title: id,
            updated: DateTime.now().subtract(Duration(days: daysAgo)),
            messages: [AiMessage(id: 'm$id', role: AiRole.user, text: 'x')],
          ));
      await put('old', 100);
      await put('new', 1);
      final removed = await store.purgeBefore(DateTime.now().subtract(const Duration(days: 30)));
      expect(removed, 1);
      final ids = (await store.index()).map((e) => e.id).toList();
      expect(ids, ['new']);
      expect(await store.load('old'), isNull);
    });
  });

  group('pinning and searching chats', () {
    Future<AiChatStore> seeded() async {
      final store = AiChatStore(blobs: _Blobs());
      Future<void> put(String id, String text, int daysAgo) => store.save(AiConversation(
            id: id,
            title: 'Chat $id',
            updated: DateTime.now().subtract(Duration(days: daysAgo)),
            messages: [
              AiMessage(id: 'u$id', role: AiRole.user, text: text),
              AiMessage(id: 't$id', role: AiRole.tool, text: 'secret tool text $id', toolCallId: 'x'),
            ],
          ));
      await put('a', 'How long on YouTube?', 1);
      await put('b', 'Set a limit for Safari', 2);
      return store;
    }

    test('search finds words inside messages, ignoring case and tool output', () async {
      final store = await seeded();
      expect(await store.searchText('youtube'), {'a'});
      expect(await store.searchText('SAFARI'), {'b'});
      expect(await store.searchText('secret tool'), isEmpty);
      expect(await store.searchText('y'), isEmpty); // too short
    });

    test('pinned chats survive auto-delete and the pin is kept across saves', () async {
      final store = await seeded();
      await store.setPinned('b', true);
      expect(await store.purgeBefore(DateTime.now()), 1);
      expect((await store.index()).map((e) => e.id), ['b']);
      final c = (await store.load('b'))!;
      await store.save(c);
      expect((await store.index()).single.pinned, isTrue);
      await store.setPinned('b', false);
      expect((await store.index()).single.pinned, isFalse);
    });
  });
}
