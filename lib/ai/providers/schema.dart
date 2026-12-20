import '../ai_models.dart';

/// Rewrites a JSON Schema for Gemini, which accepts only an OpenAPI subset
/// (no additionalProperties, defaults, type unions and so on).
Json geminiSchema(Object? node) {
  if (node is! Map) return {'type': 'object'};
  const keep = {
    'type',
    'description',
    'properties',
    'required',
    'items',
    'enum',
    'minimum',
    'maximum',
    'minItems',
    'maxItems',
    'nullable',
  };
  final out = <String, dynamic>{};
  node.forEach((k, v) {
    if (!keep.contains(k)) return;
    if (k == 'type') {
      if (v is List) {
        final types = v.whereType<String>().where((t) => t != 'null').toList();
        out['type'] = types.isEmpty ? 'string' : types.first;
        if (v.contains('null')) out['nullable'] = true;
      } else if (v is String) {
        out['type'] = v;
      }
    } else if (k == 'properties' && v is Map) {
      out['properties'] = {for (final e in v.entries) e.key as String: geminiSchema(e.value)};
    } else if (k == 'items') {
      out['items'] = geminiSchema(v);
    } else if (k == 'required' && v is List) {
      out['required'] = v.whereType<String>().toList();
    } else if (k == 'enum' && v is List) {
      out['enum'] = v.map((e) => e.toString()).toList();
    } else {
      out[k as String] = v;
    }
  });
  // Gemini rejects an object with no properties.
  if (out['type'] == 'object' && (out['properties'] is! Map || (out['properties'] as Map).isEmpty)) {
    out.remove('properties');
    out.remove('required');
  }
  // `required` must name existing properties.
  final props = out['properties'];
  if (out['required'] is List && props is Map) {
    out['required'] = [
      for (final r in out['required'] as List)
        if (props.containsKey(r)) r,
    ];
  }
  return out;
}
