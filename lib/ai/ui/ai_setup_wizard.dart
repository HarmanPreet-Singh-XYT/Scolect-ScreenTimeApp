import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:screentime/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ai_chat_controller.dart';
import '../ai_config.dart';
import '../ai_models.dart';
import '../ai_settings.dart';
import 'ai_chat_widgets.dart' show aiErrorText;
import 'ai_colors.dart';
import 'ai_provider_editor.dart';

/// A three-step guide for people who have never used an API key: pick a
/// model company, paste a key, tick the models to use. Ends with a working,
/// selected provider.
class AiSetupWizard extends StatefulWidget {
  const AiSetupWizard({super.key});

  /// Returns true when a provider was set up.
  static Future<bool> show(BuildContext context) async {
    final r = await showDialog<String>(context: context, builder: (_) => const AiSetupWizard());
    if (r == 'manual' && context.mounted) {
      // The detailed editor, opened from the caller's context (the wizard is gone).
      return await AiProviderEditor.show(context) ?? false;
    }
    return r == 'done';
  }

  @override
  State<AiSetupWizard> createState() => _AiSetupWizardState();
}

class _AiSetupWizardState extends State<AiSetupWizard> {
  static const _choices = ['google', 'openai', 'anthropic', 'ollama'];

  int _step = 0;
  AiPreset? _preset;
  final TextEditingController _key = TextEditingController();
  bool _busy = false;
  String? _error;
  List<String> _models = [];
  final Set<String> _chosen = {};
  String? _manualNote;

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  AiPreset _byId(String id) => kAiPresets.firstWhere((p) => p.id == id);

  AiProviderConfig _config(String id) => AiProviderConfig(
        id: id,
        name: _preset!.id == 'ollama' ? 'Ollama' : _preset!.name,
        kind: _preset!.kind,
        baseUrl: _preset!.baseUrl,
        models: [for (final m in _models) if (_chosen.contains(m)) m],
        defaultModel: _models.firstWhere(_chosen.contains, orElse: () => ''),
        preset: _preset!.id,
        needsKey: _preset!.needsKey,
      );

