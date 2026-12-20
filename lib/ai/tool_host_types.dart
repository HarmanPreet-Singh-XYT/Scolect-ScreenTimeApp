import '../mcp/mcp_approvals.dart';
import 'ai_models.dart';

/// A tool as listed in settings.
class AiToolInfo {
  const AiToolInfo(this.name, this.title, this.isWrite, this.group);
  final String name;
  final String title;
  final bool isWrite;

  /// Scope group (see McpGroups); the tool needs it to be switched on.
  final String group;
}

class AiToolResult {
  const AiToolResult(this.text, {this.isError = false, this.denied = false});
  final String text;
  final bool isError;

  /// The user refused a change the assistant asked for.
  final bool denied;
}

/// What the assistant can do. The desktop app runs the same tools the MCP
/// server offers; the browser extension has a smaller, read-only set.
abstract class AiToolHost {
  Future<void> init();

  /// Tools the model may call right now (reflects the user's switches).
  Future<List<AiToolSpec>> tools();

  /// Whether [name] changes something (so the UI can word it as a change).
  bool isWrite(String name);

  /// Every tool this host has, whether or not it is switched on.
  Future<List<AiToolInfo>> catalog();

  /// Human-readable title for a tool, falling back to the name.
  String title(String name);

  Future<AiToolResult> call(String name, Json args);

  /// Changes waiting for the user; null when this host cannot make changes.
  McpApprovals? get approvals;

  /// Extra lines for the system prompt (history window, what is switched on).
  Future<String> context();
}
