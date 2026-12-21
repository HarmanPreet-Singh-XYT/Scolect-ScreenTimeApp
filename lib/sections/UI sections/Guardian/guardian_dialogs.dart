import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/controller/services/guardian_requests.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';

/// Asks for the guardian PIN and opens a short unlocked session.
///
/// Security prompt: not dismissible by tapping outside.
class GuardianPinDialog extends StatefulWidget {
  const GuardianPinDialog({super.key, this.reason});

  /// Why the PIN is needed, shown under the title.
  final String? reason;

  /// Returns true when the device is not managed or the session is (or
  /// becomes) unlocked.
  static Future<bool> ensureUnlocked(BuildContext context,
      {String? reason}) async {
    final g = GuardianService.instance;
    if (!g.isManaged) return true;
    if (g.isUnlocked) {
      g.extendSession();
      return true;
    }
    // One PIN prompt at a time: a tray "Quit", a refused change and a
    // request can arrive together, and stacked identical dialogs are
    // confusing. Later callers wait for the one already on screen.
    final open = _inFlight;
    if (open != null) return open;
    final future = showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => GuardianPinDialog(reason: reason),
    ).then((v) => v == true);
    _inFlight = future;
    try {
      return await future;
    } finally {
      if (identical(_inFlight, future)) _inFlight = null;
    }
  }

  static Future<bool>? _inFlight;

  @override
  State<GuardianPinDialog> createState() => _GuardianPinDialogState();
}

class _GuardianPinDialogState extends State<GuardianPinDialog> {
  final _pin = TextEditingController();
  GuardianResult? _result;
  bool _busy = false;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || _pin.text.isEmpty) return;
    setState(() => _busy = true);
    // Key derivation is deliberately slow; let the spinner paint first.
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final r = GuardianService.instance.unlock(_pin.text);
    if (!mounted) return;
    if (r == GuardianResult.ok) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _busy = false;
      _result = r;
      _pin.clear();
    });
  }

  Future<void> _forgot() async {
    final ok = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _RecoverDialog(),
    );
    if (ok == true && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final minutes = GuardianService.instance.lockoutMinutesLeft;
    final lockedOut = minutes > 0;

    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 380),
      title: Row(children: [
        Icon(FluentIcons.lock, size: 20, color: theme.accentColor),
        const SizedBox(width: 12),
        Expanded(
          child: Text(l10n.guardianLockedTitle,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ),
      ]),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.reason ?? l10n.guardianLockedDescription),
          const SizedBox(height: 12),
          TextBox(
            controller: _pin,
            obscureText: true,
            autofocus: true,
            placeholder: l10n.guardianPinPlaceholder,
            onSubmitted: (_) => _submit(),
          ),
          if (_result == GuardianResult.wrong) ...[
            const SizedBox(height: 8),
            Text(l10n.guardianPinWrong,
                style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
          if (lockedOut) ...[
            const SizedBox(height: 8),
            Text(l10n.guardianPinLockedOut(minutes),
                style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
          if (GuardianService.instance.hasRecoveryCode) ...[
            const SizedBox(height: 8),
            HyperlinkButton(
              onPressed: _forgot,
              child: Text(l10n.guardianForgotPin),
            ),
          ],
        ],
      ),
      actions: [
        Button(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _busy || lockedOut ? null : _submit,
          child: _busy
              ? const SizedBox(width: 16, height: 16, child: ProgressRing(strokeWidth: 2))
              : Text(l10n.guardianUnlockAction),
        ),
      ],
    );
  }
}

class _RecoverDialog extends StatefulWidget {
  const _RecoverDialog();

  @override
  State<_RecoverDialog> createState() => _RecoverDialogState();
}

class _RecoverDialogState extends State<_RecoverDialog> {
  final _code = TextEditingController();
  final _pin = TextEditingController();
  final _pin2 = TextEditingController();
  String? _error;
  String? _freshCode;
  bool _busy = false;

  @override
  void dispose() {
    _code.dispose();
    _pin.dispose();
    _pin2.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    if (_busy) return;
    if (!GuardianService.isValidPin(_pin.text)) {
      setState(() => _error = l10n.guardianPinTooShort);
      return;
    }
    if (_pin.text != _pin2.text) {
      setState(() => _error = l10n.guardianPinMismatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final fresh = GuardianService.instance.recover(_code.text, _pin.text);
    if (!mounted) return;
    if (fresh == null) {
      final wait = GuardianService.instance.lockoutMinutesLeft;
      setState(() {
        _busy = false;
        _error = wait > 0
            ? l10n.guardianPinLockedOut(wait)
            : l10n.guardianRecoveryWrong;
      });
      return;
    }
    setState(() {
      _busy = false;
      _freshCode = fresh;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_freshCode != null) {
      return _CodeDialog(
        code: _freshCode!,
        onDone: () => Navigator.pop(context, true),
      );
    }
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 380),
      title: Text(l10n.guardianForgotPin),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextBox(
              controller: _code,
              autofocus: true,
              placeholder: l10n.guardianRecoveryEnterCode),
          const SizedBox(height: 8),
          TextBox(
              controller: _pin,
              obscureText: true,
              placeholder: l10n.guardianNewPinPlaceholder),
          const SizedBox(height: 8),
          TextBox(
              controller: _pin2,
              obscureText: true,
              placeholder: l10n.guardianConfirmPinPlaceholder),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
        ],
      ),
      actions: [
        Button(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel)),
        FilledButton(
          onPressed: _busy ? null : () => _submit(l10n),
          child: Text(l10n.guardianRecoveryAction),
        ),
      ],
    );
  }
}

