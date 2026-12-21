import 'package:screentime/ai/ui/ai_colors.dart';
import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';

import '../ai_chat_controller.dart';
import '../ai_chat_store.dart';
import '../ai_config.dart';
import '../ai_help.dart';
import '../ai_memory_tools.dart';
import '../ai_models.dart';
import '../ai_settings.dart';
import '../tool_host.dart';
import 'ai_markdown.dart';

/// Plain-language text for an error, in the user's language.
String aiErrorText(AppLocalizations l10n, AiException e) => switch (e.kind) {
      AiErrorKind.auth => l10n.aiErrAuth,
      AiErrorKind.rateLimit => l10n.aiErrRate,
      AiErrorKind.notFound => l10n.aiErrNotFound,
      AiErrorKind.contextLength => l10n.aiErrContext,
      AiErrorKind.badRequest =>
        l10n.aiErrBad(e.message.length > 160 ? '${e.message.substring(0, 160)}…' : e.message),
      AiErrorKind.server => l10n.aiErrServer,
      AiErrorKind.network => l10n.aiErrNetwork,
      AiErrorKind.malformed => l10n.aiErrMalformed,
      AiErrorKind.filtered => l10n.aiErrFiltered,
      AiErrorKind.cancelled => l10n.aiStoppedNote,
    };

/// Titles for the tools the chat runs itself (help and memory).
String? aiLocalToolTitle(AppLocalizations l10n, String name) => switch (name) {
      AiHelp.toolName => l10n.aiToolHelp,
      AiMemoryTools.remember => l10n.aiToolRemember,
      AiMemoryTools.forget => l10n.aiToolForget,
      _ => null,
    };

// ─── Messages ───────────────────────────────────────────────────────────────

class AiUserBubble extends StatelessWidget {
  const AiUserBubble({super.key, required this.message, this.onEdit});
  final AiMessage message;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: theme.accentColor.withValues(alpha: 0.14),
                borderRadius: const BorderRadiusDirectional.only(
                  topStart: Radius.circular(16),
                  topEnd: Radius.circular(16),
                  bottomStart: Radius.circular(16),
                  bottomEnd: Radius.circular(4),
                ),
                border: Border.all(color: theme.accentColor.withValues(alpha: 0.18)),
              ),
              child: SelectableText(message.text, style: theme.typography.body),
            ),
          ),
          if (onEdit != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Tooltip(
                message: l10n.aiEditMessage,
                child: IconButton(
                  icon: const Icon(FluentIcons.edit, size: 12),
                  onPressed: onEdit,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One tool the assistant ran, shown inside the steps list.
class _StepRow extends StatelessWidget {
  const _StepRow({required this.call, required this.result, required this.host});
  final AiToolCall call;
  final AiMessage? result;
  final AiToolHost host;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final title = aiLocalToolTitle(l10n, call.name) ?? mcpToolTitle(l10n, call.name) ?? host.title(call.name);
    final r = result;
    final Color color;
    final IconData icon;
    String? note;
    if (r == null) {
      color = theme.inactiveColor;
      icon = FluentIcons.processing;
    } else if (r.denied) {
      color = theme.resources.systemFillColorCaution;
      icon = FluentIcons.blocked2;
      note = l10n.aiStepDenied;
    } else if (r.isError) {
      color = theme.resources.systemFillColorCritical;
      icon = FluentIcons.error_badge;
      note = l10n.aiStepFailed;
    } else {
      color = theme.resources.systemFillColorSuccess;
      icon = FluentIcons.accept;
    }
    // Arguments are shown short; the full text can contain long ids.
    final args = call.args.entries
        .where((e) => !e.key.startsWith('_'))
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.only(top: 2), child: Icon(icon, size: 12, color: color)),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(children: [
                TextSpan(text: title, style: theme.typography.bodyStrong?.copyWith(fontSize: 12)),
                if (args.isNotEmpty)
                  TextSpan(
                      text: '  ${args.length > 90 ? '${args.substring(0, 90)}…' : args}',
                      style: theme.typography.caption),
                if (note != null)
                  TextSpan(text: '  $note', style: theme.typography.caption?.copyWith(color: color)),
                if (r?.durationMs != null)
                  TextSpan(text: '  ${r!.durationMs} ms', style: theme.typography.caption),
              ]),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// "N steps" chip that opens the list of tools used.
class AiStepsChip extends StatefulWidget {
  const AiStepsChip({super.key, required this.calls, required this.results, required this.host});
  final List<AiToolCall> calls;
  final Map<String, AiMessage> results;
  final AiToolHost host;

  @override
  State<AiStepsChip> createState() => _AiStepsChipState();
}

class _AiStepsChipState extends State<AiStepsChip> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final pending = widget.calls.any((c) => widget.results[c.id] == null);
    final failed = widget.calls.any((c) => widget.results[c.id]?.isError == true);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _open = !_open),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: context.aiSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.aiBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    pending
                        ? FluentIcons.processing
                        : failed
                            ? FluentIcons.warning
                            : FluentIcons.accept,
                    size: 11,
                    color: failed ? theme.resources.systemFillColorCaution : theme.accentColor,
                  ),
                  const SizedBox(width: 6),
                  Text(l10n.aiSteps(widget.calls.length), style: theme.typography.caption),
                  const SizedBox(width: 4),
                  Icon(_open ? FluentIcons.chevron_up : FluentIcons.chevron_down, size: 9),
                ],
              ),
            ),
          ),
        ),
        if (_open)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final c in widget.calls)
                  _StepRow(call: c, result: widget.results[c.id], host: widget.host),
              ],
            ),
          ),
      ],
    );
  }
}

