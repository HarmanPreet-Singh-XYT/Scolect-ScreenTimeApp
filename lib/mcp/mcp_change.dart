/// What a change is, in a form the UI can describe in the user's language.
/// The server has no locale, so it sends a [code] plus parameters and keeps an
/// English sentence only as a fallback (and for assistants).
class McpChange {
  const McpChange(this.code, this.params, this.english);

  /// limit_set, overall_set, category_set, rule_add, focus_start,
  /// focus_pause, focus_resume, focus_stop.
  final String code;

  /// Strings or whole numbers only. `limit`/`previous` are minutes (0 = none).
  final Map<String, Object> params;
  final String english;

  Map<String, dynamic> toJson() => {'code': code, 'params': params, 'en': english};

  static McpChange? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final code = raw['code'];
    final en = raw['en'];
    final p = raw['params'];
    if (code is! String || en is! String) return null;
    final params = <String, Object>{};
    if (p is Map) {
      p.forEach((k, v) {
        if (k is String && (v is String || v is int)) params[k] = v as Object;
      });
    }
    return McpChange(code, params, en);
  }
}

/// Why an undo was refused. Codes: stale_limit, stale_category, rule_gone.
class McpUndoRefused implements Exception {
  const McpUndoRefused(this.code);
  final String code;
}
