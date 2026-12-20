import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ai_config.dart';
import '../ai_models.dart';
import '../providers/ai_http.dart';
import 'ai_chat_widgets.dart' show aiErrorText;

/// Dialog to add or edit one provider.
class AiProviderEditor extends StatefulWidget {
  const AiProviderEditor({super.key, this.existing});
  final AiProviderConfig? existing;

  static Future<bool?> show(BuildContext context, {AiProviderConfig? existing}) =>
      showDialog<bool>(context: context, builder: (_) => AiProviderEditor(existing: existing));

  @override
  State<AiProviderEditor> createState() => _AiProviderEditorState();
}

class _AiProviderEditorState extends State<AiProviderEditor> {
  final AiProviders _store = AiProviders.instance;
  late AiPreset _preset;
  late AiKind _kind;
  late final TextEditingController _name;
  late final TextEditingController _url;
  final TextEditingController _key = TextEditingController();
  final TextEditingController _newModel = TextEditingController();
  late List<String> _available; // models shown with a tick box
  late Set<String> _chosen;
  String _default = '';
  bool _hasKey = false;
  bool _busy = false;
  String? _message;
  bool _messageIsError = false;
  String? _urlError;
  String? _nameError;

  bool get _isNew => widget.existing == null;
  bool get _needsKey => widget.existing?.needsKey ?? _preset.needsKey;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _preset = kAiPresets.firstWhere((p) => p.id == (e?.preset ?? 'openai'), orElse: () => kAiPresets.last);
    _kind = e?.kind ?? _preset.kind;
    _name = TextEditingController(text: e?.name ?? _preset.name);
    _url = TextEditingController(text: e?.baseUrl ?? _preset.baseUrl);
    _available = [...?e?.models];
    _chosen = {...?e?.models};
    _default = e?.defaultModel ?? '';
    if (e != null) _store.hasKey(e.id).then((v) => mounted ? setState(() => _hasKey = v) : null);
  }

  @override
  void dispose() {
    _name.dispose();
    _url.dispose();
    _key.dispose();
    _newModel.dispose();
    super.dispose();
  }

  void _pickPreset(AiPreset p) {
    setState(() {
      _preset = p;
      _kind = p.kind;
      _name.text = p.name;
      _url.text = p.baseUrl;
      _available = [];
      _chosen = {};
      _default = '';
      _message = null;
    });
  }

  AiProviderConfig _config(String id) => AiProviderConfig(
        id: id,
        name: _name.text.trim(),
        kind: _kind,
        baseUrl: _url.text.trim(),
        models: [for (final m in _available) if (_chosen.contains(m)) m],
        defaultModel: _chosen.contains(_default) ? _default : (_chosen.isEmpty ? '' : _chosen.first),
        preset: _preset.id,
        needsKey: _needsKey,
      );

  bool _validate(AppLocalizations l10n) {
    final urlProblem = validateBaseUrl(_url.text);
    final nameProblem = _name.text.trim().isEmpty;
    setState(() {
      _urlError = urlProblem == null ? null : l10n.aiProviderUrlInvalid;
      _nameError = nameProblem ? l10n.aiProviderNameRequired : null;
    });
    return urlProblem == null && !nameProblem;
  }

  Future<AiProvider> _build() async {
    final id = widget.existing?.id ?? '_new';
    var key = _key.text.trim();
    // An unchanged address keeps using the saved key.
    if (key.isEmpty && widget.existing != null && _sameHost(widget.existing!.baseUrl, _url.text)) {
      key = await _store.keyFor(id.isEmpty ? widget.existing!.id : widget.existing!.id);
    }
    return AiProviders.buildProvider(_config(id), key);
  }

  static bool _sameHost(String a, String b) {
    final x = Uri.tryParse(a.trim());
    final y = Uri.tryParse(b.trim());
    return x != null && y != null && x.scheme == y.scheme && x.host == y.host && x.port == y.port;
  }

  Future<void> _run(Future<void> Function() job) async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validate(l10n)) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await job();
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _message = aiErrorText(l10n, e);
          _messageIsError = true;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _message = l10n.aiErrNetwork;
          _messageIsError = true;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _test() => _run(() async {
        final provider = await _build();
        await provider.test();
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _message = l10n.aiProviderTestOk;
          _messageIsError = false;
        });
        // A working connection with no models yet: fetch them, so the next
        // step is just ticking one.
        if (_available.isEmpty) {
          try {
            final models = await provider.listModels();
            if (!mounted) return;
            setState(() {
              _available = {...models}.toList()..sort();
              if (models.isNotEmpty) _message = l10n.aiProviderFetched(models.length);
            });
          } catch (_) {
            // Not every service lists models; the manual field still works.
          }
        }
      });

  Future<void> _fetch() => _run(() async {
        final models = await (await _build()).listModels();
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          // Keep ticked models that the list does not mention (added by hand).
          _available = {...models, ..._chosen}.toList()..sort();
          _message = models.isEmpty ? l10n.aiProviderNoModelList : l10n.aiProviderFetched(models.length);
          _messageIsError = models.isEmpty;
        });
      });

  void _addModel() {
    final m = _newModel.text.trim();
    if (m.isEmpty || m.length > 200) return;
    setState(() {
      if (!_available.contains(m)) _available.add(m);
      _chosen.add(m);
      if (_default.isEmpty) _default = m;
      _newModel.clear();
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validate(l10n)) return;
    if (_chosen.isEmpty) {
      // Without a model the chat has nothing to ask.
      setState(() {
        _message = l10n.aiProviderModelsHint;
        _messageIsError = true;
      });
      return;
    }
    setState(() => _busy = true);
    try {
      final id = widget.existing?.id ?? AiProviders.newId();
      final key = _key.text.trim();
      await _store.save(_config(id), key: key.isEmpty ? null : key);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _message = l10n.aiProviderKeyFailed;
          _messageIsError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);
    final composed = validateBaseUrl(_url.text) == null
        ? joinUrl(_url.text, _kind == AiKind.anthropic ? '/v1/messages' : _kind == AiKind.google ? '/v1beta/models/…' : '/v1/chat/completions')
        : null;
    final plain = Uri.tryParse(_url.text.trim())?.scheme == 'http' &&
        !(AiProviderConfig(id: '', name: '', kind: _kind, baseUrl: _url.text.trim()).isLocal);
    final addressChanged = widget.existing != null && !_sameHost(widget.existing!.baseUrl, _url.text);

    Widget label(String t) => Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Text(t, style: theme.typography.bodyStrong),
        );

    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 560),
      title: Text(_isNew ? l10n.aiAddProvider : widget.existing!.name),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isNew) ...[
              label(l10n.aiProviderPreset),
              ComboBox<String>(
                isExpanded: true,
                value: _preset.id,
                items: [for (final p in kAiPresets) ComboBoxItem(value: p.id, child: Text(p.name))],
                onChanged: (v) => _pickPreset(kAiPresets.firstWhere((p) => p.id == v)),
              ),
            ],
            label(l10n.aiProviderName),
            InfoLabel(
              label: '',
              child: TextBox(controller: _name, maxLength: 60),
            ),
            if (_nameError != null) Text(_nameError!, style: theme.typography.caption?.copyWith(color: theme.resources.systemFillColorCritical)),
            if (_preset.id == 'custom') ...[
              label(l10n.aiProviderType),
              ComboBox<AiKind>(
                isExpanded: true,
                value: _kind,
                items: [
                  ComboBoxItem(value: AiKind.openai, child: Text(l10n.aiTypeOpenai)),
                  ComboBoxItem(value: AiKind.anthropic, child: Text(l10n.aiTypeAnthropic)),
                  ComboBoxItem(value: AiKind.google, child: Text(l10n.aiTypeGoogle)),
                ],
                onChanged: (v) => setState(() => _kind = v ?? _kind),
              ),
            ],
            label(l10n.aiProviderUrl),
            TextBox(
              controller: _url,
              placeholder: 'https://api.example.com/v1',
              onChanged: (_) => setState(() => _urlError = null),
            ),
            if (_urlError != null)
              Text(_urlError!, style: theme.typography.caption?.copyWith(color: theme.resources.systemFillColorCritical))
            else if (composed != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l10n.aiProviderFinalUrl(composed), style: theme.typography.caption),
              ),
            if (plain)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: InfoBar(title: Text(l10n.aiProviderPlainHttp), severity: InfoBarSeverity.warning, isLong: true),
              ),
            if (addressChanged && _hasKey)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(l10n.aiProviderKeyChangedNote, style: theme.typography.caption),
              ),
            label(l10n.aiProviderKey),
            if (!_needsKey)
              Text(l10n.aiProviderKeyNone, style: theme.typography.caption)
            else ...[
              PasswordBox(
                controller: _key,
                placeholder: _hasKey && !addressChanged ? '••••••••' : null,
                revealMode: PasswordRevealMode.peekAlways,
              ),
              if (_hasKey && !addressChanged)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(l10n.aiProviderKeySaved, style: theme.typography.caption),
                ),
              if (_preset.keyUrl != null)
                HyperlinkButton(
                  onPressed: () => launchUrl(Uri.parse(_preset.keyUrl!)),
                  child: Text(l10n.aiProviderGetKey),
                ),
            ],
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              Button(onPressed: _busy ? null : _test, child: Text(l10n.aiProviderTest)),
              Button(onPressed: _busy ? null : _fetch, child: Text(l10n.aiProviderFetchModels)),
              if (_busy) const SizedBox(width: 18, height: 18, child: ProgressRing(strokeWidth: 2)),
            ]),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: InfoBar(
                  title: Text(_message!),
                  severity: _messageIsError ? InfoBarSeverity.error : InfoBarSeverity.success,
                  isLong: true,
                ),
              ),
            label(l10n.aiProviderModels),
            Text(l10n.aiProviderModelsHint, style: theme.typography.caption),
            const SizedBox(height: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final m in _available)
                    Row(children: [
                      Expanded(
                        child: Checkbox(
                          checked: _chosen.contains(m),
                          content: Text(m, overflow: TextOverflow.ellipsis),
                          onChanged: (v) => setState(() {
                            if (v == true) {
                              _chosen.add(m);
                              if (_default.isEmpty) _default = m;
                            } else {
                              _chosen.remove(m);
                              if (_default == m) _default = _chosen.isEmpty ? '' : _chosen.first;
                            }
                          }),
                        ),
                      ),
                      if (_chosen.contains(m))
                        _default == m
                            ? Text(l10n.aiProviderDefault, style: theme.typography.caption)
                            : HyperlinkButton(
                                onPressed: () => setState(() => _default = m),
                                child: Text(l10n.aiProviderDefault),
                              ),
                    ]),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(
                child: TextBox(
                  controller: _newModel,
                  placeholder: l10n.aiProviderAddModelHint,
                  onSubmitted: (_) => _addModel(),
                ),
              ),
              const SizedBox(width: 8),
              Button(onPressed: _addModel, child: Text(l10n.aiProviderAddModel)),
            ]),
          ],
        ),
      ),
      actions: [
        Button(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.aiCancel)),
        FilledButton(onPressed: _busy ? null : _save, child: Text(l10n.aiProviderSave)),
      ],
    );
  }
}