/// A run of assistant output (text and tool steps) between two user messages.
class AiAssistantTurn extends StatelessWidget {
  const AiAssistantTurn({
    super.key,
    required this.turn,
    required this.results,
    required this.host,
    required this.live,
    this.status,
  });

  final List<AiMessage> turn; // assistant messages only
  final Map<String, AiMessage> results;
  final AiToolHost host;
  final bool live;
  final String? status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final children = <Widget>[];
    for (final m in turn) {
      final shown = AiFollowUps.strip(m.text);
      if (shown.trim().isNotEmpty) {
        children.add(AiMarkdown(shown));
      }
      if (m.toolCalls.isNotEmpty && AiSettings.showToolCalls) {
        children.add(AiStepsChip(calls: m.toolCalls, results: results, host: host));
      }
      if (m.interrupted && !(live && identical(m, turn.last))) {
        children.add(Text(l10n.aiCutOff, style: theme.typography.caption));
      }
    }
    if (live && AiSettings.showThinking) {
      final s = status;
      String? line;
      if (s != null && s.startsWith('retry:')) {
        line = l10n.aiRetrying(int.tryParse(s.substring(6)) ?? 1);
      } else if (s == 'compact') {
        line = l10n.aiCompacting;
      } else if (s != null) {
        line = l10n.aiStepRunning(aiLocalToolTitle(l10n, s) ?? mcpToolTitle(l10n, s) ?? host.title(s));
      } else if (turn.isEmpty || (turn.last.text.isEmpty && turn.last.toolCalls.isEmpty)) {
        line = l10n.aiThinking;
      }
      if (line != null) {
        children.add(Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 12, height: 12, child: ProgressRing(strokeWidth: 2)),
            const SizedBox(width: 8),
            Text(line, style: theme.typography.caption),
          ],
        ));
      }
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          margin: const EdgeInsets.only(right: 12, top: 2),
          decoration: BoxDecoration(
            color: theme.accentColor.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(FluentIcons.robot, size: 14, color: theme.accentColor),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < children.length; i++)
                Padding(padding: EdgeInsets.only(top: i == 0 ? 0 : 8), child: children[i]),
            ],
          ),
        ),
      ],
    );
  }
}

