import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/app_design.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/controller/data_controllers/overview_data_controller.dart';
import 'package:screentime/tray/tray_entry.dart';

/// The quick view shown when the tray icon is clicked. Read-only: everything
/// that changes a setting or a limit happens in the full app, behind its gates.
class TrayPanel extends StatefulWidget {
  /// Opens the full app, on the section at [index] when given.
  final void Function(int? index) onOpen;

  /// The tray menu's rows, offered under "Options".
  final List<TrayEntry> menu;
  final void Function(String key) onSelect;
  final VoidCallback onClose;

  const TrayPanel({
    super.key,
    required this.onOpen,
    required this.menu,
    required this.onSelect,
    required this.onClose,
  });

  @override
  State<TrayPanel> createState() => _TrayPanelState();
}

class _TrayPanelState extends State<TrayPanel> {
  // Rows of the app list that show before it scrolls (a half row peeks out).
  static const double _appListMaxHeight = 190;
  static const int _limitCount = 3;

  // Kept between openings so the popup appears with content, not a spinner.
  static OverviewData? _last;

  OverviewData? _data = _last;
  bool _failed = false;
  bool _options = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => _load());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final data =
          await DailyOverviewData().fetchTodayOverview(publicOnly: true);
      _last = data;
      if (mounted) {
        setState(() {
          _data = data;
          _failed = false;
        });
      }
    } catch (e) {
      debugPrint('⚠️ Tray panel could not load today: $e');
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // The window follows the content's height; scrolling only kicks in where a
    // small display or large text leaves no room.
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(AppDesign.spacingMd),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(theme, l10n),
            const SizedBox(height: AppDesign.spacingSm),
            // Scrolls on its own so the actions below stay in reach.
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _options
                      ? [_optionList(l10n)]
                      : _summary(context, theme, l10n),
                ),
              ),
            ),
            if (!_options) ...[
              const SizedBox(height: AppDesign.spacingMd),
              _actions(context, l10n),
            ],
          ],
        ),
      ),
    );
  }

  Widget _header(FluentThemeData theme, AppLocalizations l10n) {
    return Row(
      children: [
        const SizedBox(width: AppDesign.spacingXs),
        Image.asset('assets/icons/logo.png', width: 20, height: 20),
        const SizedBox(width: AppDesign.spacingSm),
        Expanded(child: Text('Scolect', style: theme.typography.bodyStrong)),
        _IconAction(
          // Not a cross while open: that one closes the whole popup.
          icon: _options ? FluentIcons.back : FluentIcons.more,
          label: l10n.trayOptions,
          onPressed: () => setState(() => _options = !_options),
        ),
        const SizedBox(width: AppDesign.spacingXs),
        _IconAction(
          icon: FluentIcons.chrome_close,
          label: l10n.closeButton,
          onPressed: widget.onClose,
        ),
      ],
    );
  }

  List<Widget> _summary(
      BuildContext context, FluentThemeData theme, AppLocalizations l10n) {
    final design = AppDesign.of(context);
    final data = _data;

    final apps = data?.topApplications
            .where((a) => a.isVisible && a.screenTime > Duration.zero)
            .toList() ??
        [];
    apps.sort((a, b) => b.screenTime.compareTo(a.screenTime));
    final topApps = apps;

    final limits = [...?data?.applicationLimits]
      ..removeWhere((a) => a.dailyLimit <= Duration.zero)
      ..sort((a, b) => b.percentageOfLimit.compareTo(a.percentageOfLimit));

    final average = data?.averageScreenTime.inSeconds ?? 0;
    final ofAverage =
        average > 0 ? data!.totalScreenTime.inSeconds / average : 0.0;

    final update = widget.menu.where((e) => e.key == 'do_update').firstOrNull;

    return [
      if (update != null) ...[
        Button(
          onPressed: () => widget.onSelect(update.key!),
          child:
              Text(update.label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        const SizedBox(height: AppDesign.spacingSm),
      ],
      _Card(
        children: [
          Text(l10n.todaysScreenTime, style: theme.typography.caption),
          Text(
            data?.formattedTotalScreenTime ?? '—',
            style: theme.typography.title!
                .copyWith(fontSize: 32, fontFeatures: _tabular),
          ),
          const SizedBox(height: AppDesign.spacingSm),
          _Bar(fraction: ofAverage, color: design.primaryAccent, height: 6),
          const SizedBox(height: AppDesign.spacingXs),
          Text(
            '${l10n.dailyAverage}: ${data?.formattedAverageScreenTime ?? '—'}',
            style: theme.typography.caption,
          ),
        ],
      ),
      const SizedBox(height: AppDesign.spacingSm),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _Stat(
                label: l10n.productiveTime,
                value: data?.formattedProductiveTime ?? '—',
              ),
            ),
            const SizedBox(width: AppDesign.spacingSm),
            Expanded(
              child: _Stat(
                label: l10n.focusSessions,
                value: data?.focusSessions.toString() ?? '—',
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppDesign.spacingSm),
      _Card(
        children: [
          Text(l10n.topApplications, style: theme.typography.bodyStrong),
          if (topApps.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppDesign.spacingSm),
              child: Text(
                data == null && !_failed
                    ? '…'
                    : l10n.noApplicationDataAvailable,
                style: theme.typography.caption,
              ),
            )
          else
            // Every app, scrolling on its own so the popup keeps its height.
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _appListMaxHeight),
              child: SingleChildScrollView(
                // The scrollbar is drawn over the content, so leave it room.
                padding:
                    const EdgeInsetsDirectional.only(end: AppDesign.spacingMd),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final app in topApps)
                      _UsageRow(
                        label: app.name,
                        value: app.formattedScreenTime,
                        // Against the busiest app, so small days still read.
                        fraction: app.screenTime.inSeconds /
                            topApps.first.screenTime.inSeconds,
                        color: design.primaryAccent,
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
      if (limits.isNotEmpty) ...[
        const SizedBox(height: AppDesign.spacingSm),
        _Card(
          children: [
            Text(l10n.navAlertsLimits, style: theme.typography.bodyStrong),
            for (final limit in limits.take(_limitCount))
              _UsageRow(
                label: limit.name,
                value:
                    '${limit.formattedActualUsage} / ${limit.formattedDailyLimit}',
                fraction:
                    limit.actualUsage.inSeconds / limit.dailyLimit.inSeconds,
                color: limit.actualUsage >= limit.dailyLimit
                    ? design.errorColor
                    : limit.actualUsage.inSeconds >=
                            limit.dailyLimit.inSeconds * 0.8
                        ? design.warningColor
                        : design.successColor,
              ),
          ],
        ),
      ],
    ];
  }

  Widget _actions(BuildContext context, AppLocalizations l10n) {
    final design = AppDesign.of(context);
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            // The dark theme's default is black text, hard to read on the
            // accent.
            style: ButtonStyle(
              foregroundColor: WidgetStatePropertyAll(
                  design.primaryAccent.computeLuminance() > 0.4
                      ? Colors.black
                      : Colors.white),
            ),
            onPressed: () => widget.onOpen(null),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Text(l10n.trayClickOpenApp,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ),
        ),
        const SizedBox(width: AppDesign.spacingSm),
        _IconAction(
          icon: FluentIcons.analytics_report,
          label: l10n.navReports,
          onPressed: () => widget.onOpen(3),
        ),
        const SizedBox(width: AppDesign.spacingXs),
        _IconAction(
          icon: FluentIcons.settings,
          label: l10n.navSettings,
          onPressed: () => widget.onOpen(6),
        ),
      ],
    );
  }

  Widget _optionList(AppLocalizations l10n) {
    return _Card(
      padding: AppDesign.spacingXs,
      children: [
        _OptionRow(label: l10n.navSettings, onPressed: () => widget.onOpen(6)),
        for (final entry in widget.menu)
          // "Show window" is the button on the summary.
          if (entry.isSeparator)
            const Divider()
          else if (entry.key != 'show_window')
            _OptionRow(
              label: entry.label,
              onPressed:
                  entry.disabled ? null : () => widget.onSelect(entry.key!),
            ),
      ],
    );
  }
}

