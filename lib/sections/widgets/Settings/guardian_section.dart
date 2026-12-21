import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:intl/intl.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/UI sections/Guardian/guardian_dialogs.dart';
import 'package:screentime/sections/controller/services/app_blocking_service.dart';
import 'package:screentime/sections/controller/services/guardian_requests.dart';
import 'package:screentime/sections/controller/services/guardian_schedule.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';

/// Parental controls: guardian PIN, downtime windows, extra-time requests and
/// the activity log. Desktop only; the extension has no guardian.
class GuardianSection extends StatefulWidget {
  const GuardianSection({super.key});

  @override
  State<GuardianSection> createState() => _GuardianSectionState();
}

class _GuardianSectionState extends State<GuardianSection> {
  final _allowed = TextEditingController();
  GuardianService get _g => GuardianService.instance;
  GuardianDowntime get _down => GuardianDowntime.instance;

  @override
  void initState() {
    super.initState();
    _g.addListener(_changed);
    _down.addListener(_changed);
    GuardianRequests.instance.addListener(_changed);
    _allowed.text = _down.allowed.join(', ');
  }

  @override
  void dispose() {
    _g.removeListener(_changed);
    _down.removeListener(_changed);
    GuardianRequests.instance.removeListener(_changed);
    _allowed.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  Future<bool> _unlock() => GuardianPinDialog.ensureUnlocked(context);

  Future<void> _enable() async {
    final ok = await GuardianSetupDialog.show(context);
    if (ok && mounted) setState(() {});
  }

  /// The child asks for time for whatever was blocked last.
  Future<void> _askMoreTime() async {
    final l10n = AppLocalizations.of(context)!;
    final last = AppBlockingService().lastBlocked;
    final fresh = last != null &&
        DateTime.now().difference(last.at) < const Duration(minutes: 30);
    await displayInfoBar(context, builder: (ctx, close) {
      return InfoBar(
        title: Text(fresh
            ? l10n.guardianRequestSent
            : l10n.guardianAskMoreTimeNone),
        severity: fresh ? InfoBarSeverity.success : InfoBarSeverity.info,
        onClose: close,
      );
    });
    if (fresh) GuardianRequests.instance.submit(last.appId, last.name);
  }

  Future<void> _disable() async {
    if (!await _unlock()) return;
    _g.disable();
  }

  Future<void> _changePin() async {
    final l10n = AppLocalizations.of(context)!;
    final old = TextEditingController();
    final a = TextEditingController();
    final b = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => ContentDialog(
          constraints: const BoxConstraints(maxWidth: 380),
          title: Text(l10n.guardianChangePinTitle),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextBox(
                controller: old,
                obscureText: true,
                autofocus: true,
                placeholder: l10n.guardianCurrentPinPlaceholder),
            const SizedBox(height: 8),
            TextBox(
                controller: a,
                obscureText: true,
                placeholder: l10n.guardianNewPinPlaceholder),
            const SizedBox(height: 8),
            TextBox(
                controller: b,
                obscureText: true,
                placeholder: l10n.guardianConfirmPinPlaceholder),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(error!, style: TextStyle(color: Colors.red, fontSize: 12)),
            ],
          ]),
          actions: [
            Button(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.cancel)),
            FilledButton(
              onPressed: () {
                if (!GuardianService.isValidPin(a.text)) {
                  setLocal(() => error = l10n.guardianPinTooShort);
                } else if (a.text != b.text) {
                  setLocal(() => error = l10n.guardianPinMismatch);
                } else if (!_g.changePin(old.text, a.text)) {
                  final wait = _g.lockoutMinutesLeft;
                  setLocal(() => error = wait > 0
                      ? l10n.guardianPinLockedOut(wait)
                      : l10n.guardianPinWrong);
                } else {
                  Navigator.pop(ctx);
                }
              },
              child: Text(l10n.guardianSave),
            ),
          ],
        ),
      ),
    );
    old.dispose();
    a.dispose();
    b.dispose();
  }

  Future<void> _editWindow([DowntimeWindow? existing]) async {
    if (!await _unlock() || !mounted) return;
    final result = await showDialog<DowntimeWindow?>(
      context: context,
      builder: (_) => _WindowEditor(initial: existing),
    );
    if (result == null) return;
    final list = [..._down.windows];
    final i = list.indexWhere((w) => w.id == result.id);
    if (i >= 0) {
      list[i] = result;
    } else {
      list.add(result);
    }
    _down.saveWindows(list);
  }

  Future<void> _deleteWindow(DowntimeWindow w) async {
    if (!await _unlock()) return;
    _down.saveWindows([..._down.windows.where((x) => x.id != w.id)]);
  }

  Future<void> _saveAllowed() async {
    if (!await _unlock()) return;
    _down.saveAllowed([
      for (final s in _allowed.text.split(','))
        if (s.trim().isNotEmpty) s.trim(),
    ]);
  }

  String _time(int minute) =>
      '${(minute ~/ 60).toString().padLeft(2, '0')}:${(minute % 60).toString().padLeft(2, '0')}';

  String _dayNames(AppLocalizations l10n, Set<int> days) {
    final names = [
      l10n.guardianDayMon,
      l10n.guardianDayTue,
      l10n.guardianDayWed,
      l10n.guardianDayThu,
      l10n.guardianDayFri,
      l10n.guardianDaySat,
      l10n.guardianDaySun,
    ];
    return [for (var d = 1; d <= 7; d++) if (days.contains(d)) names[d - 1]]
        .join(' ');
  }

  String _describe(AppLocalizations l10n, TamperEvent e) {
    String amount() {
      final m = RegExp(r'\d+').firstMatch(e.detail);
      return m == null ? e.detail : '${m.group(0)} min';
    }

    return switch (e.kind) {
      'wrong_pin' => l10n.guardianLogWrongPin,
      'blocked_change' => e.detail.endsWith(' (sync)')
          ? l10n.guardianLogBlockedSync(
              e.detail.substring(0, e.detail.length - ' (sync)'.length))
          : l10n.guardianLogBlocked(e.detail),
      'clock_back' => l10n.guardianLogClockBack(amount()),
      'policy_edited' => l10n.guardianLogPolicyEdited,
      'gap' => l10n.guardianLogGap(amount()),
      'pin_changed' => l10n.guardianLogPinChanged,
      'enabled' => l10n.guardianLogEnabled,
      'disabled' => l10n.guardianLogDisabled,
      'recovered' => l10n.guardianLogRecovered,
      'override' => l10n.guardianLogOverride(e.detail),
      'quit' => l10n.guardianLogQuit,
      'clock_restored' => l10n.guardianLogClockRestored(amount()),
      _ => '${e.kind} ${e.detail}',
    };
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final managed = _g.isManaged;
    final unlocked = _g.isUnlocked;
    final status = !managed
        ? l10n.guardianStatusOff
        : unlocked
            ? l10n.guardianStatusUnlocked
            : l10n.guardianStatusLocked;
    final log = _g.tamperLog.reversed.take(30).toList();
    final fmt = DateFormat.yMd().add_jm();

    return SettingsCard(
      title: l10n.guardianSectionTitle,
      icon: FluentIcons.lock,
      trailing: Text(status, style: theme.typography.caption),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text(l10n.guardianIntro, style: theme.typography.caption),
        ),
        if (!managed)
          SettingRow(
            title: l10n.guardianEnableTitle,
            description: l10n.guardianEnableDescription,
            showDivider: false,
            control: FilledButton(
                onPressed: _enable, child: Text(l10n.guardianEnableAction)),
          )
        else ...[
          if (!unlocked)
            SettingRow(
              title: l10n.guardianAskMoreTimeTitle,
              description: l10n.guardianAskMoreTimeDescription,
              control: Button(
                onPressed: _askMoreTime,
                child: Text(l10n.guardianAskMoreTimeAction),
              ),
            ),
          SettingRow(
            title: unlocked ? l10n.guardianLockNow : l10n.guardianUnlockTitle,
            description: l10n.guardianUnlockDescription,
            control: unlocked
                ? Button(onPressed: _g.lock, child: Text(l10n.guardianLockNow))
                : FilledButton(
                    onPressed: _unlock, child: Text(l10n.guardianUnlockAction)),
          ),
          SettingRow(
            title: l10n.guardianChangePinTitle,
            description: l10n.guardianChangePinDescription,
            control: Button(
                onPressed: _changePin, child: Text(l10n.guardianChangePinTitle)),
          ),
          SettingRow(
            title: l10n.guardianSessionTitle,
            description: l10n.guardianSessionDescription,
            control: ComboBox<int>(
              value: _g.sessionMinutes,
              items: const [1, 5, 10, 15, 30]
                  .map((m) => ComboBoxItem(value: m, child: Text('$m min')))
                  .toList(),
              onChanged: (v) async {
                if (v == null || !await _unlock()) return;
                GuardianService.instance.setSessionMinutes(v);
              },
            ),
          ),
          SettingRow(
            title: l10n.guardianDowntimeTitle,
            description: l10n.guardianDowntimeDescription,
            control: ToggleSwitch(
              checked: _down.enabled,
              onChanged: (v) async {
                if (!await _unlock()) return;
                _down.setEnabled(v);
              },
            ),
          ),
          if (_down.windows.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 16, 8),
              child: Text(l10n.guardianDowntimeNoWindows,
                  style: theme.typography.caption),
            ),
          for (final w in _down.windows)
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 16, 8),
              child: Row(children: [
                Expanded(
                  child: Text(
                      '${w.name.isEmpty ? l10n.guardianDowntimeNameDefault : w.name}  ·  ${_dayNames(l10n, w.days)}  ·  ${_time(w.startMinute)}–${_time(w.endMinute)}'),
                ),
                Button(
                    onPressed: () => _editWindow(w),
                    child: Text(l10n.guardianDowntimeEditWindow)),
                const SizedBox(width: 6),
                Button(
                    onPressed: () => _deleteWindow(w),
                    child: Text(l10n.guardianDelete)),
              ]),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 16, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Button(
                  onPressed: () => _editWindow(),
                  child: Text(l10n.guardianDowntimeAddWindow)),
            ),
          ),
          SettingRow(
            title: l10n.guardianAllowedAppsTitle,
            description: l10n.guardianAllowedAppsDescription,
            control: SizedBox(
              width: 260,
              child: Row(children: [
                Expanded(child: TextBox(controller: _allowed)),
                const SizedBox(width: 6),
                Button(onPressed: _saveAllowed, child: Text(l10n.guardianSave)),
              ]),
            ),
          ),
          if (GuardianRequests.instance.pending.isNotEmpty)
            SettingRow(
              title: l10n.guardianRequestsTitle,
              description:
                  '${GuardianRequests.instance.pending.length}',
              control: FilledButton(
                onPressed: () => GuardianRequestsDialog.showPending(context),
                child: Text(l10n.guardianRequestsTitle),
              ),
            ),
          if (_g.clockOffsetMs > 0)
            SettingRow(
              title: l10n.guardianClockTitle,
              description: l10n.guardianClockDescription,
              control: Button(
                onPressed: () async {
                  if (!await _unlock()) return;
                  _g.resetClockCorrection();
                },
                child: Text(l10n.guardianClockReset),
              ),
            ),
          SettingRow(
            title: l10n.guardianLogTitle,
            description: l10n.guardianLogDescription,
            control: Button(
              onPressed: () async {
                if (!await _unlock()) return;
                _g.clearTamperLog();
              },
              child: Text(l10n.guardianLogClear),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 0, 16, 12),
            child: log.isEmpty
                ? Text(l10n.guardianLogEmpty, style: theme.typography.caption)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final e in log)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(children: [
                            SizedBox(
                              width: 150,
                              child: Text(fmt.format(e.time),
                                  style: theme.typography.caption),
                            ),
                            Expanded(child: Text(_describe(l10n, e))),
                          ]),
                        ),
                    ],
                  ),
          ),
          SettingRow(
            title: l10n.guardianDisableTitle,
            description: l10n.guardianDisableDescription,
            showDivider: false,
            control:
                Button(onPressed: _disable, child: Text(l10n.guardianDisableAction)),
          ),
        ],
      ],
    );
  }
}