/// Small action row under the last answer.
class AiAnswerActions extends StatefulWidget {
  const AiAnswerActions({super.key, required this.text, required this.onRegenerate});
  final String text;
  final VoidCallback? onRegenerate;

  @override
  State<AiAnswerActions> createState() => _AiAnswerActionsState();
}

class _AiAnswerActionsState extends State<AiAnswerActions> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(left: 40),
      child: Wrap(
        spacing: 4,
        children: [
          Tooltip(
            message: _copied ? l10n.aiCopied : l10n.aiCopy,
            child: IconButton(
              icon: Icon(_copied ? FluentIcons.accept : FluentIcons.copy, size: 12),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: widget.text));
                if (!mounted) return;
                setState(() => _copied = true);
                Future<void>.delayed(const Duration(seconds: 2), () {
                  if (mounted) setState(() => _copied = false);
                });
              },
            ),
          ),
          if (widget.onRegenerate != null)
            Tooltip(
              message: l10n.aiRegenerate,
              child: IconButton(
                icon: const Icon(FluentIcons.refresh, size: 12),
                onPressed: widget.onRegenerate,
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Approval card ──────────────────────────────────────────────────────────

class AiApprovalCard extends StatefulWidget {
  const AiApprovalCard({super.key, required this.request, required this.approvals});
  final McpApprovalRequest request;
  final McpApprovals approvals;

  @override
  State<AiApprovalCard> createState() => _AiApprovalCardState();
}

class _AiApprovalCardState extends State<AiApprovalCard> {
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final left = widget.approvals.timeout.inSeconds -
        DateTime.now().difference(widget.request.createdAt).inSeconds;
    final careful = McpPolicy.carefulTools.contains(widget.request.tool);
    return Container(
      margin: const EdgeInsets.only(left: 40),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.aiSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.accentColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(FluentIcons.shield, size: 13, color: theme.accentColor),
              const SizedBox(width: 8),
              Expanded(child: Text(l10n.aiApprovalTitle, style: theme.typography.bodyStrong)),
              Text(l10n.mcpApprovalCountdown(left.clamp(0, 9999)), style: theme.typography.caption),
            ],
          ),
          const SizedBox(height: 8),
          Text(mcpChangeText(l10n, widget.request.change, widget.request.summary),
              style: theme.typography.body),
          if (careful) ...[
            const SizedBox(height: 8),
            InfoBar(
              title: Text(l10n.mcpApprovalCareful),
              severity: InfoBarSeverity.warning,
              isLong: true,
            ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              FilledButton(
                  onPressed: () => widget.approvals.decide(widget.request.id, McpDecision.once),
                  child: Text(l10n.mcpApprovalAllowOnce)),
              if (!careful)
                Button(
                    onPressed: () => widget.approvals.decide(widget.request.id, McpDecision.session),
                    child: Text(l10n.mcpApprovalAllowSession)),
              Button(
                  onPressed: () => widget.approvals.decide(widget.request.id, McpDecision.deny),
                  child: Text(l10n.mcpApprovalDeny)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Cards: setup, consent, errors ──────────────────────────────────────────

class AiNoticeCard extends StatelessWidget {
  const AiNoticeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.actions,
  });
  final IconData icon;
  final String title;
  final String body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.aiSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.aiBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, size: 16, color: theme.accentColor),
            const SizedBox(width: 10),
            Expanded(child: Text(title, style: theme.typography.subtitle)),
          ]),
          const SizedBox(height: 8),
          Text(body, style: theme.typography.body),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 8, children: actions),
        ],
      ),
    );
  }
}

class AiStarter {
  const AiStarter(this.title, this.area, this.prompt, this.icon);
  final String title;
  final String area;
  final String prompt;
  final IconData icon;
}

