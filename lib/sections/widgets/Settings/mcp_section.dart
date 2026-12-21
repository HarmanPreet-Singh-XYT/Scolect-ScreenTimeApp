import 'package:flutter/services.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:intl/intl.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_actions.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/mcp/mcp_audit_log.dart';
import 'package:screentime/mcp/mcp_categories.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';
import 'package:screentime/mcp/mcp_bundle_save_stub.dart'
    if (dart.library.io) 'package:screentime/mcp/mcp_bundle_save.dart';
import 'package:screentime/mcp/mcp_clients.dart';
import 'package:screentime/mcp/mcp_data.dart';
import 'package:screentime/mcp/mcp_features.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/mcp/mcp_server_stub.dart'
    if (dart.library.io) 'package:screentime/mcp/mcp_server.dart';
import 'package:screentime/mcp/mcp_tools.dart';
import 'package:screentime/mcp/mcp_write_tools.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';

// ============== AI ASSISTANTS (MCP) ==============
//
// Desktop-only. Controls the local MCP server (lib/mcp): on/off, port,
// assistant tokens, what data is visible, which tools are exposed and a log of
// recent calls. Separate from the browser-extension access settings.

class McpSection extends StatefulWidget {
  const McpSection({super.key});

  @override
  State<McpSection> createState() => _McpSectionState();
}

class _McpSectionState extends State<McpSection> {
  final McpServer _server = McpServer.instance;
  final McpClients _clients = McpClients.instance;
  final McpAuditLog _audit = McpAuditLog.instance;
  final McpChangeLog _changes = McpChangeLog.instance;
  final McpPolicy _policy = McpPolicy();
  final TextEditingController _originsController = TextEditingController();
  String? _originsError;
  String? _bundleMessage;
  late final TextEditingController _portController =
      TextEditingController(text: '${_policy.port}');
  late final List<(String, String, bool, String)> _tools = _toolList();
  final TextEditingController _toolSearch = TextEditingController();
  String _toolQuery = '';
  String? _portError;
  String? _connectClientId; // whose token the examples use
  bool _allChanges = false;
  bool _allActivity = false;
  bool _advanced = false;
  bool _history = false;

  @override
  void initState() {
    super.initState();
    _clients.load();
    _audit.load();
    _changes.load();
    _originsController.text = _policy.allowedOrigins.join(', ');
  }

  @override
  void dispose() {
    _portController.dispose();
    _toolSearch.dispose();
    _originsController.dispose();
    super.dispose();
  }

  List<(String, String, bool, String)> _toolList() {
    final reader = McpDataReader(AppStoreDataSource(), _policy);
    final features = AppFeatures();
    final writeTools = McpWriteTools(
      features: features,
      reader: reader,
      policy: _policy,
      actions: AppActions(),
      approvals: McpApprovals.instance,
      changes: _changes,
    );
    // So changes restored after a restart can be undone from this list too.
    _changes.resolver = writeTools.undoFrom;
    final tools = [
      ...McpTools(reader, _policy, features: features).build(),
      ...writeTools.build(),
    ];
    return [for (final t in tools) (t.name, t.title, !t.readOnly, t.group)];
  }

  void _set(String key, Object? value) {
    SettingsManager().updateSetting(key, value);
    if (key == 'mcp.autoOffMinutes') _server.rearmAutoOff();
    setState(() {});
  }

  /// Per-tool state is stored as 'on' / 'off' under `mcp.tools`.
  void _setToolState(String name, String state) {
    final current = SettingsManager().getSetting('mcp.tools');
    final next = <String, dynamic>{
      if (current is Map) ...Map<String, dynamic>.from(current),
      name: state,
    };
    _set('mcp.tools', next);
  }

  Future<void> _toggleEnabled(bool value) async {
    await _server.setEnabled(value);
    if (mounted) setState(() {});
  }

  Future<void> _applyPort(String text) async {
    final p = int.tryParse(text.trim());
    if (p == null || p < 1024 || p > 65535) {
      _portController.text = '${_policy.port}';
      setState(() => _portError = AppLocalizations.of(context)!.mcpPortInvalid);
      return;
    }
    _portError = null;
    await _server.restartWithPort(p);
    if (mounted) setState(() {});
  }

