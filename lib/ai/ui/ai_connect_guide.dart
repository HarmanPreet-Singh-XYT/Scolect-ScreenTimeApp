import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_server.dart';

import 'ai_chat_page.dart' show AiNavigator, kAiSettingsIndex;

/// Plain-language walkthrough for using an outside AI app (Claude, ChatGPT,
/// Cursor...) with Scolect through the local MCP server.
class AiConnectGuide extends StatefulWidget {
  const AiConnectGuide({super.key});

  /// Set before opening the AI settings page so it lands on the MCP tab.
  static bool openMcpTabNext = false;

  static Future<void> show(BuildContext context) =>
      showDialog<void>(context: context, builder: (_) => const AiConnectGuide());

  @override
  State<AiConnectGuide> createState() => _AiConnectGuideState();
}

class _AiConnectGuideState extends State<AiConnectGuide> {
  final McpServer _server = McpServer.instance;
  bool _busy = false;

  Future<void> _toggle(bool on) async {
    setState(() => _busy = true);
    try {
      await _server.setEnabled(on);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _openSetup() {
    AiConnectGuide.openMcpTabNext = true;
    Navigator.of(context).pop();
    AiNavigator.open(kAiSettingsIndex);
  }

  Widget _step(FluentThemeData theme, int n, String title, String body, {Widget? action}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: theme.accentColor.withValues(alpha: 0.18), shape: BoxShape.circle),
            child: Text('$n', style: theme.typography.bodyStrong?.copyWith(color: theme.accentColor)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.typography.bodyStrong),
                const SizedBox(height: 2),
                Text(body, style: theme.typography.caption),
                if (action != null) ...[const SizedBox(height: 8), action],
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final on = _server.isRunning;
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520),
      title: Text(l10n.aiConnectTitle),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(l10n.aiConnectIntro, style: theme.typography.body),
            ),
            _step(
              theme,
              1,
              l10n.aiConnectStep1Title,
              l10n.aiConnectStep1Body,
              action: Row(children: [
                ToggleSwitch(checked: on, onChanged: _busy ? null : _toggle),
                const SizedBox(width: 10),
                Text(on ? l10n.aiConnectOn : l10n.aiConnectOff, style: theme.typography.caption),
              ]),
            ),
            _step(
              theme,
              2,
              l10n.aiConnectStep2Title,
              l10n.aiConnectStep2Body,
              action: FilledButton(onPressed: _openSetup, child: Text(l10n.aiConnectOpenSetup)),
            ),
            _step(theme, 3, l10n.aiConnectStep3Title, l10n.aiConnectStep3Body),
            _step(theme, 4, l10n.aiConnectStep4Title, l10n.aiConnectStep4Body),
          ],
        ),
      ),
      actions: [Button(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.aiConnectClose))],
    );
  }
}
