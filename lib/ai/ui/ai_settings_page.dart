import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/main.dart' show mcpServerBuild;
import 'package:screentime/mcp/mcp_categories.dart';
import 'package:screentime/mcp/mcp_policy.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/widgets/Settings/mcp_change_text.dart';
import 'package:screentime/sections/widgets/Settings/mcp_section.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';

import '../ai_chat_controller.dart';
import '../ai_config.dart';
import '../ai_persona.dart';
import '../ai_policy.dart';
import '../ai_settings.dart';
import '../tool_host.dart';
import 'ai_chat_page.dart' show AiNavigator, kAiChatIndex;
import 'ai_connect_guide.dart';
import 'ai_provider_editor.dart';
import 'ai_setup_wizard.dart';

enum _Tab { providers, assistant, memory, access, tools, mcp }

class AiSettingsPage extends StatefulWidget {
  const AiSettingsPage({super.key});

  @override
  State<AiSettingsPage> createState() => _AiSettingsPageState();
}

class _AiSettingsPageState extends State<AiSettingsPage> {
  final AiProviders _providers = AiProviders.instance;
  final AiChatController _chat = AiChatController.instance;
  final McpPolicy _policy = buildAiPolicy();
  final TextEditingController _instructions = TextEditingController();
  final TextEditingController _agentName = TextEditingController();
  final TextEditingController _personaCustom = TextEditingController();
  final TextEditingController _toolSearch = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _about = TextEditingController();
  final TextEditingController _newNote = TextEditingController();
  _Tab _tab = _Tab.providers;
  List<AiToolInfo> _catalog = const [];
  String _toolQuery = '';
  String? _note;

  bool get _showMcp => mcpServerBuild && !kIsWeb;

  @override
  void initState() {
    super.initState();
    _providers.load();
    if (AiConnectGuide.openMcpTabNext && _showMcp) _tab = _Tab.mcp;
    AiConnectGuide.openMcpTabNext = false;
    _providers.addListener(_changed);
    _instructions.text = AiSettings.instructions;
    _agentName.text = AiSettings.agentName;
    _personaCustom.text = AiSettings.personaCustom;
    _name.text = AiSettings.profileName;
    _about.text = AiSettings.profileAbout;
    _chat.host.catalog().then((c) {
      if (mounted) setState(() => _catalog = c);
    });
  }