const _tabular = [FontFeature.tabularFigures()];

BoxDecoration _surface(FluentThemeData theme) => BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(AppDesign.radiusLg),
      border: Border.all(color: theme.resources.cardStrokeColorDefault),
    );

class _Card extends StatelessWidget {
  final List<Widget> children;
  final double padding;

  const _Card({required this.children, this.padding = AppDesign.spacingMd});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: _surface(FluentTheme.of(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return _Card(
      children: [
        Text(value,
            style: theme.typography.bodyStrong!
                .copyWith(fontSize: AppDesign.fontXxl, fontFeatures: _tabular)),
        Text(label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.typography.caption),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  final double fraction;
  final Color color;
  final double height;

  const _Bar({required this.fraction, required this.color, this.height = 4});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height / 2);
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: height,
        child: ColoredBox(
          color: FluentTheme.of(context)
              .inactiveBackgroundColor
              .withValues(alpha: 0.6),
          child: FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: fraction.clamp(0.0, 1.0),
            child: DecoratedBox(
              decoration: BoxDecoration(color: color, borderRadius: radius),
            ),
          ),
        ),
      ),
    );
  }
}

class _UsageRow extends StatelessWidget {
  final String label;
  final String value;
  final double fraction;
  final Color color;

  const _UsageRow({
    required this.label,
    required this.value,
    required this.fraction,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppDesign.spacingSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.typography.body!
                        .copyWith(fontSize: AppDesign.fontMd)),
              ),
              const SizedBox(width: AppDesign.spacingSm),
              Text(value,
                  style: theme.typography.caption!
                      .copyWith(fontFeatures: _tabular)),
            ],
          ),
          const SizedBox(height: AppDesign.spacingXs),
          _Bar(fraction: fraction, color: color),
        ],
      ),
    );
  }
}

/// A square icon button. It carries its name for screen readers only: a tooltip
/// needs an overlay, which the popup does not have.
class _IconAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _IconAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      child: IconButton(
        icon: Padding(
          padding: const EdgeInsets.all(3),
          child: Icon(icon, size: AppDesign.fontLg),
        ),
        onPressed: onPressed,
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _OptionRow({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return HoverButton(
      onPressed: onPressed,
      builder: (context, states) => Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDesign.spacingSm, vertical: AppDesign.spacingSm),
        decoration: BoxDecoration(
          // Focus too, or keyboard users cannot tell which row they are on.
          color: (states.isHovered || states.isFocused) && onPressed != null
              ? theme.inactiveBackgroundColor
              : null,
          borderRadius: BorderRadius.circular(AppDesign.radiusSm),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: onPressed == null ? theme.typography.caption : null,
        ),
      ),
    );
  }
}