class AiStarterCard extends StatefulWidget {
  const AiStarterCard({super.key, required this.starter, required this.onTap, required this.enabled});
  final AiStarter starter;
  final VoidCallback onTap;
  final bool enabled;

  @override
  State<AiStarterCard> createState() => _AiStarterCardState();
}

class _AiStarterCardState extends State<AiStarterCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return MouseRegion(
      cursor: widget.enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.enabled ? widget.onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _hover && widget.enabled
                ? theme.accentColor.withValues(alpha: 0.08)
                : context.aiSurface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: _hover && widget.enabled
                    ? theme.accentColor.withValues(alpha: 0.5)
                    : context.aiBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: theme.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(widget.starter.icon, size: 15, color: theme.accentColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.starter.title,
                        style: theme.typography.bodyStrong, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(widget.starter.area, style: theme.typography.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Composer ───────────────────────────────────────────────────────────────

class AiComposer extends StatefulWidget {
  const AiComposer({
    super.key,
    required this.controller,
    required this.onOpenSettings,
  });
  final AiChatController controller;
  final VoidCallback onOpenSettings;

  @override
  State<AiComposer> createState() => _AiComposerState();
}

class _AiComposerState extends State<AiComposer> {
  final TextEditingController _text = TextEditingController();
  final FocusNode _focus = FocusNode();

  AiChatController get c => widget.controller;

  void _onFocus() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _text.text = c.draft;
    _focus.addListener(_onFocus);
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final t = _text.text;
    if (t.trim().isEmpty) return;
    if (await c.send(t)) {
      _text.clear();
      _focus.requestFocus();
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent) return KeyEventResult.ignored;
    if (e.logicalKey != LogicalKeyboardKey.enter && e.logicalKey != LogicalKeyboardKey.numpadEnter) {
      return KeyEventResult.ignored;
    }
    if (HardwareKeyboard.instance.isShiftPressed) return KeyEventResult.ignored; // newline
    // Enter that confirms an IME candidate must not send.
    final composing = _text.value.composing;
    if (composing.isValid && !composing.isCollapsed) return KeyEventResult.ignored;
    _send();
    return KeyEventResult.handled;
  }

  void _pickModel(AiProviderConfig p, String model) => c.selectModel(p.id, model);

  Widget _effortChip(AppLocalizations l10n, FluentThemeData theme) {
    final p = c.activeProvider;
    if (p == null) return const SizedBox.shrink();
    final cur = AiSettings.effort;
    String label(AiEffort? e) => switch (e) {
          null => l10n.aiEffortAuto,
          AiEffort.off => l10n.aiEffortOff,
          AiEffort.low => l10n.aiEffortLow,
          AiEffort.medium => l10n.aiEffortMedium,
          AiEffort.high => l10n.aiEffortHigh,
        };
    return Tooltip(
      message: l10n.aiEffortHint,
      child: DropDownButton(
        title: Text('${l10n.aiEffortLabel}: ${label(cur)}', style: theme.typography.caption),
        leading: const Icon(FluentIcons.lightbulb, size: 11),
        items: [
          for (final e in <AiEffort?>[null, ...AiEffort.values])
            MenuFlyoutItem(
              text: Text(label(e)),
              leading: e == cur ? const Icon(FluentIcons.check_mark, size: 11) : const SizedBox(width: 11),
              onPressed: () {
                AiSettings.setValue('effort', e?.name ?? '');
                setState(() {});
              },
            ),
        ],
      ),
    );
  }

  Widget _modelChip(AppLocalizations l10n, FluentThemeData theme) {
    final p = c.activeProvider;
    final model = c.activeModel;
    if (p == null) return const SizedBox.shrink();
    final items = <MenuFlyoutItemBase>[];
    for (final prov in c.providers.providers) {
      if (prov.models.isEmpty) continue;
      items.add(MenuFlyoutItem(
        text: Text(prov.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        onPressed: null,
      ));
      for (final m in prov.models) {
        items.add(MenuFlyoutItem(
          text: Text(m),
          leading: prov.id == p.id && m == model ? const Icon(FluentIcons.check_mark, size: 11) : const SizedBox(width: 11),
          onPressed: () => _pickModel(prov, m),
        ));
      }
    }
    final label = model.isEmpty ? p.name : model;
    return Tooltip(
      message: '${p.name} · ${l10n.aiChangeModel}',
      child: DropDownButton(
        title: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 220),
          child: Text(label, overflow: TextOverflow.ellipsis, style: theme.typography.caption),
        ),
        leading: Icon(p.isLocal ? FluentIcons.pc1 : FluentIcons.cloud, size: 11),
        items: items.isEmpty
            ? [MenuFlyoutItem(text: Text(l10n.aiSettingsButton), onPressed: widget.onOpenSettings)]
            : items,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final blocked = c.block != AiBlock.none;
    final p = c.activeProvider;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 10),
          decoration: BoxDecoration(
            color: context.aiSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _focus.hasFocus
                  ? theme.accentColor.withValues(alpha: 0.7)
                  : context.aiBorder,
              width: _focus.hasFocus ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Focus(
                onKeyEvent: _onKey,
                child: TextBox(
                  controller: _text,
                  focusNode: _focus,
                  enabled: !blocked,
                  minLines: 3,
                  maxLines: 10,
                  autofocus: true,
                  placeholder: l10n.aiComposerHint,
                  padding: const EdgeInsets.fromLTRB(2, 6, 2, 6),
                  // fluent's TextBox keeps its stroke and focus underline unless a
                  // non-null (empty) border is passed for both decorations.
                  decoration: WidgetStateProperty.all(const BoxDecoration(
                    color: Color(0x00000000),
                    border: Border.fromBorderSide(BorderSide.none),
                  )),
                  foregroundDecoration: WidgetStateProperty.all(const BoxDecoration(
                    border: Border.fromBorderSide(BorderSide.none),
                  )),
                  textInputAction: TextInputAction.newline,
                  keyboardType: TextInputType.multiline,
                  onChanged: (v) {
                    c.draft = v;
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (p == null)
                            Button(
                              onPressed: widget.onOpenSettings,
                              child: Row(mainAxisSize: MainAxisSize.min, children: [
                                const Icon(FluentIcons.plug_connected, size: 11),
                                const SizedBox(width: 6),
                                Text(l10n.aiSetupConnectChip, style: theme.typography.caption),
                              ]),
                            )
                          else ...[
                            _modelChip(l10n, theme),
                            _effortChip(l10n, theme),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (c.running)
                    Tooltip(
                      message: l10n.aiStop,
                      child: FilledButton(
                        onPressed: c.stop,
                        child: const Icon(FluentIcons.stop_solid, size: 12),
                      ),
                    )
                  else
                    Tooltip(
                      message: l10n.aiSend,
                      child: FilledButton(
                        onPressed: blocked || _text.text.trim().isEmpty ? null : _send,
                        child: const Icon(FluentIcons.send, size: 12),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        if (p != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              p.isLocal ? l10n.aiPrivacyLocal : l10n.aiPrivacyRemote(p.name),
              style: theme.typography.caption?.copyWith(color: theme.inactiveColor, fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}

// ─── History panel ──────────────────────────────────────────────────────────

class AiHistoryPanel extends StatefulWidget {
  const AiHistoryPanel({super.key, required this.controller, required this.onClose});
  final AiChatController controller;
  final VoidCallback onClose;

  @override
  State<AiHistoryPanel> createState() => _AiHistoryPanelState();
}

class _AiHistoryPanelState extends State<AiHistoryPanel> {
  final TextEditingController _search = TextEditingController();
  Set<String> _hits = {};
  Timer? _debounce;

  void _onSearch(String v) {
    setState(() {});
    _debounce?.cancel();
    if (v.trim().length < 2) {
      _hits = {};
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 250), () async {
      final q = v;
      final found = await widget.controller.searchChats(q);
      if (mounted && _search.text == q) setState(() => _hits = found);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _delete(AiChatSummary s) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.aiDeleteChatTitle),
        content: Text(l10n.aiDeleteChatBody),
        actions: [
          Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiHistoryDelete)),
        ],
      ),
    );
    if (ok == true) await widget.controller.deleteChat(s.id);
  }

  Future<void> _rename(AiChatSummary s) async {
    final l10n = AppLocalizations.of(context)!;
    final box = TextEditingController(text: s.title);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.aiHistoryRename),
        content: TextBox(controller: box, autofocus: true, maxLength: 80, onSubmitted: (_) => Navigator.of(ctx).pop(true)),
        actions: [
          Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiProviderSave)),
        ],
      ),
    );
    if (ok == true) await widget.controller.renameChat(s.id, box.text);
    box.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final q = _search.text.trim().toLowerCase();
        final items = [
          for (final s in widget.controller.history)
            if (q.isEmpty || s.title.toLowerCase().contains(q) || _hits.contains(s.id)) s,
        ]..sort((a, b) {
            if (a.pinned != b.pinned) return a.pinned ? -1 : 1; // pinned first
            return b.updated.compareTo(a.updated);
          });
        return Container(
          width: 300,
          decoration: BoxDecoration(
            color: theme.micaBackgroundColor,
            border: Border(left: BorderSide(color: context.aiBorder)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 6, 6),
                child: Row(children: [
                  Expanded(child: Text(l10n.aiHistory, style: theme.typography.bodyStrong)),
                  IconButton(icon: const Icon(FluentIcons.chrome_close, size: 11), onPressed: widget.onClose),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextBox(
                  controller: _search,
                  placeholder: l10n.aiHistorySearch,
                  prefix: const Padding(
                      padding: EdgeInsetsDirectional.only(start: 8), child: Icon(FluentIcons.search, size: 12)),
                  onChanged: _onSearch,
                ),
              ),
              if (!AiSettings.saveHistory)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(l10n.aiHistoryOff, style: theme.typography.caption),
                ),
              Expanded(
                child: items.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(l10n.aiHistoryEmpty, style: theme.typography.caption),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(6),
                        itemCount: items.length,
                        itemBuilder: (context, i) {
                          final s = items[i];
                          final current = s.id == widget.controller.conversation.id;
                          return HoverButton(
                            onPressed: () => widget.controller.openChat(s.id),
                            builder: (context, states) => Container(
                              padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                              margin: const EdgeInsets.symmetric(vertical: 1),
                              decoration: BoxDecoration(
                                color: current
                                    ? theme.accentColor.withValues(alpha: 0.14)
                                    : states.isHovered
                                        ? theme.resources.subtleFillColorSecondary
                                        : null,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(children: [
                                Expanded(
                                  child: Text(
                                    s.title.isEmpty ? l10n.aiUntitledChat : s.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.typography.body,
                                  ),
                                ),
                                if (s.pinned && !(states.isHovered || current))
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Icon(FluentIcons.pinned, size: 10, color: theme.inactiveColor),
                                  ),
                                if (states.isHovered || current) ...[
                                  Tooltip(
                                    message: s.pinned ? l10n.aiHistoryUnpin : l10n.aiHistoryPin,
                                    child: IconButton(
                                        icon: Icon(s.pinned ? FluentIcons.pinned : FluentIcons.pin, size: 11),
                                        onPressed: () => widget.controller.togglePin(s.id)),
                                  ),
                                  IconButton(
                                      icon: const Icon(FluentIcons.edit, size: 11),
                                      onPressed: () => _rename(s)),
                                  IconButton(
                                      icon: const Icon(FluentIcons.delete, size: 11),
                                      onPressed: () => _delete(s)),
                                ],
                              ]),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
