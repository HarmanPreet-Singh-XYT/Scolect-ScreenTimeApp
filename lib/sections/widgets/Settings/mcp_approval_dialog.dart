import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';

/// Shows assistants' change requests one at a time. Opened from the home page
/// whenever [McpApprovals] has something pending; closing it any way other
/// than a button counts as "deny" (the request also expires on its own).
class McpApprovalDialog {
  McpApprovalDialog._();

  static bool _showing = false;
  static DateTime _since = DateTime.fromMillisecondsSinceEpoch(0);

  /// A dialog whose window was rebuilt underneath it never reports back. The
  /// flag must not stay set forever, or no approval would ever show again.
  static bool get _stale =>
      DateTime.now().difference(_since) > const Duration(minutes: 2);

  @visibleForTesting
  static void resetForTesting() => _showing = false;

  static Future<void> showPending(BuildContext context) async {
    final approvals = McpApprovals.instance;
    if ((_showing && !_stale) || approvals.pending.isEmpty) return;
    _showing = true;
    _since = DateTime.now();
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
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _approvals.addListener(_check);
    // Redraws the countdown.
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _approvals.removeListener(_check);
    super.dispose();
  }

  // The request may expire while the dialog is open.
  void _check() {
    if (!_approvals.pending.any((r) => r.id == widget.request.id) && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && Navigator.of(context).canPop())
          Navigator.of(context).pop();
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
    final pending = _approvals.pending;
    final index = pending.indexWhere((r) => r.id == widget.request.id);
    final left = _approvals.timeout.inSeconds -
        DateTime.now().difference(widget.request.createdAt).inSeconds;
    final careful = McpPolicy.carefulTools.contains(widget.request.tool);
    return ContentDialog(
      title: Text(l10n.mcpApprovalTitle),
      // Scrolls on small windows so the buttons are never cut off.
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              [
                l10n.mcpApprovalFrom(widget.request.clientName),
                if (pending.length > 1 && index >= 0)
                  l10n.mcpApprovalQueue(index + 1, pending.length),
                l10n.mcpApprovalCountdown(left.clamp(0, 9999)),
              ].join('  ·  '),
              style: theme.typography.caption,
            ),
            const SizedBox(height: 8),
            Text(
                mcpChangeText(
                    l10n, widget.request.change, widget.request.summary),
                style: theme.typography.bodyStrong),
            if (careful) ...[
              const SizedBox(height: 10),
              InfoBar(
                title: Text(l10n.mcpApprovalCareful),
                severity: InfoBarSeverity.warning,
                isLong: true,
              ),
            ],
            const SizedBox(height: 10),
            Text(l10n.mcpApprovalSessionNote, style: theme.typography.caption),
          ],
        ),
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