  Future<void> _pickFreePort() async {
    final p = await McpServer.findFreePort();
    if (p == null) return;
    _portController.text = '$p';
    await _applyPort('$p');
  }

  String get _url =>
      'http://127.0.0.1:${_server.port == 0 ? _policy.port : _server.port}/mcp';

  // Ready-to-paste settings. With a token they are complete; without one they
  // keep a placeholder.
  static String _claudeCodeCommand(String url, String token) =>
      'claude mcp add --transport http scolect $url --header "Authorization: Bearer $token"';
  static String _codexConfig(String url, {String? token}) =>
      '[mcp_servers.scolect]\nurl = "$url"\nbearer_token_env_var = "SCOLECT_MCP_TOKEN"'
      '${token == null ? '' : '\n\n# and in your shell:\nexport SCOLECT_MCP_TOKEN=$token'}';
  static String _jsonConfig(String url, String token) =>
      '{\n  "mcpServers": {\n    "scolect": {\n      "url": "$url",\n      "headers": { "Authorization": "Bearer $token" }\n    }\n  }\n}';

  // Product names, not translated. A connection's name decides which steps the
  // setup window shows.
  static const _claudeDesktop = 'Claude Desktop';
  static const _claudeCode = 'Claude Code';
  static const _codex = 'Codex';

  /// Opens the setup steps for [app], creating its connection first if needed.
  Future<void> _connect(String app) async {
    var client = _clients.clients.where((c) => c.name == app).firstOrNull;
    client ??= (await _clients.create(app))?.record;
    if (client == null || !mounted) return;
    await _showSetup(client.id);
  }

