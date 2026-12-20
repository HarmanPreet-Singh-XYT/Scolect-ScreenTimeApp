/// Follow-up suggestions the model adds at the end of an answer, in a fenced
/// block named `followups`, one per line. They are shown as buttons, not text.
class AiFollowUps {
  AiFollowUps._();

  static final RegExp _open = RegExp(r'(^|\n)[ \t]*(```|~~~)[ \t]*followups[^\n]*', caseSensitive: false);
  static final RegExp _close = RegExp(r'\n[ \t]*(```|~~~)[^\n]*');
  static final RegExp _bullet = RegExp(r'^\s*(?:[-*•]|\d+[.)])\s*');

  /// The answer without its follow-up block. Text after a finished block is
  /// kept; an unfinished block (still streaming) is cut off.
  static String strip(String text) {
    final m = _open.firstMatch(text);
    if (m == null) return text;
    final before = text.substring(0, m.start).trimRight();
    final close = _close.firstMatch(text.substring(m.end));
    if (close == null) return before;
    final after = text.substring(m.end + close.end).trim();
    return after.isEmpty ? before : '$before\n\n$after';
  }

  /// Up to three short suggestions (empty while the block is still arriving).
  static List<String> extract(String text) {
    final m = _open.firstMatch(text);
    if (m == null) return const [];
    final rest = text.substring(m.end);
    final close = _close.firstMatch(rest);
    if (close == null) return const [];
    return [
      for (final l in rest.substring(0, close.start).split('\n'))
        if (l.replaceFirst(_bullet, '').trim().isNotEmpty) l.replaceFirst(_bullet, '').trim(),
    ].where((e) => e.length <= 120).take(3).toList();
  }
}
