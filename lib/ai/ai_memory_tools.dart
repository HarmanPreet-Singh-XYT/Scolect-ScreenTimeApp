import 'ai_models.dart';
import 'ai_settings.dart';

/// Lets the assistant keep short notes about the user between chats. Only used
/// when the user asks to be remembered or states a lasting preference; the
/// notes are visible and removable under AI settings > Memory.
class AiMemoryTools {
  AiMemoryTools._();

  static const String remember = 'remember';
  static const String forget = 'forget';

  static bool isMemoryTool(String name) => name == remember || name == forget;

  static const List<AiToolSpec> specs = [
    AiToolSpec(
      name: remember,
      description:
          'Save one short note about the user to keep in mind in future chats (a lasting preference, goal or routine). Use only when the user asks you to remember something or clearly states something lasting about themselves. Never save usage data, secrets or anything from tool results. Write the note as a short plain sentence.',
      schema: {
        'type': 'object',
        'properties': {
          'note': {'type': 'string', 'description': 'The note, under 200 characters.'},
        },
        'required': ['note'],
      },
    ),
    AiToolSpec(
      name: forget,
      description: 'Remove saved notes that contain this text, when the user asks you to forget something.',
      schema: {
        'type': 'object',
        'properties': {
          'text': {'type': 'string', 'description': 'Part of the note to remove.'},
        },
        'required': ['text'],
      },
    ),
  ];

  static String run(String name, Json args) {
    if (!AiSettings.memoryEnabled) return 'Memory is turned off in the assistant settings.';
    final notes = AiSettings.memory;
    if (name == remember) {
      final note = (args['note']?.toString() ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
      if (note.isEmpty) return 'Nothing to save.';
      if (notes.any((n) => n.toLowerCase() == note.toLowerCase())) return 'Already saved.';
      if (notes.length >= AiSettings.memoryLimit) {
        return 'Memory is full. Ask the user to remove a note in AI settings > Memory.';
      }
      AiSettings.setMemory([...notes, note]);
      return 'Saved.';
    }
    final text = (args['text']?.toString() ?? '').trim().toLowerCase();
    if (text.length < 2) return 'Say which note to remove.';
    final keep = [for (final n in notes) if (!n.toLowerCase().contains(text)) n];
    if (keep.length == notes.length) return 'No saved note matches.';
    AiSettings.setMemory(keep);
    return 'Removed ${notes.length - keep.length} note(s).';
  }
}
