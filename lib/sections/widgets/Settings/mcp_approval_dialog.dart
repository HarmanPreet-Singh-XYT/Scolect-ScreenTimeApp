import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';

/// Shows assistants' change requests one at a time. Opened from the home page
/// whenever [McpApprovals] has something pending; closing it any way other
/// than a button counts as "deny" (the request also expires on its own).
class McpApprovalDialog {
  McpApprovalDialog._();

  static bool _showing = false;

  static Future<void> showPending(BuildContext context) async {
    final approvals = McpApprovals.instance;
    if (_showing || approvals.pending.isEmpty) return;
    _showing = true;
    try {
      while (approvals.pending.isNotEmpty && context.mounted) {
        final req = approvals.pending.first;
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (_) => _ApprovalContent(request: req),
        );
        // A dialog that was closed without an answer must not loop forever.
        approvals.decide(req.id, McpDecision.deny);
      }
    } finally {
      _showing = false;
    }
  }
}

class _ApprovalContent extends StatefulWidget {
  final McpApprovalRequest request;
  const _ApprovalContent({required this.request});

  @override
  State<_ApprovalContent> createState() => _ApprovalContentState();
}

class _ApprovalContentState extends State<_ApprovalContent> {
  final McpApprovals _approvals = McpApprovals.instance;

  @override
  void initState() {
    super.initState();
    _approvals.addListener(_check);
  }

  @override
  void dispose() {
    _approvals.removeListener(_check);
    super.dispose();
  }

  // The request may expire while the dialog is open.
  void _check() {
    if (!_approvals.pending.any((r) => r.id == widget.request.id) && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
      });
    }
  }

  void _answer(McpDecision d) {
    _approvals.decide(widget.request.id, d);
    if (Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    return ContentDialog(
      title: Text(l10n.mcpApprovalTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.mcpApprovalFrom(widget.request.clientName),
              style: theme.typography.caption),
          const SizedBox(height: 8),
          Text(mcpChangeText(l10n, widget.request.change, widget.request.summary), style: theme.typography.bodyStrong),
        ],
      ),
      actions: [
        Button(
            onPressed: () => _answer(McpDecision.deny),
            child: Text(l10n.mcpApprovalDeny)),
        Button(
            onPressed: () => _answer(McpDecision.session),
            child: Text(l10n.mcpApprovalAllowSession)),
        FilledButton(
            onPressed: () => _answer(McpDecision.once),
            child: Text(l10n.mcpApprovalAllowOnce)),
      ],
    );
  }
}
