import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';

import '../ai_chat_controller.dart';

/// Title-bar button that opens the assistant (and returns from it).
class AiTitleButton extends StatefulWidget {
  const AiTitleButton({
    super.key,
    required this.isDark,
    required this.selected,
    required this.onPressed,
    this.compact = false,
  });

  final bool isDark;
  final bool selected;
  final VoidCallback onPressed;

  /// Icon only (narrow windows).
  final bool compact;

  @override
  State<AiTitleButton> createState() => _AiTitleButtonState();
}

class _AiTitleButtonState extends State<AiTitleButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final accent = FluentTheme.of(context).accentColor;
    final base = widget.isDark ? Colors.white : Colors.black;
    final approvals = AiChatController.instance.approvals;
    return Tooltip(
      message: l10n.aiButtonTooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: EdgeInsets.symmetric(horizontal: widget.compact ? 6 : 10, vertical: 5),
            decoration: BoxDecoration(
              color: widget.selected
                  ? accent.withValues(alpha: 0.18)
                  : _hover
                      ? base.withValues(alpha: widget.isDark ? 0.1 : 0.05)
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListenableBuilder(
                  listenable: approvals ?? ValueNotifier(0),
                  builder: (context, _) {
                    final waiting = approvals != null && approvals.pending.isNotEmpty;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(FluentIcons.robot,
                            size: 14, color: widget.selected ? accent : base.withValues(alpha: 0.75)),
                        if (waiting)
                          Positioned(
                            right: -3,
                            top: -3,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                if (!widget.compact) ...[
                  const SizedBox(width: 6),
                  Text(
                    l10n.aiButtonLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: widget.selected ? accent : base.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
