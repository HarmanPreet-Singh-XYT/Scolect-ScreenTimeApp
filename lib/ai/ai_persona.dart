/// Built-in persona choices for the assistant. The selected preset (or the
/// user's own description) is injected into the system prompt so the model
/// talks and behaves the way the user asked.
class AiPersonaPreset {
  const AiPersonaPreset(this.id, this.instructions);
  final String id;
  final String instructions;
}

const List<AiPersonaPreset> kAiPersonas = [
  AiPersonaPreset(
    'balanced',
    'practical and friendly, a helpful guide rather than a lecturing coach.',
  ),
  AiPersonaPreset(
    'friendly',
    'warm, casual and upbeat, like a helpful friend.',
  ),
  AiPersonaPreset(
    'concise',
    'very brief and direct: lead with the answer and leave out anything that is not needed.',
  ),
  AiPersonaPreset(
    'coach',
    'an encouraging, motivating coach: acknowledge progress and suggest small, achievable next steps without lecturing.',
  ),
  AiPersonaPreset(
    'direct',
    'crisp, neutral and matter-of-fact, with no fluff or filler.',
  ),
];

const String kAiPersonaCustom = 'custom';

String aiPersonaInstructions(String id, String custom) {
  if (id == kAiPersonaCustom) {
    final c = custom.trim();
    if (c.isNotEmpty) return c;
  }
  for (final p in kAiPersonas) {
    if (p.id == id) return p.instructions;
  }
  return kAiPersonas.first.instructions;
}
