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

  Future<void> _addClient() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.mcpAddClient),
        // In a column so the field keeps its normal height instead of
        // stretching to fill the dialog.
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextBox(
              controller: controller,
              placeholder: l10n.mcpClientNameHint,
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
    await _showToken(created.token);
  }

  Future<void> _regenerate(McpClientRecord client) async {
    final l10n = AppLocalizations.of(context)!;
    if (!await _confirm(l10n.mcpNewTokenConfirmTitle(client.name),
        l10n.mcpNewTokenConfirmBody(client.name), l10n.mcpNewToken)) {
      return;
    }
    final id = client.id;
    McpApprovals.instance.revokeClient(id); // old token's grants end too
    final created = await _clients.regenerate(id);
    if (created == null || !mounted) return;
    await _showToken(created.token);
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

  Future<void> _showToken(String token) {
    final l10n = AppLocalizations.of(context)!;
    final url = _url;
    var copied = '';
    return showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => ContentDialog(
          title: Text(l10n.mcpTokenTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.mcpTokenBody),
              const SizedBox(height: 8),
              Text(l10n.mcpTokenKeepWarning,
                  style: FluentTheme.of(ctx).typography.caption),
              const SizedBox(height: 12),
              SelectableText(token,
                  style: const TextStyle(fontFamily: 'monospace')),
              const SizedBox(height: 16),
              // In the content, not the action row, so labels get room.
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (id, label, text) in [
                    ('token', l10n.mcpCopy, token),
                    (
                      'claude',
                      l10n.mcpCopyFor('Claude Code'),
                      _claudeCodeCommand(url, token)
                    ),
                    (
                      'codex',
                      l10n.mcpCopyFor('Codex'),
                      _codexConfig(url, token: token)
                    ),
                    ('json', l10n.mcpCopyJson, _jsonConfig(url, token)),
                  ])
                    Button(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: text));
                        setLocal(() => copied = id);
                      },
                      child: Text(copied == id ? l10n.mcpCopied : label),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            FilledButton(
                onPressed: () => Navigator.pop(ctx), child: Text(l10n.mcpDone)),
          ],
        ),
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
        return SettingsCard(
          title: l10n.mcpSectionTitle,
          icon: FluentIcons.shield,
          children: [
            SettingRow(
              title: l10n.mcpEnableTitle,
              description: l10n.mcpEnableDescription,
              showDivider: true,
              control: ToggleSwitch(
                  checked: enabled && _server.isRunning,
                  onChanged: _toggleEnabled),
            ),
            _statusLine(l10n, theme),
            if (enabled) ...[
              _portRow(l10n),
              SettingRow(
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
              ),
              SettingRow(
                title: l10n.mcpAllowWritesTitle,
                description: l10n.mcpAllowWritesDescription,
                control: ToggleSwitch(
                  checked: _policy.allowWrites,
                  onChanged: (v) {
                    if (!v) McpApprovals.instance.reset();
                    _set('mcp.allowWrites', v);
                  },
                ),
              ),
              SettingRow(
                title: l10n.mcpCompactToolsTitle,
                description: l10n.mcpCompactToolsDescription,
                control: ToggleSwitch(
                  checked: _policy.compactTools,
                  onChanged: (v) => _set('mcp.compactTools', v),
                ),
              ),
              _clientsGroup(l10n, theme),
              _scopeGroup(l10n, theme),
              _toolsGroup(l10n, theme),
              _originsRow(l10n, theme),
              _connectGroup(l10n, theme),
              if (_policy.allowWrites) _changesGroup(l10n, theme),
              _activityGroup(l10n, theme),
            ],
          ],
        );
      },
    );
  }

  Widget _statusLine(AppLocalizations l10n, FluentThemeData theme) {
    final String text;
    if (_server.lastBindError != null) {
      text = l10n.mcpStatusError(_server.lastBindError!);
    } else if (_server.isRunning) {
      text = l10n.mcpStatusRunning('${_server.port}');
    } else {
      text = l10n.mcpStatusStopped;
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Text(text, style: theme.typography.caption),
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

  Widget _clientsGroup(AppLocalizations l10n, FluentThemeData theme) {
    final fmt = DateFormat.yMd(l10n.localeName).add_jm();
    final list = _clients.clients;
    return _group(
        theme,
        l10n.mcpClientsTitle,
        [
          if (list.isEmpty)
            Text(l10n.mcpClientsEmpty, style: theme.typography.caption),
          for (final c in list)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  const Icon(FluentIcons.contact, size: 14),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.name, overflow: TextOverflow.ellipsis),
                        Text(
                          c.lastUsedAt == null
                              ? l10n.mcpClientNeverUsed
                              : l10n
                                  .mcpClientLastUsed(fmt.format(c.lastUsedAt!)),
                          style: theme.typography.caption,
                        ),
                      ],
                    ),
                  ),
                  if (_clients.tokenFor(c.id) != null) ...[
                    Button(
                        onPressed: () => _showToken(_clients.tokenFor(c.id)!),
                        child: Text(l10n.mcpShowToken)),
                    const SizedBox(width: 8),
                  ],
                  Button(
                      onPressed: () => _regenerate(c),
                      child: Text(l10n.mcpNewToken)),
                  const SizedBox(width: 8),
                  Button(
                      onPressed: () async {
                        if (!await _confirm(
                            l10n.mcpRevokeConfirmTitle(c.name),
                            l10n.mcpRevokeConfirmBody(c.name),
                            l10n.mcpRevoke)) {
                          return;
                        }
                        McpApprovals.instance.revokeClient(c.id);
                        _clients.revoke(c.id);
                      },
                      child: Text(l10n.mcpRevoke)),
                ],
              ),
            ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: list.length >= McpClients.maxClients
                ? Text(l10n.mcpClientLimitReached,
                    style: theme.typography.caption)
                : Button(onPressed: _addClient, child: Text(l10n.mcpAddClient)),
          ),
        ],
        open: true);
  }

  Widget _toggleRow(String title, bool value, String key,
      {String? description}) {
    return SettingRow(
      title: title,
      description: description ?? '',
      isSubSetting: true,
      showDivider: false,
      control: ToggleSwitch(checked: value, onChanged: (v) => _set(key, v)),
    );
  }

  Widget _scopeGroup(AppLocalizations l10n, FluentThemeData theme) {
    final stored = SettingsManager().getSetting('mcp.scope.rangeDays');
    final days = stored is num ? stored.toInt() : 30;
    return _group(theme, l10n.mcpScopeTitle, [
      SettingRow(
        title: l10n.mcpScopeRangeTitle,
        description: l10n.mcpScopeRangeDescription,
        isSubSetting: true,
        showDivider: false,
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
      _toggleRow(l10n.mcpScopeApps, _policy.scopeApps, 'mcp.scope.apps'),
      _toggleRow(
          l10n.mcpScopeWebsites, _policy.scopeWebsites, 'mcp.scope.websites'),
      _toggleRow(l10n.mcpScopeFocus, _policy.scopeFocus, 'mcp.scope.focus'),
      _toggleRow(l10n.mcpScopeLimits, _policy.scopeLimits, 'mcp.scope.limits'),
      _toggleRow(
        l10n.mcpScopeTitles,
        SettingsManager().getSetting('mcp.scope.windowTitles') == true,
        'mcp.scope.windowTitles',
        description: l10n.mcpScopeTitlesDescription,
      ),
      _toggleRow(
        l10n.mcpScopeManual,
        SettingsManager().getSetting('mcp.scope.manualLog') == true,
        'mcp.scope.manualLog',
        description: l10n.mcpScopeManualDescription,
      ),
      _toggleRow(
        l10n.mcpScopeDevices,
        SettingsManager().getSetting('mcp.scope.devices') == true,
        'mcp.scope.devices',
        description: l10n.mcpScopeDevicesDescription,
      ),
      _toggleRow(
        l10n.mcpScopeHidden,
        _policy.includeHidden,
        'mcp.scope.hiddenCategories',
        description: l10n.mcpScopeHiddenDescription,
      ),
      const SizedBox(height: 4),
      Text(l10n.mcpPrivateNote, style: theme.typography.caption),
    ]);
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
        description: l10n.mcpChangesDescription);
  }

  Future<void> _saveBundle() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final path = await saveMcpBundle();
      if (mounted) setState(() => _bundleMessage = l10n.mcpBundleSaved(path));
    } catch (e) {
      if (mounted) setState(() => _bundleMessage = l10n.mcpBundleFailed('$e'));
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

  Widget _connectGroup(AppLocalizations l10n, FluentThemeData theme) {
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
      l10n.mcpConnectTitle,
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
            Button(onPressed: _saveBundle, child: Text(l10n.mcpBundleSave)),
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
                '${fmt.format(e.time)}  ${e.clientName}  ${e.tool}'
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