  /// Step 2 → 3: check the key works and fetch the model list.
  Future<void> _connect() async {
    final l10n = AppLocalizations.of(context)!;
    final p = _preset!;
    final key = _key.text.trim();
    if (p.needsKey && key.isEmpty) {
      setState(() => _error = l10n.aiWizardKeyMissing);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final provider = AiProviders.buildProvider(_config('_wizard'), key);
      List<String> models = const [];
      await provider.test();
      try {
        models = await provider.listModels();
      } catch (_) {
        // Some services do not list models; the settings page can add one by hand.
      }
      if (!mounted) return;
      setState(() {
        _models = {...models}.toList()..sort();
        _chosen.clear();
        _manualNote = models.isEmpty ? l10n.aiWizardNoModels : null;
        _step = 2;
      });
    } on AiException catch (e) {
      if (mounted) {
        setState(() => _error = p.id == 'ollama' ? l10n.aiSetupLocalMissing : aiErrorText(l10n, e));
      }
    } catch (_) {
      if (mounted) setState(() => _error = l10n.aiErrNetwork);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _finish() async {
    final l10n = AppLocalizations.of(context)!;
    final c = AiChatController.instance;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      // Running the guide again for the same service updates it, not duplicates it.
      final same = c.providers.providers
          .where((p) => p.preset == _preset!.id && p.baseUrl == _preset!.baseUrl)
          .toList();
      final config = _config(same.isNotEmpty ? same.first.id : AiProviders.newId());
      final key = _key.text.trim();
      await c.providers.save(config, key: config.needsKey ? key : null);
      // The user just read where their data goes and chose to continue.
      if (!config.isLocal) AiSettings.addConsent(config.id);
      c.selectModel(config.id, config.defaultModel);
      if (mounted) Navigator.of(context).pop('done');
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l10n.aiProviderKeyFailed;
        });
      }
    }
  }

  Future<void> _openKeyPage() async {
    final url = _preset?.keyUrl;
    if (url == null) return;
    try {
      await launchUrl(Uri.parse(url));
    } catch (_) {}
  }

  Widget _choice(AppLocalizations l10n, FluentThemeData theme, AiPreset p) {
    final local = !p.needsKey;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: HoverButton(
        onPressed: () => setState(() {
          _preset = p;
          _error = null;
          _step = 1;
        }),
        builder: (context, states) => Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: states.isHovered ? context.aiSurface : null,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: states.isHovered ? theme.accentColor : context.aiBorder),
          ),
          child: Row(children: [
            Icon(local ? FluentIcons.pc1 : FluentIcons.cloud, size: 18, color: theme.accentColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(local ? l10n.aiWizardLocalName : p.name, style: theme.typography.bodyStrong),
                const SizedBox(height: 2),
                Text(local ? l10n.aiWizardLocalDesc : l10n.aiWizardCloudDesc, style: theme.typography.caption),
              ]),
            ),
            const Icon(FluentIcons.chevron_right, size: 11),
          ]),
        ),
      ),
    );
  }

  Widget _stepPick(AppLocalizations l10n, FluentThemeData theme) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.aiWizardPickBody),
          const SizedBox(height: 14),
          for (final id in _choices)
            if (!(kIsWeb && !_byId(id).needsKey)) _choice(l10n, theme, _byId(id)),
          HyperlinkButton(
            onPressed: () => Navigator.of(context).pop('manual'),
            child: Text(l10n.aiWizardOther),
          ),
        ],
      );

  Widget _stepKey(AppLocalizations l10n, FluentThemeData theme) {
    final p = _preset!;
    final name = p.id == 'ollama' ? 'Ollama' : p.name;
    if (!p.needsKey) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(l10n.aiWizardLocalBody),
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Text(l10n.aiWizardKeyBody(name)),
      const SizedBox(height: 10),
      if (p.keyUrl != null)
        Button(
          onPressed: _openKeyPage,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(FluentIcons.open_in_new_window, size: 12),
            const SizedBox(width: 8),
            Text(l10n.aiWizardGetKey(name)),
          ]),
        ),
      const SizedBox(height: 14),
      PasswordBox(
        controller: _key,
        placeholder: l10n.aiWizardKeyHint,
        onSubmitted: (_) => _connect(),
        enabled: !_busy,
      ),
      const SizedBox(height: 8),
      Text(l10n.aiWizardKeyStays, style: theme.typography.caption),
    ]);
  }

  Widget _stepModels(AppLocalizations l10n, FluentThemeData theme) {
    final name = _preset!.id == 'ollama' ? 'Ollama' : _preset!.name;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Text(l10n.aiWizardModelsBody),
      const SizedBox(height: 10),
      if (_manualNote != null) Text(_manualNote!, style: theme.typography.caption),
      if (_models.isNotEmpty)
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 220),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: context.aiBorder)),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(6),
              children: [
                for (final m in _models.take(60))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                    child: Checkbox(
                      checked: _chosen.contains(m),
                      content: Text(m, overflow: TextOverflow.ellipsis),
                      onChanged: (v) => setState(() => v == true ? _chosen.add(m) : _chosen.remove(m)),
                    ),
                  ),
              ],
            ),
          ),
        ),
      const SizedBox(height: 12),
      if (_preset!.needsKey) Text(l10n.aiWizardPrivacy(name), style: theme.typography.caption),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final titles = [
      l10n.aiWizardPickTitle,
      l10n.aiWizardKeyTitle(_preset == null ? '' : (_preset!.id == 'ollama' ? 'Ollama' : _preset!.name)),
      l10n.aiWizardModelsTitle,
    ];
    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520),
      title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.aiWizardStep(_step + 1, 3), style: theme.typography.caption),
        const SizedBox(height: 2),
        Text(titles[_step]),
      ]),
      content: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          if (_step == 0) _stepPick(l10n, theme),
          if (_step == 1) _stepKey(l10n, theme),
          if (_step == 2) _stepModels(l10n, theme),
          if (_busy)
            const Padding(padding: EdgeInsets.only(top: 12), child: ProgressBar()),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: InfoBar(title: Text(_error!), severity: InfoBarSeverity.error, isLong: true),
            ),
        ]),
      ),
      actions: [
        Button(
          onPressed: _busy ? null : () => Navigator.of(context).pop('cancel'),
          child: Text(l10n.aiCancel),
        ),
        if (_step > 0)
          Button(
            onPressed: _busy
                ? null
                : () => setState(() {
                      _step -= 1;
                      _error = null;
                    }),
            child: Text(l10n.aiWizardBack),
          ),
        if (_step == 1)
          FilledButton(onPressed: _busy ? null : _connect, child: Text(l10n.aiWizardNext)),
        if (_step == 2)
          FilledButton(
            onPressed: _busy || (_models.isNotEmpty && _chosen.isEmpty) || (_models.isEmpty) ? null : _finish,
            child: Text(l10n.aiWizardFinish),
          ),
      ],
    );
  }
}
