import '../mcp/mcp_policy.dart';
import '../sections/controller/settings_data_controller.dart';

/// The assistant inside the app reads its own `ai.*` settings, not the
/// `mcp.*` ones that control other apps. Same policy class, different keys.
McpPolicy buildAiPolicy({Object? Function(String key)? read}) {
  Object? settings(String key) {
    try {
      return SettingsManager().getSetting(key);
    } catch (_) {
      return null;
    }
  }

  final source = read ?? settings;
  return McpPolicy(read: (key) {
    if (key == 'mcp.enabled') return true;
    if (key == 'mcp.auditLog') return false;
    if (key.startsWith('mcp.')) return source('ai.${key.substring(4)}');
    return source(key);
  });
}