  Future<void> _connectOther() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.mcpUxOtherApp),
        // In a column so the field keeps its normal height instead of
        // stretching to fill the dialog.
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextBox(
              controller: controller,
              placeholder: l10n.mcpUxAppNameHint,
              maxLength: 40,
              autofocus: true,
              onSubmitted: (v) => Navigator.pop(ctx, v),
            ),
          ],
        ),
        actions: [
          Button(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.mcpCancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              child: Text(l10n.mcpCreate)),
        ],
      ),
    );
    // Not disposed here: the dialog is still animating out and would touch it.
    if (name == null || !mounted) return;
    final created = await _clients.create(name);
    if (created == null || !mounted) return;
    await _showSetup(created.record.id);
  }

  Future<void> _regenerate(McpClientRecord client) async {
    final l10n = AppLocalizations.of(context)!;
    if (!await _confirm(l10n.mcpNewTokenConfirmTitle(client.name),
        l10n.mcpNewTokenConfirmBody(client.name), l10n.mcpUxNewCode)) {
      return;
    }
    McpApprovals.instance.revokeClient(client.id); // old token's grants end too
    await _clients.regenerate(client.id);
  }

  Future<void> _remove(McpClientRecord client) async {
    final l10n = AppLocalizations.of(context)!;
    if (!await _confirm(l10n.mcpRevokeConfirmTitle(client.name),
        l10n.mcpRevokeConfirmBody(client.name), l10n.mcpUxRemove)) {
      return;
    }
    McpApprovals.instance.revokeClient(client.id);
    await _clients.revoke(client.id);
  }

  /// Numbered steps for one connected app. Stays open while the user follows
  /// them and says when the app first gets through.
  Future<void> _showSetup(String clientId) {
    final l10n = AppLocalizations.of(context)!;
    var copied = '';
    String? saved;
    return showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => ListenableBuilder(
          listenable: _clients,
          builder: (ctx, _) {
            final theme = FluentTheme.of(ctx);
            final client =
                _clients.clients.where((c) => c.id == clientId).firstOrNull;
            if (client == null) return const SizedBox.shrink();
            final token = _clients.tokenFor(clientId);
            final url = _url;
            final app = client.name;

            Widget copy(String id, String label, String text) => FilledButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: text));
                    setLocal(() => copied = id);
                  },
                  child: Text(copied == id ? l10n.mcpCopied : label),
                );

            final steps = <(String, Widget?)>[];
            String? details;
            if (token != null) {
              if (app == _claudeDesktop) {
                steps.addAll([
                  (
                    l10n.mcpUxDesktop1,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FilledButton(
                          onPressed: () async {
                            final message = await _saveBundle();
                            if (ctx.mounted) setLocal(() => saved = message);
                          },
                          child: Text(l10n.mcpUxSaveAddon),
                        ),
                        if (saved != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child:
                                Text(saved!, style: theme.typography.caption),
                          ),
                      ],
                    )
                  ),
                  (l10n.mcpUxDesktop2, null),
                  (
                    _server.port == McpPolicy.defaultPort
                        ? l10n.mcpUxDesktop3
                        : '${l10n.mcpUxDesktop3} ${l10n.mcpUxDesktopPort('${_server.port}')}',
                    copy('token', l10n.mcpUxCopyCode, token)
                  ),
                ]);
              } else if (app == _claudeCode) {
                details = _claudeCodeCommand(url, token);
                steps.addAll([
                  (
                    l10n.mcpUxTerm1,
                    copy('setup', l10n.mcpUxCopyCommand, details)
                  ),
                  (l10n.mcpUxTerm2, null),
                ]);
              } else if (app == _codex) {
                details = _codexConfig(url, token: token);
                steps.addAll([
                  (
                    l10n.mcpUxCopyStep,
                    copy('setup', l10n.mcpUxCopySettings, details)
                  ),
                  (l10n.mcpUxCodex2, null),
                  (l10n.mcpUxRestart(app), null),
                ]);
              } else {
                details = _jsonConfig(url, token);
                steps.addAll([
                  (
                    l10n.mcpUxCopyStep,
                    copy('setup', l10n.mcpUxCopySettings, details)
                  ),
                  (l10n.mcpUxOther2, null),
                  (l10n.mcpUxRestart(app), null),
                ]);
              }
              steps.add((l10n.mcpUxTry, null));
            }

            return ContentDialog(
              constraints: const BoxConstraints(maxWidth: 520),
              title: Text(l10n.mcpUxDialogTitle(app)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, step) in steps.indexed)
                      _step(theme, i + 1, step.$1, step.$2),
                    if (token != null)
                      Text(l10n.mcpUxPrivate, style: theme.typography.caption),
                    if (details != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Expander(
                          header: Text(l10n.mcpUxShowDetails),
                          content: SelectableText(details,
                              style: const TextStyle(
                                  fontFamily: 'monospace', fontSize: 12)),
                        ),
                      ),
                    const SizedBox(height: 12),
                    InfoBar(
                      title: Text(client.lastUsedAt == null
                          ? l10n.mcpUxWaiting
                          : l10n.mcpUxSuccess),
                      severity: client.lastUsedAt == null
                          ? InfoBarSeverity.info
                          : InfoBarSeverity.success,
                      isLong: true,
                    ),
                  ],
                ),
              ),
              actions: [
                Button(
                    onPressed: () => _regenerate(client),
                    child: Text(l10n.mcpUxNewCode)),
                FilledButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.mcpDone)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _step(FluentThemeData theme, int n, String text, Widget? action) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: theme.accentColor.withValues(alpha: 0.18),
                shape: BoxShape.circle),
            child: Text('$n',
                style: theme.typography.bodyStrong
                    ?.copyWith(color: theme.accentColor)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: theme.typography.body),
                if (action != null) ...[const SizedBox(height: 8), action],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirm(String title, String body, String action) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          Button(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.mcpCancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true), child: Text(action)),
        ],
      ),
    );
    return ok == true && mounted;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([_server, _clients, _audit, _changes]),
      builder: (context, _) {
        final enabled = _policy.enabled;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _startCard(l10n, theme),
            if (enabled) ...[
              const SizedBox(height: 12),
              _connectCard(l10n, theme),
              const SizedBox(height: 12),
              _seeCard(l10n, theme),
              const SizedBox(height: 12),
              _changeCard(l10n, theme),
              const SizedBox(height: 12),
              _historyCard(l10n, theme),
              const SizedBox(height: 12),
              SettingsCard(
                title: l10n.mcpUxAdvanced,
                icon: FluentIcons.settings,
                isExpanded: _advanced,
                onExpandToggle: () => setState(() => _advanced = !_advanced),
                children: [
                  _hint(theme, l10n.mcpUxAdvancedHint),
                  _portRow(l10n),
                  _autoOffRow(l10n),
                  SettingRow(
                    title: l10n.mcpCompactToolsTitle,
                    description: l10n.mcpCompactToolsDescription,
                    control: ToggleSwitch(
                      checked: _policy.compactTools,
                      onChanged: (v) => _set('mcp.compactTools', v),
                    ),
                  ),
                  _toolsGroup(l10n, theme),
                  _originsRow(l10n, theme),
                  _manualGroup(l10n, theme),
                ],
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _hint(FluentThemeData theme, String text) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
          child: Text(text, style: theme.typography.caption),
        ),
      );

  Widget _startCard(AppLocalizations l10n, FluentThemeData theme) {
    final failed = _server.lastBindError != null;
    final on = _policy.enabled && _server.isRunning;
    return SettingsCard(
      title: l10n.mcpUxTitle,
      icon: FluentIcons.chat,
      children: [
        _hint(theme, l10n.mcpUxIntro),
        SettingRow(
          title: l10n.mcpEnableTitle,
          description: l10n.mcpUxEnableDescription,
          control: ToggleSwitch(checked: on, onChanged: _toggleEnabled),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: SizedBox(
            width: double.infinity,
            child: InfoBar(
            title: Text(failed
                ? l10n.mcpUxStartFailed
                : (on ? l10n.mcpUxOn : l10n.mcpUxOff)),
            severity: failed
                ? InfoBarSeverity.error
                : (on ? InfoBarSeverity.success : InfoBarSeverity.info),
            isLong: true,
            action: failed
                ? Button(
                    onPressed: () async {
                      await _pickFreePort();
                      await _toggleEnabled(true);
                    },
                    child: Text(l10n.mcpUxFix),
                  )
                : null,
          ),
          ),
        ),
      ],
    );
  }

  Widget _connectCard(AppLocalizations l10n, FluentThemeData theme) {
    final fmt = DateFormat.yMd(l10n.localeName).add_jm();
    final list = _clients.clients;
    final full = list.length >= McpClients.maxClients;
    Widget appButton(String app, VoidCallback onPressed) => Button(
          // At the limit, only apps already on the list can be opened.
          onPressed:
              full && !list.any((c) => c.name == app) ? null : onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(app),
          ),
        );

    return SettingsCard(
      title: l10n.mcpUxConnectTitle,
      icon: FluentIcons.plug_connected,
      children: [
        _hint(theme, l10n.mcpUxConnectHint),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final app in [_claudeDesktop, _claudeCode, _codex])
                  appButton(app, () => _connect(app)),
                appButton(l10n.mcpUxOtherApp, _connectOther),
              ],
            ),
          ),
        ),
        if (full) _hint(theme, l10n.mcpClientLimitReached),
        if (list.isNotEmpty) ...[
          const SizedBox(height: 12),
          for (final c in list)
            SettingRow(
              title: c.name,
              description: c.lastUsedAt == null
                  ? l10n.mcpUxNotUsedYet
                  : l10n.mcpClientLastUsed(fmt.format(c.lastUsedAt!)),
              showDivider: false,
              control: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Button(
                      onPressed: () => _showSetup(c.id),
                      child: Text(l10n.mcpUxSetup)),
                  const SizedBox(width: 8),
                  Button(
                      onPressed: () => _remove(c),
                      child: Text(l10n.mcpUxRemove)),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _autoOffRow(AppLocalizations l10n) {
    return SettingRow(
      title: l10n.mcpAutoOffTitle,
      description: l10n.mcpAutoOffDescription,
      control: ComboBox<int>(
        value: const [0, 30, 60, 480].contains(_policy.autoOffMinutes)
            ? _policy.autoOffMinutes
            : 0,
        items: [
          ComboBoxItem(value: 0, child: Text(l10n.mcpAutoOffNever)),
          ComboBoxItem(value: 30, child: Text(l10n.mcpAutoOff30m)),
          ComboBoxItem(value: 60, child: Text(l10n.mcpAutoOff1h)),
          ComboBoxItem(value: 480, child: Text(l10n.mcpAutoOff8h)),
        ],
        onChanged: (v) => _set('mcp.autoOffMinutes', v ?? 0),
      ),
    );
  }

  Widget _changeCard(AppLocalizations l10n, FluentThemeData theme) {
    final writes = _policy.allowWrites;
    void choose(bool allow) {
      if (!allow) McpApprovals.instance.reset();
      _set('mcp.allowWrites', allow);
    }

    Widget choice(bool value, String title, String hint) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: RadioButton<bool>(
              value: value,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.typography.bodyStrong),
                  Text(hint, style: theme.typography.caption),
                ],
              ),
            ),
          ),
        );

    return SettingsCard(
      title: l10n.mcpUxChangeTitle,
      icon: FluentIcons.edit,
      children: [
        RadioGroup<bool>(
          groupValue: writes,
          onChanged: (v) => choose(v ?? false),
          child: Column(children: [
            choice(false, l10n.mcpUxViewOnly, l10n.mcpUxViewOnlyHint),
            choice(true, l10n.mcpUxAskFirst, l10n.mcpUxAskFirstHint),
          ]),
        ),
      ],
    );
  }

  Widget _portRow(AppLocalizations l10n) {
    return SettingRow(
      title: l10n.mcpPortTitle,
      description:
          _portError ?? '${l10n.mcpPortDescription} ${l10n.mcpPortChangeNote}',
      control: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 90,
            child: TextBox(
              controller: _portController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              maxLength: 5,
              onSubmitted: _applyPort,
            ),
          ),
          const SizedBox(width: 8),
          Button(onPressed: _pickFreePort, child: Text(l10n.mcpPickFreePort)),
        ],
      ),
    );
  }

  /// A collapsible section, so the page stays short; [open] sections start
  /// expanded.
  Widget _group(FluentThemeData theme, String title, List<Widget> children,
      {String? description, bool open = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Expander(
        initiallyExpanded: open,
        header: Text(title, style: theme.typography.bodyStrong),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (description != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(description, style: theme.typography.caption),
              ),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _toggleRow(String title, bool value, String key,
      {String? description}) {
    return SettingRow(
      title: title,
      description: description ?? '',
      showDivider: false,
      control: ToggleSwitch(checked: value, onChanged: (v) => _set(key, v)),
    );
  }

  Widget _seeCard(AppLocalizations l10n, FluentThemeData theme) {
    final stored = SettingsManager().getSetting('mcp.scope.rangeDays');
    final days = stored is num ? stored.toInt() : 30;
    bool on(String key) => SettingsManager().getSetting(key) == true;
    return SettingsCard(
      title: l10n.mcpUxSeeTitle,
      icon: FluentIcons.view,
      children: [
        SettingRow(
          title: l10n.mcpScopeRangeTitle,
          description: l10n.mcpScopeRangeDescription,
          control: ComboBox<int>(
            value: McpPolicy.rangeChoices.contains(days) ? days : 30,
            items: [
              ComboBoxItem(value: 7, child: Text(l10n.mcpRange7)),
              ComboBoxItem(value: 30, child: Text(l10n.mcpRange30)),
              ComboBoxItem(value: 90, child: Text(l10n.mcpRange90)),
              ComboBoxItem(value: 365, child: Text(l10n.mcpRange365)),
              ComboBoxItem(value: 0, child: Text(l10n.mcpRangeAll)),
            ],
            onChanged: (v) => _set('mcp.scope.rangeDays', v ?? 30),
          ),
        ),
        _toggleRow(l10n.mcpScopeApps, _policy.scopeApps, 'mcp.scope.apps',
            description: l10n.mcpUxAppsHint),
        _toggleRow(
            l10n.mcpScopeWebsites, _policy.scopeWebsites, 'mcp.scope.websites',
            description: l10n.mcpUxWebsitesHint),
        _toggleRow(l10n.mcpScopeFocus, _policy.scopeFocus, 'mcp.scope.focus',
            description: l10n.mcpUxFocusHint),
        _toggleRow(l10n.mcpScopeLimits, _policy.scopeLimits, 'mcp.scope.limits',
            description: l10n.mcpUxLimitsHint),
        const SizedBox(height: 8),
        _hint(theme, l10n.mcpUxMorePrivate),
        _toggleRow(l10n.mcpScopeTitles, on('mcp.scope.windowTitles'),
            'mcp.scope.windowTitles',
            description: l10n.mcpScopeTitlesDescription),
        _toggleRow(l10n.mcpScopeManual, on('mcp.scope.manualLog'),
            'mcp.scope.manualLog',
            description: l10n.mcpScopeManualDescription),
        _toggleRow(l10n.mcpScopeDevices, on('mcp.scope.devices'),
            'mcp.scope.devices',
            description: l10n.mcpScopeDevicesDescription),
        _toggleRow(l10n.mcpScopeHidden, _policy.includeHidden,
            'mcp.scope.hiddenCategories',
            description: l10n.mcpScopeHiddenDescription),
        _hint(theme, l10n.mcpPrivateNote),
      ],
    );
  }

  Widget _toolStateBox(AppLocalizations l10n, String name, bool write) {
    if (!write) {
      return ToggleSwitch(
        checked: _policy.toolSwitchedOn(name),
        onChanged: (v) => _setToolState(name, v ? 'on' : 'off'),
      );
    }
    return ComboBox<String>(
      value: _policy.toolState(name, write: true),
      items: [
        ComboBoxItem(value: 'off', child: Text(l10n.mcpToolStateOff)),
        ComboBoxItem(value: 'ask', child: Text(l10n.mcpToolStateAsk)),
        ComboBoxItem(value: 'on', child: Text(l10n.mcpToolStateOn)),
      ],
      onChanged: (v) => _setToolState(name, v ?? 'ask'),
    );
  }

  String _categoryTitle(AppLocalizations l10n, String id) => switch (id) {
        'overview' => l10n.mcpCatOverview,
        'apps' => l10n.mcpCatApps,
        'websites' => l10n.mcpCatWebsites,
        'limits' => l10n.mcpCatLimits,
        'focus' => l10n.mcpCatFocus,
        'organize' => l10n.mcpCatOrganize,
        'privacy' => l10n.mcpCatPrivacy,
        'insights' => l10n.mcpCatInsights,
        'time_log' => l10n.mcpCatTimeLog,
        'devices' => l10n.mcpCatDevices,
        'tracking' => l10n.mcpCatTracking,
        _ => id,
      };

  Widget _toolsGroup(AppLocalizations l10n, FluentThemeData theme) {
    final q = _toolQuery.trim().toLowerCase();
    bool matches((String, String, bool, String) t) =>
        q.isEmpty ||
        t.$1.toLowerCase().contains(q) ||
        (mcpToolTitle(l10n, t.$1) ?? t.$2).toLowerCase().contains(q);

    Widget row((String, String, bool, String) t) {
      final notes = <String>[
        t.$1,
        if (McpPolicy.carefulTools.contains(t.$1)) l10n.mcpToolOffByDefault,
        if (!_policy.groupAllowed(t.$4)) l10n.mcpToolNeedsScope,
      ];
      return SettingRow(
        title: mcpToolTitle(l10n, t.$1) ?? t.$2,
        description: notes.join('\n'),
        isSubSetting: true,
        showDivider: false,
        control: _toolStateBox(l10n, t.$1, t.$3),
      );
    }

    final visible = [
      for (final t in _tools)
        if ((!t.$3 || _policy.allowWrites) && matches(t)) t,
    ];
    final sections = <Widget>[];
    for (final c in kToolCategories) {
      final inCat = [
        for (final t in visible)
          if (toolCategoryOf(t.$1) == c.id) t
      ];
      if (inCat.isEmpty) continue;
      sections.add(Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Expander(
          // Searching opens everything that matches.
          key: ValueKey('${c.id}-${q.isEmpty}'),
          initiallyExpanded: q.isNotEmpty,
          header: Text('${_categoryTitle(l10n, c.id)} (${inCat.length})',
              style: theme.typography.body),
          content: Column(children: [for (final t in inCat) row(t)]),
        ),
      ));
    }
    return _group(
      theme,
      l10n.mcpToolsTitle,
      [
        TextBox(
          controller: _toolSearch,
          placeholder: l10n.mcpToolsSearch,
          prefix: const Padding(
            padding: EdgeInsetsDirectional.only(start: 8),
            child: Icon(FluentIcons.search, size: 12),
          ),
          onChanged: (v) => setState(() => _toolQuery = v),
        ),
        if (sections.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(l10n.mcpToolsNoMatch, style: theme.typography.caption),
          ),
        ...sections,
      ],
      description: l10n.mcpToolsDescription,
    );
  }

  static final RegExp _originPattern =
      RegExp(r'^https?://[A-Za-z0-9.\-]+(:\d{1,5})?$');

  void _applyOrigins(String text) {
    final parts = text
        .split(RegExp(r'[,\s]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.any((o) => !_originPattern.hasMatch(o))) {
      setState(() =>
          _originsError = AppLocalizations.of(context)!.mcpOriginsInvalid);
      return;
    }
    _originsError = null;
    _set('mcp.allowedOrigins', parts);
  }

  Widget _originsRow(AppLocalizations l10n, FluentThemeData theme) {
    return _group(
      theme,
      l10n.mcpOriginsTitle,
      [
        TextBox(
          controller: _originsController,
          placeholder: 'https://example.com',
          onSubmitted: _applyOrigins,
          onEditingComplete: () => _applyOrigins(_originsController.text),
        ),
        if (_originsError != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(_originsError!,
                style: theme.typography.caption
                    ?.copyWith(color: theme.resources.systemFillColorCritical)),
          ),
      ],
      description: l10n.mcpOriginsDescription,
    );
  }

  Widget _historyCard(AppLocalizations l10n, FluentThemeData theme) {
    return SettingsCard(
      title: l10n.mcpActivityTitle,
      icon: FluentIcons.history,
      isExpanded: _history,
      onExpandToggle: () => setState(() => _history = !_history),
      children: [
        if (_policy.allowWrites || _changes.entries.isNotEmpty)
          _changesGroup(l10n, theme),
        _activityGroup(l10n, theme),
      ],
    );
  }

  Widget _changesGroup(AppLocalizations l10n, FluentThemeData theme) {
    final fmt = DateFormat.Hms(l10n.localeName);
    final all = _changes.entries;
    final entries = (_allChanges ? all : all.take(10)).toList();
    return _group(
        theme,
        l10n.mcpChangesTitle,
        [
          if (entries.isEmpty)
            Text(l10n.mcpChangesEmpty, style: theme.typography.caption),
          for (final e in entries)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${fmt.format(e.time)}  ${e.clientName}: ${mcpChangeText(l10n, e.change, e.summary)}${e.noteCode == null ? '' : '\n${mcpUndoNoteText(l10n, e.noteCode!)}'}',
                      style: theme.typography.caption,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                  ),
                  if (e.undo != null)
                    e.undone
                        ? Text(l10n.mcpUndone, style: theme.typography.caption)
                        : Button(
                            onPressed: () => _changes.undo(e),
                            child: Text(l10n.mcpUndo)),
                ],
              ),
            ),
          if (all.length > 10)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HyperlinkButton(
                  onPressed: () => setState(() => _allChanges = !_allChanges),
                  child:
                      Text(_allChanges ? l10n.mcpShowFewer : l10n.mcpShowMore)),
            ),
        ],
        description: l10n.mcpChangesDescription,
        open: true);
  }

  Future<String> _saveBundle() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      return l10n.mcpBundleSaved(await saveMcpBundle());
    } catch (e) {
      return l10n.mcpBundleFailed('$e');
    }
  }

  Widget _snippet(FluentThemeData theme, String title, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: theme.typography.bodyStrong)),
              Button(
                onPressed: () => Clipboard.setData(ClipboardData(text: text)),
                child: Text(AppLocalizations.of(context)!.mcpCopy),
              ),
            ],
          ),
          const SizedBox(height: 4),
          SelectableText(text,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ],
      ),
    );
  }

  Widget _manualGroup(AppLocalizations l10n, FluentThemeData theme) {
    final url = _url;
    // Assistants whose token we can fill in; otherwise a placeholder.
    final withToken = [
      for (final c in _clients.clients)
        if (_clients.tokenFor(c.id) != null) c,
    ];
    // '' means the user chose the placeholder on purpose.
    final picked = _connectClientId == ''
        ? null
        : withToken.any((c) => c.id == _connectClientId)
            ? _connectClientId
            : (withToken.isEmpty ? null : withToken.first.id);
    final token = picked == null ? 'YOUR_TOKEN' : _clients.tokenFor(picked)!;
    return _group(
      theme,
      l10n.mcpUxManual,
      [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child:
              Text(l10n.mcpConnectTokenHint, style: theme.typography.caption),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text(l10n.mcpConnectChoose, style: theme.typography.bodyStrong),
              const SizedBox(width: 12),
              Flexible(
                child: ComboBox<String>(
                  isExpanded: true,
                  value: picked ?? '',
                  items: [
                    for (final c in withToken)
                      ComboBoxItem(
                          value: c.id,
                          child: Text(c.name, overflow: TextOverflow.ellipsis)),
                    ComboBoxItem(
                        value: '', child: Text(l10n.mcpConnectPlaceholder)),
                  ],
                  onChanged: (v) => setState(() => _connectClientId = v),
                ),
              ),
            ],
          ),
        ),
        _snippet(theme, l10n.mcpConnectCodex,
            _codexConfig(url, token: picked == null ? null : token)),
        _snippet(theme, l10n.mcpConnectClaudeCode,
            _claudeCodeCommand(url, token)),
        _snippet(theme, l10n.mcpConnectGeneric, _jsonConfig(url, token)),
        Text(l10n.mcpConnectDesktopNote, style: theme.typography.caption),
        const SizedBox(height: 8),
        Row(
          children: [
            Button(
                onPressed: () async {
                  final message = await _saveBundle();
                  if (mounted) setState(() => _bundleMessage = message);
                },
                child: Text(l10n.mcpBundleSave)),
            if (_bundleMessage != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: Text(_bundleMessage!,
                    style: theme.typography.caption,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2),
              ),
            ],
          ],
        ),
      ],
      description: l10n.mcpConnectDescription,
    );
  }

  Widget _activityGroup(AppLocalizations l10n, FluentThemeData theme) {
    final fmt = DateFormat.Hms(l10n.localeName);
    final allEvents = _audit.events;
    final events = (_allActivity ? allEvents : allEvents.take(10)).toList();
    return _group(theme, l10n.mcpActivityTitle, [
      _toggleRow(l10n.mcpActivityKeep, _policy.auditLogEnabled, 'mcp.auditLog'),
      if (events.isEmpty)
        Text(l10n.mcpActivityEmpty, style: theme.typography.caption)
      else
        for (final e in events)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Tooltip(
              // The full line, plus why a call failed.
              message: '${e.tool}'
                  '${e.argsSummary.isEmpty ? '' : ' (${e.argsSummary})'}'
                  '${e.ok || e.error == null ? '' : '\n${e.error}'}',
              child: Text(
                '${fmt.format(e.time)}  ${e.clientName}  ${mcpToolTitle(l10n, e.tool) ?? e.tool}'
                '${e.argsSummary.isEmpty ? '' : '  (${e.argsSummary})'}'
                '${e.ok ? '' : '  ✕'}',
                style: theme.typography.caption,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
      if (allEvents.length > 10)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: HyperlinkButton(
              onPressed: () => setState(() => _allActivity = !_allActivity),
              child: Text(_allActivity ? l10n.mcpShowFewer : l10n.mcpShowMore)),
        ),
      if (events.isNotEmpty)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: HyperlinkButton(
              onPressed: _audit.clear, child: Text(l10n.mcpActivityClear)),
        ),
    ]);
  }
}