class _CodeDialog extends StatefulWidget {
  const _CodeDialog({required this.code, required this.onDone});
  final String code;
  final VoidCallback onDone;

  @override
  State<_CodeDialog> createState() => _CodeDialogState();
}

class _CodeDialogState extends State<_CodeDialog> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopScope(
      canPop: false,
      child: ContentDialog(
      constraints: const BoxConstraints(maxWidth: 400),
      title: Text(l10n.guardianRecoveryTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.guardianRecoveryDescription),
          const SizedBox(height: 14),
          Center(
            child: SelectableText(
              widget.code,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: 2),
            ),
          ),
          const SizedBox(height: 14),
          Checkbox(
            checked: _saved,
            onChanged: (v) => setState(() => _saved = v ?? false),
            content: Text(l10n.guardianRecoverySaved),
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: _saved ? widget.onDone : null,
          child: Text(l10n.guardianDoneAction),
        ),
      ],
    ));
  }
}

/// First-time setup: choose a PIN, then show the one-time recovery code.
class GuardianSetupDialog extends StatefulWidget {
  const GuardianSetupDialog({super.key});

  static Future<bool> show(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => const GuardianSetupDialog(),
      ) ==
      true;

  @override
  State<GuardianSetupDialog> createState() => _GuardianSetupDialogState();
}

class _GuardianSetupDialogState extends State<GuardianSetupDialog> {
  final _pin = TextEditingController();
  final _pin2 = TextEditingController();
  String? _error;
  String? _code;
  bool _busy = false;

  @override
  void dispose() {
    _pin.dispose();
    _pin2.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    if (!GuardianService.isValidPin(_pin.text)) {
      setState(() => _error = l10n.guardianPinTooShort);
      return;
    }
    if (_pin.text != _pin2.text) {
      setState(() => _error = l10n.guardianPinMismatch);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final code = GuardianService.instance.enable(_pin.text);
    if (!mounted) return;
    if (code == null) {
      setState(() => _busy = false);
      return;
    }
    // Limits only mean something if they are enforced, not just reported.
    final s = SettingsManager();
    final current = s.getSetting('limitsAlerts.blockingBehavior');
    if (current != 'hard' && current != 'soft') {
      s.updateSetting('limitsAlerts.blockingBehavior', 'hard');
    }
    setState(() {
      _busy = false;
      _code = code;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_code != null) {
      return _CodeDialog(
          code: _code!, onDone: () => Navigator.pop(context, true));
    }
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 400),
      title: Text(l10n.guardianEnableTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.guardianEnableDescription),
          const SizedBox(height: 12),
          TextBox(
              controller: _pin,
              obscureText: true,
              autofocus: true,
              placeholder: l10n.guardianNewPinPlaceholder),
          const SizedBox(height: 8),
          TextBox(
              controller: _pin2,
              obscureText: true,
              placeholder: l10n.guardianConfirmPinPlaceholder,
              onSubmitted: (_) => _submit(l10n)),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
          const SizedBox(height: 12),
          Text(l10n.guardianAdminNote,
              style: FluentTheme.of(context).typography.caption),
        ],
      ),
      actions: [
        Button(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel)),
        FilledButton(
          onPressed: _busy ? null : () => _submit(l10n),
          child: Text(l10n.guardianEnableAction),
        ),
      ],
    );
  }
}

/// Lists waiting "more time" requests; the guardian picks how much.
class GuardianRequestsDialog extends StatelessWidget {
  const GuardianRequestsDialog({super.key});

  static bool _open = false;

  static Future<void> showPending(BuildContext context) async {
    if (_open || GuardianRequests.instance.pending.isEmpty) return;
    _open = true;
    try {
      await showDialog<void>(
        context: context,
        builder: (_) => const GuardianRequestsDialog(),
      );
    } finally {
      _open = false;
    }
  }

  Future<void> _grant(BuildContext context, OverrideRequest r,
      {Duration? extra, bool forToday = false}) async {
    final ok = await GuardianPinDialog.ensureUnlocked(context);
    if (!ok) return;
    await GuardianRequests.instance
        .approve(r.id, extra: extra, forToday: forToday);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: GuardianRequests.instance,
      builder: (context, _) {
        final list = GuardianRequests.instance.pending;
        if (list.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted && Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          });
        }
        return ContentDialog(
          constraints: const BoxConstraints(maxWidth: 460),
          title: Text(l10n.guardianRequestsTitle),
          content: list.isEmpty
              ? Text(l10n.guardianRequestsEmpty)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final r in list)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.guardianRequestWants(r.displayName),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            const SizedBox(height: 6),
                            Wrap(spacing: 8, runSpacing: 6, children: [
                              Button(
                                  onPressed: () => _grant(context, r,
                                      extra: const Duration(minutes: 15)),
                                  child: Text(l10n.guardianGrant15)),
                              Button(
                                  onPressed: () => _grant(context, r,
                                      extra: const Duration(hours: 1)),
                                  child: Text(l10n.guardianGrant60)),
                              Button(
                                  onPressed: () =>
                                      _grant(context, r, forToday: true),
                                  child: Text(l10n.guardianGrantToday)),
                              Button(
                                  onPressed: () =>
                                      GuardianRequests.instance.deny(r.id),
                                  child: Text(l10n.guardianDeny)),
                            ]),
                          ],
                        ),
                      ),
                  ],
                ),
          actions: [
            Button(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.cancel)),
          ],
        );
      },
    );
  }
}