  @override
  void dispose() {
    _providers.removeListener(_changed);
    _instructions.dispose();
    _agentName.dispose();
    _personaCustom.dispose();
    _name.dispose();
    _about.dispose();
    _newNote.dispose();
    _toolSearch.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _set(String key, Object? value) {
    AiSettings.setValue(key, value);
    setState(() {});
  }

  // ─── Layout ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final tabs = <(_Tab, String)>[
      (_Tab.providers, l10n.aiTabProviders),
      (_Tab.assistant, l10n.aiTabAssistant),
      (_Tab.memory, l10n.aiMemoryTitle),
      (_Tab.access, l10n.aiTabAccess),
      (_Tab.tools, l10n.aiTabTools),
      if (_showMcp) (_Tab.mcp, l10n.aiTabMcp),
    ];
    return ScaffoldPage(
      padding: EdgeInsets.zero,
      content: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Row(
              children: [
                Tooltip(
                  message: l10n.aiSettingsBack,
                  child: IconButton(
                    icon: const Icon(FluentIcons.back, size: 14),
                    onPressed: () => AiNavigator.open(kAiChatIndex),
                  ),
                ),
                const SizedBox(width: 8),
                Text(l10n.aiSettingsTitle, style: theme.typography.subtitle),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final t in tabs)
                    ToggleButton(
                      checked: _tab == t.$1,
                      onChanged: (_) => setState(() => _tab = t.$1),
                      child: Text(t.$2),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 860),
                  child: switch (_tab) {
                    _Tab.providers => _providersTab(l10n, theme),
                    _Tab.assistant => _assistantTab(l10n, theme),
                    _Tab.memory => _memoryTab(l10n, theme),
                    _Tab.access => _accessTab(l10n, theme),
                    _Tab.tools => _toolsTab(l10n, theme),
                    _Tab.mcp => Column(children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InfoBar(
                              title: Text(l10n.aiMcpNote), severity: InfoBarSeverity.info, isLong: true),
                        ),
                        const McpSection(),
                      ]),
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Providers ────────────────────────────────────────────────────────────

  Widget _providersTab(AppLocalizations l10n, FluentThemeData theme) {
    final list = _providers.providers;
    return SettingsCard(
      title: l10n.aiTabProviders,
      icon: FluentIcons.cloud,
      trailing: FilledButton(
        onPressed: () async {
          await AiProviderEditor.show(context);
          if (mounted) setState(() {});
        },
        child: Text(l10n.aiAddProvider),
      ),
      children: [
        _StartPadding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
          child: Text(l10n.aiProvidersIntro, style: theme.typography.caption),
        ),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Column(
              children: [
                Icon(FluentIcons.plug_connected, size: 26, color: theme.inactiveColor),
                const SizedBox(height: 10),
                Text(l10n.aiProvidersEmpty, style: theme.typography.body),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () async {
                    await AiSetupWizard.show(context);
                    if (mounted) setState(() {});
                  },
                  child: Text(l10n.aiWizardStart),
                ),
              ],
            ),
          ),
        for (final p in list)
          _StartPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(p.isLocal ? FluentIcons.pc1 : FluentIcons.cloud, size: 16, color: theme.accentColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Flexible(child: Text(p.name, style: theme.typography.bodyStrong, overflow: TextOverflow.ellipsis)),
                        if (p.isLocal) ...[
                          const SizedBox(width: 8),
                          Text(l10n.aiProviderLocalBadge, style: theme.typography.caption?.copyWith(color: theme.accentColor)),
                        ],
                      ]),
                      Text('${p.baseUrl}  ·  ${p.models.length}', style: theme.typography.caption, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Button(
                  onPressed: () async {
                    await AiProviderEditor.show(context, existing: p);
                    if (mounted) setState(() {});
                  },
                  child: Text(l10n.aiEditProvider),
                ),
                const SizedBox(width: 6),
                Button(onPressed: () => _removeProvider(p), child: const Icon(FluentIcons.delete, size: 13)),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  Future<void> _removeProvider(AiProviderConfig p) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.aiProviderRemove),
        content: Text(l10n.aiProviderRemoveConfirm(p.name)),
        actions: [
          Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiProviderRemove)),
        ],
      ),
    );
    if (ok != true) return;
    AiSettings.removeConsent(p.id);
    await _providers.remove(p.id);
    if (mounted) setState(() {});
  }

  Widget _personaCard(AppLocalizations l10n, FluentThemeData theme) {
    final raw = AiSettings.persona;
    final selected = kAiPersonas.any((p) => p.id == raw) || raw == kAiPersonaCustom
        ? raw
        : kAiPersonas.first.id;
    String label(String id) => switch (id) {
          'friendly' => l10n.aiPersonaFriendly,
          'concise' => l10n.aiPersonaConcise,
          'coach' => l10n.aiPersonaCoach,
          'direct' => l10n.aiPersonaDirect,
          kAiPersonaCustom => l10n.custom,
          _ => l10n.aiPersonaBalanced,
        };
    return SettingsCard(
      title: l10n.aiAgentTitle,
      icon: FluentIcons.people,
      children: [
        _StartPadding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(l10n.aiAgentDesc, style: theme.typography.caption),
        ),
        _StartPadding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.aiProviderName, style: theme.typography.bodyStrong),
              const SizedBox(height: 6),
              TextBox(
                controller: _agentName,
                maxLength: 40,
                placeholder: l10n.aiAgentNameHint,
                onChanged: (v) => AiSettings.setValue('agentName', v.trim()),
              ),
            ],
          ),
        ),
        SettingRow(
          title: l10n.aiPersonaLabel,
          description: '',
          control: ComboBox<String>(
            value: selected,
            items: [
              for (final id in [
                kAiPersonas.first.id,
                ...kAiPersonas.skip(1).map((p) => p.id),
                kAiPersonaCustom,
              ])
                ComboBoxItem(value: id, child: Text(label(id))),
            ],
            onChanged: (v) => _set('persona', v ?? kAiPersonas.first.id),
          ),
        ),
        if (selected == kAiPersonaCustom)
          _StartPadding(
            padding: const EdgeInsets.only(top: 4, bottom: 12),
            child: TextBox(
              controller: _personaCustom,
              minLines: 3,
              maxLines: 6,
              maxLength: 400,
              placeholder: l10n.aiPersonaCustomHint,
              onChanged: (v) =>
                  AiSettings.setValue('personaCustom', v.trim()),
            ),
          ),
      ],
    );
  }

  Widget _displayCard(AppLocalizations l10n, FluentThemeData theme) {
    Widget toggle(String title, String desc, String key, bool value) => SettingRow(
          title: title,
          description: desc,
          control: ToggleSwitch(checked: value, onChanged: (v) => _set(key, v)),
        );
    return SettingsCard(
      title: l10n.aiDisplayTitle,
      icon: FluentIcons.view,
      children: [
        toggle(l10n.aiShowToolsTitle, l10n.aiShowToolsDesc, 'showToolCalls', AiSettings.showToolCalls),
        toggle(l10n.aiShowThinkingTitle, l10n.aiShowThinkingDesc, 'showThinking', AiSettings.showThinking),
        toggle(l10n.aiShowTokensTitle, l10n.aiShowTokensDesc, 'showTokens', AiSettings.showTokens),
        toggle(l10n.aiShowStartersTitle, l10n.aiShowStartersDesc, 'showStarters', AiSettings.showStarters),
        toggle(l10n.aiShowFollowUpsTitle, l10n.aiShowFollowUpsDesc, 'showFollowUps', AiSettings.showFollowUps),
      ],
    );
  }

  // ─── Assistant ────────────────────────────────────────────────────────────

  Widget _assistantTab(AppLocalizations l10n, FluentThemeData theme) {
    return Column(
      children: [
        _personaCard(l10n, theme),
        const SizedBox(height: 16),
        _displayCard(l10n, theme),
        const SizedBox(height: 16),
        _assistantCard(l10n, theme),
      ],
    );
  }

  Widget _assistantCard(AppLocalizations l10n, FluentThemeData theme) {
    return SettingsCard(
      title: l10n.aiTabAssistant,
      icon: FluentIcons.robot,
      children: [
        if (kIsWeb)
          _StartPadding(
            padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
            child: Text(l10n.aiWebReadOnly, style: theme.typography.caption),
          )
        else
          SettingRow(
            title: l10n.aiAllowWritesTitle,
            description: l10n.aiAllowWritesDesc,
            control: ToggleSwitch(
                checked: AiSettings.getBool('allowWrites', true), onChanged: (v) => _set('allowWrites', v)),
          ),
        SettingRow(
          title: l10n.aiSaveHistoryTitle,
          description: l10n.aiSaveHistoryDesc,
          control: ToggleSwitch(checked: AiSettings.saveHistory, onChanged: (v) => _set('saveHistory', v)),
        ),
        SettingRow(
          title: l10n.aiAutoDeleteTitle,
          description: l10n.aiAutoDeleteDesc,
          control: ComboBox<int>(
            value: const [0, 30, 90, 365].contains(AiSettings.autoDeleteDays) ? AiSettings.autoDeleteDays : 0,
            items: [
              for (final n in const [0, 30, 90, 365])
                ComboBoxItem(value: n, child: Text(n == 0 ? l10n.aiAutoDeleteNever : l10n.aiAutoDeleteDays(n))),
            ],
            onChanged: (v) => _set('autoDeleteDays', v ?? 0),
          ),
        ),
        SettingRow(
          title: l10n.aiCompactTitle,
          description: l10n.aiCompactDesc,
          control: ToggleSwitch(
              checked: AiSettings.getBool('compactTools', true), onChanged: (v) => _set('compactTools', v)),
        ),
        SettingRow(
          title: l10n.aiAutoCompactTitle,
          description: l10n.aiAutoCompactDesc,
          control: ToggleSwitch(checked: AiSettings.autoCompact, onChanged: (v) => _set('autoCompact', v)),
        ),
        SettingRow(
          title: l10n.aiMaxStepsTitle,
          description: l10n.aiMaxStepsDesc,
          control: ComboBox<int>(
            value: const [4, 8, 12, 20].contains(AiSettings.maxSteps) ? AiSettings.maxSteps : 8,
            items: [for (final n in const [4, 8, 12, 20]) ComboBoxItem(value: n, child: Text('$n'))],
            onChanged: (v) => _set('maxSteps', v ?? 8),
          ),
        ),
        SettingRow(
          title: l10n.aiContextTitle,
          description: l10n.aiContextDesc,
          control: ComboBox<int>(
            value: AiSettings.contextWindow,
            items: [
              for (final n in AiSettings.contextWindowOptions)
                ComboBoxItem(
                  value: n,
                  child: Text(n == 0
                      ? l10n.aiContextAuto
                      : n >= 1000000
                          ? '1M'
                          : '${n ~/ 1000}k'),
                ),
            ],
            onChanged: (v) => _set('contextWindow', v ?? 0),
          ),
        ),
        _StartPadding(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.aiInstructionsTitle, style: theme.typography.bodyStrong),
              const SizedBox(height: 2),
              Text(l10n.aiInstructionsDesc, style: theme.typography.caption),
              const SizedBox(height: 8),
              TextBox(
                controller: _instructions,
                minLines: 2,
                maxLines: 6,
                maxLength: 600,
                placeholder: l10n.aiInstructionsHint,
                onChanged: (v) => AiSettings.setValue('instructions', v.trim()),
              ),
            ],
          ),
        ),
        _StartPadding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(children: [
            Button(onPressed: _clearChats, child: Text(l10n.aiClearChats)),
            if (_note != null) ...[
              const SizedBox(width: 12),
              Text(_note!, style: theme.typography.caption),
            ],
          ]),
        ),
      ],
    );
  }

  // ─── Memory and personalisation ───────────────────────────────────────────

  void _addNote() {
    final l10n = AppLocalizations.of(context)!;
    final text = _newNote.text.trim();
    if (text.isEmpty) return;
    final items = AiSettings.memory;
    if (items.length >= AiSettings.memoryLimit) {
      setState(() => _note = l10n.aiMemoryFull);
      return;
    }
    AiSettings.setMemory([...items, text]);
    _newNote.clear();
    setState(() => _note = null);
  }

  Widget _memoryTab(AppLocalizations l10n, FluentThemeData theme) {
    final notes = AiSettings.memory;
    return Column(
      children: [
        SettingsCard(
          title: l10n.aiProfileTitle,
          icon: FluentIcons.contact,
          children: [
            _StartPadding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(l10n.aiProfileDesc, style: theme.typography.caption),
            ),
            TextBox(
              controller: _name,
              maxLength: 60,
              placeholder: l10n.aiProfileNameHint,
              onChanged: (v) => AiSettings.setValue('profileName', v.trim()),
            ),
            const SizedBox(height: 10),
            TextBox(
              controller: _about,
              minLines: 3,
              maxLines: 6,
              maxLength: 500,
              placeholder: l10n.aiProfileAboutHint,
              onChanged: (v) => AiSettings.setValue('profileAbout', v.trim()),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SettingsCard(
          title: l10n.aiMemoryTitle,
          icon: FluentIcons.lightbulb,
          children: [
            _StartPadding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(l10n.aiMemoryDesc, style: theme.typography.caption),
            ),
            SettingRow(
              title: l10n.aiMemoryEnableTitle,
              description: '',
              control: ToggleSwitch(
                  checked: AiSettings.memoryEnabled, onChanged: (v) => _set('memoryEnabled', v)),
            ),
            Row(children: [
              Expanded(
                child: TextBox(
                  controller: _newNote,
                  maxLength: AiSettings.memoryItemMax,
                  placeholder: l10n.aiMemoryHint,
                  onSubmitted: (_) => _addNote(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _addNote, child: Text(l10n.aiMemoryAdd)),
            ]),
            if (_note != null)
              _StartPadding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(_note!, style: theme.typography.caption),
              ),
            const SizedBox(height: 8),
            if (notes.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(l10n.aiMemoryEmpty, style: theme.typography.caption),
              ),
            for (var i = 0; i < notes.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  Expanded(child: Text(notes[i], style: theme.typography.body)),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: l10n.aiMemoryRemove,
                    child: IconButton(
                      icon: const Icon(FluentIcons.delete, size: 12),
                      onPressed: () {
                        final next = [...notes]..removeAt(i);
                        AiSettings.setMemory(next);
                        setState(() => _note = null);
                      },
                    ),
                  ),
                ]),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _clearChats() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: Text(l10n.aiClearChats),
        content: Text(l10n.aiClearChatsConfirm),
        actions: [
          Button(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.aiCancel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.aiHistoryDelete)),
        ],
      ),
    );
    if (ok != true) return;
    await _chat.clearAllChats();
    if (mounted) setState(() => _note = l10n.aiClearChatsDone);
  }

  // ─── Data access ──────────────────────────────────────────────────────────

  Widget _toggle(String title, String key, bool fallback, {String? description}) => SettingRow(
        title: title,
        description: description ?? '',
        isSubSetting: true,
        showDivider: false,
        control: ToggleSwitch(
            checked: AiSettings.getBool(key, fallback), onChanged: (v) => _set(key, v)),
      );

  Widget _accessTab(AppLocalizations l10n, FluentThemeData theme) {
    final days = AiSettings.getInt('scope.rangeDays', 30);
    final consented = [
      for (final p in _providers.providers)
        if (AiSettings.consented.contains(p.id)) p,
    ];
    return SettingsCard(
      title: l10n.aiTabAccess,
      icon: FluentIcons.shield,
      children: [
        _StartPadding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
          child: Text(l10n.aiAccessIntro, style: theme.typography.caption),
        ),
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
            onChanged: (v) => _set('scope.rangeDays', v ?? 30),
          ),
        ),
        if (!kIsWeb) _toggle(l10n.mcpScopeApps, 'scope.apps', true),
        _toggle(l10n.mcpScopeWebsites, 'scope.websites', true),
        if (!kIsWeb) ...[
          _toggle(l10n.mcpScopeFocus, 'scope.focus', true),
          _toggle(l10n.mcpScopeLimits, 'scope.limits', true),
          _toggle(l10n.mcpScopeTitles, 'scope.windowTitles', false, description: l10n.mcpScopeTitlesDescription),
          _toggle(l10n.mcpScopeManual, 'scope.manualLog', false, description: l10n.mcpScopeManualDescription),
          _toggle(l10n.mcpScopeDevices, 'scope.devices', false, description: l10n.mcpScopeDevicesDescription),
          _toggle(l10n.mcpScopeHidden, 'scope.hiddenCategories', false, description: l10n.mcpScopeHiddenDescription),
        ],
        _StartPadding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
          child: Text(l10n.aiConsentedTitle, style: theme.typography.bodyStrong),
        ),
        if (consented.isEmpty)
          _StartPadding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 16),
            child: Text(l10n.aiConsentedNone, style: theme.typography.caption),
          ),
        for (final p in consented)
          _StartPadding(
            padding: const EdgeInsets.fromLTRB(0, 4, 0, 8),
            child: Row(children: [
              Expanded(child: Text(p.name)),
              Button(
                onPressed: () {
                  AiSettings.removeConsent(p.id);
                  setState(() {});
                  _chat.refreshHistory();
                },
                child: Text(l10n.aiConsentRevoke),
              ),
            ]),
          ),
      ],
    );
  }

  // ─── Tools ────────────────────────────────────────────────────────────────

  /// Per-tool state is stored under `ai.tools` ('on', 'off' or 'ask').
  void _setToolState(String name, String state) {
    final current = SettingsManager().getSetting('ai.tools');
    _set('tools', <String, dynamic>{
      if (current is Map) ...Map<String, dynamic>.from(current),
      name: state,
    });
  }

  Widget _toolsTab(AppLocalizations l10n, FluentThemeData theme) {
    final q = _toolQuery.trim().toLowerCase();
    bool matches(AiToolInfo t) =>
        q.isEmpty || t.name.toLowerCase().contains(q) || (mcpToolTitle(l10n, t.name) ?? t.title).toLowerCase().contains(q);
    final allowWrites = AiSettings.getBool('allowWrites', true) && !kIsWeb;
    final visible = [
      for (final t in _catalog)
        if ((!t.isWrite || allowWrites) && matches(t)) t,
    ];

    Widget control(AiToolInfo t) {
      if (!t.isWrite) {
        return ToggleSwitch(
          checked: _policy.toolSwitchedOn(t.name),
          onChanged: (v) => _setToolState(t.name, v ? 'on' : 'off'),
        );
      }
      return ComboBox<String>(
        value: _policy.toolState(t.name, write: true),
        items: [
          ComboBoxItem(value: 'off', child: Text(l10n.mcpToolStateOff)),
          ComboBoxItem(value: 'ask', child: Text(l10n.mcpToolStateAsk)),
          ComboBoxItem(value: 'on', child: Text(l10n.mcpToolStateOn)),
        ],
        onChanged: (v) => _setToolState(t.name, v ?? 'ask'),
      );
    }

    final sections = <Widget>[];
    for (final c in kToolCategories) {
      final inCat = [for (final t in visible) if (toolCategoryOf(t.name) == c.id) t];
      if (inCat.isEmpty) continue;
      sections.add(_StartPadding(
        padding: const EdgeInsets.only(top: 8),
        child: Expander(
          key: ValueKey('${c.id}-${q.isEmpty}'),
          initiallyExpanded: q.isNotEmpty,
          header: Text('${_categoryTitle(l10n, c.id)} (${inCat.length})'),
          content: Column(children: [
            for (final t in inCat)
              SettingRow(
                title: mcpToolTitle(l10n, t.name) ?? t.title,
                description: [
                  t.name,
                  if (McpPolicy.carefulTools.contains(t.name)) l10n.mcpToolOffByDefault,
                  if (!_policy.groupAllowed(t.group)) l10n.mcpToolNeedsScope,
                ].join('\n'),
                isSubSetting: true,
                showDivider: false,
                control: control(t),
              ),
          ]),
        ),
      ));
    }
    // The extension's own tools are not in the desktop category list.
    final loose = [for (final t in visible) if (toolCategoryOf(t.name) == 'other') t];
    if (loose.isNotEmpty) {
      sections.add(_StartPadding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(children: [
          for (final t in loose)
            SettingRow(
              title: t.title,
              description: t.name,
              isSubSetting: true,
              showDivider: false,
              control: control(t),
            ),
        ]),
      ));
    }

    return SettingsCard(
      title: l10n.aiTabTools,
      icon: FluentIcons.repair,
      children: [
        _StartPadding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.aiToolsIntro, style: theme.typography.caption),
              const SizedBox(height: 8),
              TextBox(
                controller: _toolSearch,
                placeholder: l10n.mcpToolsSearch,
                prefix: const Padding(
                    padding: EdgeInsetsDirectional.only(start: 8), child: Icon(FluentIcons.search, size: 12)),
                onChanged: (v) => setState(() => _toolQuery = v),
              ),
              if (sections.isEmpty)
                _StartPadding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_catalog.isEmpty ? l10n.aiToolsNone : l10n.mcpToolsNoMatch, style: theme.typography.caption),
                ),
              ...sections,
            ],
          ),
        ),
      ],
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
}


/// Padding that also pins its child to the start edge. [SettingsCard] lays its
/// children out centred and already pads them, so plain texts drifted inward.
class _StartPadding extends StatelessWidget {
  const _StartPadding({required this.padding, required this.child});
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Padding(padding: padding, child: child),
      );
}