class _WindowEditor extends StatefulWidget {
  const _WindowEditor({this.initial});
  final DowntimeWindow? initial;

  @override
  State<_WindowEditor> createState() => _WindowEditorState();
}

class _WindowEditorState extends State<_WindowEditor> {
  late final TextEditingController _name =
      TextEditingController(text: widget.initial?.name ?? '');
  late Set<int> _days = {...(widget.initial?.days ?? {1, 2, 3, 4, 5, 6, 7})};
  late int _start = widget.initial?.startMinute ?? 21 * 60;
  late int _end = widget.initial?.endMinute ?? 7 * 60;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  DateTime _asTime(int minute) => DateTime(2000, 1, 1, minute ~/ 60, minute % 60);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final names = [
      l10n.guardianDayMon,
      l10n.guardianDayTue,
      l10n.guardianDayWed,
      l10n.guardianDayThu,
      l10n.guardianDayFri,
      l10n.guardianDaySat,
      l10n.guardianDaySun,
    ];
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 460),
      title: Text(widget.initial == null
          ? l10n.guardianDowntimeAddWindow
          : l10n.guardianDowntimeEditWindow),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoLabel(
            label: l10n.guardianDowntimeName,
            child: TextBox(controller: _name),
          ),
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.guardianDowntimeDays,
            child: Wrap(spacing: 6, runSpacing: 6, children: [
              for (var d = 1; d <= 7; d++)
                ToggleButton(
                  checked: _days.contains(d),
                  onChanged: (v) => setState(() {
                    _days = {..._days};
                    v ? _days.add(d) : _days.remove(d);
                  }),
                  child: Text(names[d - 1]),
                ),
            ]),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: InfoLabel(
                label: l10n.guardianDowntimeFrom,
                child: TimePicker(
                  selected: _asTime(_start),
                  hourFormat: HourFormat.HH,
                  onChanged: (t) =>
                      setState(() => _start = t.hour * 60 + t.minute),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoLabel(
                label: l10n.guardianDowntimeTo,
                child: TimePicker(
                  selected: _asTime(_end),
                  hourFormat: HourFormat.HH,
                  onChanged: (t) =>
                      setState(() => _end = t.hour * 60 + t.minute),
                ),
              ),
            ),
          ]),
        ],
      ),
      actions: [
        Button(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel)),
        FilledButton(
          onPressed: _days.isEmpty || _start == _end
              ? null
              : () => Navigator.pop(
                    context,
                    DowntimeWindow(
                      id: widget.initial?.id ??
                          DateTime.now().microsecondsSinceEpoch.toString(),
                      name: _name.text.trim(),
                      days: _days,
                      startMinute: _start,
                      endMinute: _end,
                    ),
                  ),
          child: Text(l10n.guardianSave),
        ),
      ],
    );
  }
}
