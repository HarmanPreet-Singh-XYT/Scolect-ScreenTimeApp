import 'package:screentime/ai/ui/ai_colors.dart';
import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:screentime/l10n/app_localizations.dart';

import '../ai_chat_controller.dart';
import '../ai_models.dart';
import '../ai_settings.dart';
import 'package:screentime/sections/help.dart' show buildFaqData;
import 'ai_chat_widgets.dart';
import 'ai_connect_guide.dart';
import 'ai_setup_wizard.dart';
import 'ai_markdown.dart' show AiFollowUps;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:screentime/main.dart' show mcpServerBuild;

/// Page index of the chat and of its settings in the desktop shell.
const int kAiChatIndex = 8;
const int kAiSettingsIndex = 9;

/// Where "Open AI settings" and the title-bar button navigate. The desktop
/// shell and the extension shell each install their own.
class AiNavigator {
  AiNavigator._();
  static void Function(int index)? goTo;
  static int Function()? currentIndex;
  static int previousIndex = 0;

  static void open(int index) => goTo?.call(index);
}

class AiChatPage extends StatefulWidget {
  const AiChatPage({super.key});

  @override
  State<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> {
  final AiChatController c = AiChatController.instance;
  final ScrollController _scroll = ScrollController();
  bool _stick = true;
  bool _showHistory = false;
  bool _ready = false;
  String? _setupNote;

  @override
  void initState() {
    super.initState();
    c.addListener(_onChange);
    _scroll.addListener(_onScroll);
    c.init().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    c.localeName = Localizations.localeOf(context).languageCode;
    c.faqs = buildFaqData(AppLocalizations.of(context)!);
  }

  @override
  void dispose() {
    c.removeListener(_onChange);
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final atBottom = _scroll.position.maxScrollExtent - _scroll.position.pixels < 80;
    if (atBottom != _stick) setState(() => _stick = atBottom);
  }

  String _convId = '';

  void _onChange() {
    if (!mounted) return;
    if (c.conversation.id != _convId) {
      // A different chat: start at its end.
      _convId = c.conversation.id;
      _stick = true;
    }
    setState(() {});
    if (_stick) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
      });
    }
  }

  static String _tokens(int n) => n >= 1000000
      ? '${(n / 1000000).toStringAsFixed(1)}M'
      : n >= 1000
          ? '${(n / 1000).toStringAsFixed(n >= 10000 ? 0 : 1)}k'
          : '$n';

  Future<void> _copyChat() async {
    final l10n = AppLocalizations.of(context)!;
    await Clipboard.setData(ClipboardData(text: c.exportMarkdown()));
    if (!mounted) return;
    await displayInfoBar(context, builder: (ctx, close) => InfoBar(title: Text(l10n.aiChatCopied), severity: InfoBarSeverity.success));
  }

  Future<void> _showSent() async {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    await showDialog<void>(
      context: context,
      builder: (ctx) => ContentDialog(
        constraints: const BoxConstraints(maxWidth: 640, maxHeight: 620),
        title: Text(l10n.aiSentTitle),
        content: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l10n.aiSentBody),
            const SizedBox(height: 12),
            if (c.lastSystem.isEmpty)
              Text(l10n.aiSentNothing, style: theme.typography.caption)
            else ...[
              Text(l10n.aiSentTools(c.lastToolNames.length), style: theme.typography.bodyStrong),
              const SizedBox(height: 4),
              Text(c.lastToolNames.join(', '), style: theme.typography.caption),
              const SizedBox(height: 12),
              Text(l10n.aiSentSystem, style: theme.typography.bodyStrong),
              const SizedBox(height: 4),
              SelectableText(c.lastSystem, style: theme.typography.caption),
            ],
          ]),
        ),
        actions: [Button(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.aiConnectClose))],
      ),
    );
  }

  void _openSettings({String? tab}) => AiNavigator.open(kAiSettingsIndex);

  void _dismissDisclaimer() {
    AiSettings.acknowledgeDisclaimer();
    setState(() {});
  }

  Future<void> _editLast() async {
    final l10n = AppLocalizations.of(context)!;
    final last = c.messages.lastWhere((m) => m.role == AiRole.user);
    final box = TextEditingController(text: last.text);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.aiEditMessage),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextBox(controller: box, autofocus: true, minLines: 2, maxLines: 8),
          const SizedBox(height: 8),
          Text(l10n.aiChangesNotUndone, style: FluentTheme.of(ctx).typography.caption),
        ]),
        actions: [
          Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiEditSend)),
        ],
      ),
    );
    if (ok == true) await c.editLastAndResend(box.text);
    box.dispose();
  }

  Future<void> _regenerate() async {
    final l10n = AppLocalizations.of(context)!;
    // A rerun may change things again; say so if the last answer already did.
    final lastUser = c.messages.lastIndexWhere((m) => m.role == AiRole.user);
    final changed = c.messages
        .skip(lastUser < 0 ? 0 : lastUser)
        .any((m) => m.role == AiRole.tool && !m.isError && !m.denied && c.host.isWrite(m.toolName ?? ''));
    if (changed) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => ContentDialog(
          title: Text(l10n.aiRegenerate),
          content: Text(l10n.aiChangesNotUndone),
          actions: [
            Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
            FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiRegenerate)),
          ],
        ),
      );
      if (ok != true) return;
    }
    await c.regenerate();
  }

  // ─── Pieces ───────────────────────────────────────────────────────────────

  Widget _topBar(AppLocalizations l10n, FluentThemeData theme) {
    final title = c.conversation.title.trim();
    final shown = c.hasMessages && title.isNotEmpty ? title : AiSettings.agentName;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 12, 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.aiBorder)),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(color: theme.accentColor.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(FluentIcons.robot, size: 13, color: theme.accentColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(shown, style: theme.typography.bodyStrong, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          if (AiSettings.showTokens && c.conversation.inputTokens + c.conversation.outputTokens > 0)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Tooltip(
                message: l10n.aiTokensUsed(_tokens(c.conversation.inputTokens + c.conversation.outputTokens)),
                child: Text(_tokens(c.conversation.inputTokens + c.conversation.outputTokens),
                    style: theme.typography.caption),
              ),
            ),
          Tooltip(
            message: l10n.aiPrivateChat,
            child: ToggleButton(
              checked: c.isPrivate,
              onChanged: c.running ? null : c.setPrivate,
              child: const Icon(FluentIcons.lock, size: 13),
            ),
          ),
          const SizedBox(width: 6),
          DropDownButton(
            buttonBuilder: (context, onOpen) => Tooltip(
              message: l10n.aiMoreMenu,
              child: Button(onPressed: onOpen, child: const Icon(FluentIcons.more, size: 13)),
            ),
            items: [
              MenuFlyoutItem(
                leading: const Icon(FluentIcons.copy, size: 13),
                text: Text(l10n.aiCopyChat),
                onPressed: c.hasMessages ? _copyChat : null,
              ),
              MenuFlyoutItem(
                leading: const Icon(FluentIcons.view, size: 13),
                text: Text(l10n.aiWhatIsSent),
                onPressed: _showSent,
              ),
            ],
          ),
          const SizedBox(width: 6),
          Tooltip(
            message: l10n.aiHistory,
            child: ToggleButton(
              checked: _showHistory,
              onChanged: (v) => setState(() => _showHistory = v),
              child: const Icon(FluentIcons.history, size: 13),
            ),
          ),
          const SizedBox(width: 6),
          Tooltip(
            message: l10n.aiNewChat,
            child: Button(
              onPressed: c.hasMessages || c.running ? c.newChat : null,
              child: const Icon(FluentIcons.add, size: 13),
            ),
          ),
          const SizedBox(width: 6),
          if (!kIsWeb && mcpServerBuild) ...[
            Tooltip(
              message: l10n.aiConnectLink,
              child: Button(
                onPressed: () => AiConnectGuide.show(context),
                child: const Icon(FluentIcons.link, size: 13),
              ),
            ),
            const SizedBox(width: 6),
          ],
          Tooltip(
            message: l10n.aiSettingsButton,
            child: Button(onPressed: _openSettings, child: const Icon(FluentIcons.settings, size: 13)),
          ),
        ],
      ),
    );
  }

  List<AiStarter> _starters(AppLocalizations l10n) => [
        AiStarter(l10n.aiStarterWeekTitle, l10n.aiStarterWeekArea, l10n.aiStarterWeekPrompt, FluentIcons.calendar),
        AiStarter(l10n.aiStarterDistractTitle, l10n.aiStarterDistractArea, l10n.aiStarterDistractPrompt, FluentIcons.blocked2),
        AiStarter(l10n.aiStarterLimitsTitle, l10n.aiStarterLimitsArea, l10n.aiStarterLimitsPrompt, FluentIcons.timer),
        AiStarter(l10n.aiStarterFocusTitle, l10n.aiStarterFocusArea, l10n.aiStarterFocusPrompt, FluentIcons.bullseye_target),
      ];

  /// Card explaining why the assistant cannot answer yet, with the way out.
  Widget? _blockNoticeOrNull(AppLocalizations l10n) {
    final block = c.block;
    final provider = c.activeProvider;
    if (block == AiBlock.noProvider) {
      return AiNoticeCard(
        icon: FluentIcons.plug_connected,
        title: l10n.aiSetupTitle,
        body: l10n.aiSetupBody,
        actions: [
          FilledButton(onPressed: () => AiSetupWizard.show(context), child: Text(l10n.aiWizardStart)),
          Button(onPressed: _openSettings, child: Text(l10n.aiSetupAdd)),
        ],
      );
    }
    if (block == AiBlock.noModel) {
      return AiNoticeCard(
        icon: FluentIcons.robot,
        title: l10n.aiNoModelTitle,
        body: l10n.aiNoModelBody,
        actions: [FilledButton(onPressed: _openSettings, child: Text(l10n.aiSettingsButton))],
      );
    }
    if (block == AiBlock.needsConsent && provider != null) {
      return AiNoticeCard(
        icon: FluentIcons.shield,
        title: l10n.aiConsentTitle(provider.name),
        body: l10n.aiConsentBody(provider.name),
        actions: [
          FilledButton(onPressed: c.grantConsent, child: Text(l10n.aiConsentAllow)),
          Button(onPressed: _openSettings, child: Text(l10n.aiConsentReview)),
        ],
      );
    }
    return null;
  }

  Widget _blockNotice(AppLocalizations l10n) => _blockNoticeOrNull(l10n) ?? const SizedBox.shrink();

  Widget _emptyState(AppLocalizations l10n, FluentThemeData theme) {
    final block = c.block;
    final starters = _starters(l10n);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: theme.accentColor.withValues(alpha: 0.15), shape: BoxShape.circle),
                child: Icon(FluentIcons.robot, size: 24, color: theme.accentColor),
              ),
              const SizedBox(height: 16),
              Text(l10n.aiGreeting, style: theme.typography.title, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(l10n.aiGreetingSub, style: theme.typography.body, textAlign: TextAlign.center),
              const SizedBox(height: 22),
              if (block != AiBlock.none)
                _blockNotice(l10n)
              else if (AiSettings.showStarters)
                LayoutBuilder(builder: (context, box) {
                  final wide = box.maxWidth > 520;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final s in starters)
                        SizedBox(
                          width: wide ? (box.maxWidth - 12) / 2 : box.maxWidth,
                          child: AiStarterCard(starter: s, enabled: !c.running, onTap: () => c.send(s.prompt)),
                        ),
                    ],
                  );
                }),
              if (!kIsWeb && mcpServerBuild) ...[
                const SizedBox(height: 14),
                HyperlinkButton(
                  onPressed: () => AiConnectGuide.show(context),
                  child: Text(l10n.aiConnectLink),
                ),
              ],
              if (_setupNote != null) ...[
                const SizedBox(height: 12),
                Text(_setupNote!, style: theme.typography.caption),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _messages(AppLocalizations l10n, FluentThemeData theme) {
    final msgs = c.messages;
    final results = {
      for (final m in msgs)
        if (m.role == AiRole.tool && m.toolCallId != null) m.toolCallId!: m,
    };
    final items = <Widget>[];
    var i = 0;
    var lastUserIndex = msgs.lastIndexWhere((m) => m.role == AiRole.user);
    while (i < msgs.length) {
      final m = msgs[i];
      if (m.role == AiRole.user) {
        items.add(AiUserBubble(
          message: m,
          onEdit: !c.running && i == lastUserIndex ? _editLast : null,
        ));
        i++;
        continue;
      }
      final turn = <AiMessage>[];
      while (i < msgs.length && msgs[i].role != AiRole.user) {
        if (msgs[i].role == AiRole.assistant) turn.add(msgs[i]);
        i++;
      }
      final isLast = i >= msgs.length;
      items.add(AiAssistantTurn(
        turn: turn,
        results: results,
        host: c.host,
        live: c.running && isLast,
        status: c.running && isLast ? c.status : null,
      ));
    }
    // The user's message was just sent and no reply exists yet.
    if (c.running && msgs.isNotEmpty && msgs.last.role == AiRole.user) {
      items.add(AiAssistantTurn(turn: const [], results: results, host: c.host, live: true, status: c.status));
    }

    if (c.isPrivate) {
      items.insert(0, Text(l10n.aiPrivateBanner, style: theme.typography.caption));
    }
    final approvals = c.approvals;
    if (approvals != null) {
      for (final r in approvals.pending) {
        items.add(AiApprovalCard(key: ValueKey('ap-${r.id}'), request: r, approvals: approvals));
      }
    }
    final blocked = c.block != AiBlock.none ? _blockNoticeOrNull(l10n) : null;
    if (blocked != null) items.add(blocked);
    if (c.toolsUnsupported) {
      items.add(InfoBar(title: Text(l10n.aiToolsUnsupported), severity: InfoBarSeverity.info, isLong: true));
    }
    final err = c.error;
    if (err != null) {
      items.add(InfoBar(
        title: Text(aiErrorText(l10n, err)),
        severity: InfoBarSeverity.error,
        isLong: true,
        action: Button(onPressed: err.kind == AiErrorKind.auth || err.kind == AiErrorKind.notFound ? _openSettings : c.retry,
            child: Text(err.kind == AiErrorKind.auth || err.kind == AiErrorKind.notFound ? l10n.aiSettingsButton : l10n.aiRetry)),
      ));
    }
    if (!c.running && msgs.isNotEmpty) {
      final lastAssistant = msgs.lastWhere((m) => m.role == AiRole.assistant, orElse: () => AiMessage(id: '', role: AiRole.tool));
      if (msgs.last.role != AiRole.user || err != null) {
        items.add(Row(children: [
          if (AiFollowUps.strip(lastAssistant.text).trim().isNotEmpty)
            AiAnswerActions(text: AiFollowUps.strip(lastAssistant.text), onRegenerate: _regenerate)
          else if (lastUserIndex >= 0)
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: Button(onPressed: _regenerate, child: Text(l10n.aiRegenerate)),
            ),
        ]));
      }
    }

    if (AiSettings.showFollowUps && !c.running && c.error == null && c.block == AiBlock.none && msgs.isNotEmpty && msgs.last.role == AiRole.assistant) {
      final ups = AiFollowUps.extract(msgs.last.text);
      if (ups.isNotEmpty) {
        items.add(Padding(
          padding: const EdgeInsets.only(left: 40),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (final u in ups) Button(onPressed: () => c.send(u), child: Text(u)),
          ]),
        ));
      }
    }

    return Stack(
      children: [
        ListView.separated(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (_, i) => Center(
            child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 820), child: items[i]),
          ),
        ),
        if (!_stick)
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0x33000000), blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: FilledButton(
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all(const CircleBorder()),
                    padding: WidgetStateProperty.all(const EdgeInsets.all(9)),
                  ),
                  onPressed: () => _scroll.animateTo(_scroll.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 200), curve: Curves.easeOut),
                  child: const Icon(FluentIcons.chevron_down, size: 12),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    return ScaffoldPage(
      padding: EdgeInsets.zero,
      content: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _topBar(l10n, theme),
                if (!AiSettings.disclaimerAcknowledged)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 820),
                        child: AiNoticeCard(
                          icon: FluentIcons.info,
                          title: l10n.aiDisclaimerTitle,
                          body: l10n.aiDisclaimerBody,
                          actions: [
                            FilledButton(
                              onPressed: _dismissDisclaimer,
                              child: Text(l10n.aiDisclaimerDismiss),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: !_ready
                      ? const Center(child: ProgressRing())
                      : c.hasMessages || c.running
                          ? _messages(l10n, theme)
                          : _emptyState(l10n, theme),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 14),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: AiComposer(controller: c, onOpenSettings: _openSettings),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_showHistory) AiHistoryPanel(controller: c, onClose: () => setState(() => _showHistory = false)),
        ],
      ),
    );
  }
}
