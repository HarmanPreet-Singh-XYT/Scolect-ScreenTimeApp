import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/widgets/duration_fields.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/categories_controller.dart';
import 'package:screentime/sections/controller/category_catalog.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';
import 'package:screentime/utils/category_limits.dart';
import 'package:screentime/utils/category_visibility.dart';
import 'package:screentime/utils/daily_digest.dart';

// ============== CATEGORY LIMITS + DAILY DIGEST ==============

void _saveLimits(List<CategoryLimit> limits) {
  SettingsManager().updateSetting(
      CategoryLimits.settingKey, limits.map((l) => l.toJson()).toList());
  CategoryLimits.instance.refresh();
}

class CategoryLimitsSection extends StatefulWidget {
  const CategoryLimitsSection({super.key});

  @override
  State<CategoryLimitsSection> createState() => _CategoryLimitsSectionState();
}

class _CategoryLimitsSectionState extends State<CategoryLimitsSection> {
  final CategoryLimits _limits = CategoryLimits.instance;

  Future<void> _edit([CategoryLimit? existing]) async {
    final result = await showDialog<CategoryLimit>(
      context: context,
      builder: (_) => _LimitDialog(existing: existing),
    );
    if (result == null) return;
    final list = [..._limits.limits];
    final i = list.indexWhere((l) => l.id == result.id);
    if (i >= 0) {
      list[i] = result;
    } else {
      list.add(result);
    }
    _saveLimits(list);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);

    return ListenableBuilder(
      listenable: _limits,
      builder: (context, _) {
        final limits = _limits.limits;
        return SettingsCard(
          title: l10n.clTitle,
          icon: FluentIcons.timer,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(l10n.clDescription, style: theme.typography.caption),
            ),
            if (limits.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Text(l10n.pfNoRules, style: theme.typography.caption),
              ),
            for (final l in limits)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    ToggleSwitch(
                      checked: l.enabled,
                      onChanged: (v) => _saveLimits([
                        for (final x in _limits.limits)
                          x.id == l.id ? x.copyWith(enabled: v) : x
                      ]),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.category,
                              overflow: TextOverflow.ellipsis,
                              style: theme.typography.bodyStrong),
                          Text(
                              l.action == CategoryLimitAction.alert
                                  ? DailyDigest.formatDuration(l.limit)
                                  : '${DailyDigest.formatDuration(l.limit)} · ${l.action == CategoryLimitAction.hard ? l10n.clActionHard : l10n.clActionSoft}',
                              style: theme.typography.caption),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(FluentIcons.edit, size: 14),
                      onPressed: () => _edit(l),
                    ),
                    IconButton(
                      icon: const Icon(FluentIcons.delete, size: 14),
                      onPressed: () => _saveLimits(
                          _limits.limits.where((x) => x.id != l.id).toList()),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Button(onPressed: _edit, child: Text(l10n.clAdd)),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LimitDialog extends StatefulWidget {
  final CategoryLimit? existing;
  const _LimitDialog({this.existing});

  @override
  State<_LimitDialog> createState() => _LimitDialogState();
}

class _LimitDialogState extends State<_LimitDialog> {
  static const String _otherValue = '__other__';

  late final List<String> _categories;
  String? _selectedCategory;
  late final TextEditingController _customCategoryController;
  late int _hours = (widget.existing?.minutes ?? 60) ~/ 60;
  late int _minutes = (widget.existing?.minutes ?? 60) % 60;
  late CategoryLimitAction _action =
      widget.existing?.action ?? CategoryLimitAction.alert;
  late final Set<String> _excluded = {...?widget.existing?.excluded};
  String? _error;

  /// Native apps currently filed under the selected category.
  List<MapEntry<String, String>> _appsInCategory() {
    final category = (_selectedCategory == _otherValue
            ? _customCategoryController.text
            : _selectedCategory ?? '')
        .trim()
        .toLowerCase();
    if (category.isEmpty) return const [];
    final store = AppDataStore();
    final apps = <MapEntry<String, String>>[];
    for (final id in store.allAppNames) {
      if (id.startsWith('web:')) continue;
      final c = store.getAppMetadata(id)?.category.trim().toLowerCase();
      if (c == category) apps.add(MapEntry(id, store.displayNameFor(id)));
    }
    apps.sort((a, b) => a.value.toLowerCase().compareTo(b.value.toLowerCase()));
    return apps;
  }

  @override
  void initState() {
    super.initState();
    final customFromApps = AppDataStore().allCustomCategories;
    final customFromLimits =
        CategoryLimits.instance.limits.map((l) => l.category);
    _categories = AppCategories.getAllCategories(
      additionalCategories: [...customFromApps, ...customFromLimits],
      currentCategory: widget.existing?.category,
    );

    final existing = widget.existing?.category.trim();
    if (existing == null || existing.isEmpty) {
      _selectedCategory = null;
      _customCategoryController = TextEditingController();
    } else if (_categories.any((c) => c.toLowerCase() == existing.toLowerCase())) {
      _selectedCategory = _categories
          .firstWhere((c) => c.toLowerCase() == existing.toLowerCase());
      _customCategoryController = TextEditingController();
    } else {
      _selectedCategory = _otherValue;
      _customCategoryController = TextEditingController(text: existing);
    }
  }

  @override
  void dispose() {
    _customCategoryController.dispose();
    super.dispose();
  }

  void _submit(AppLocalizations l10n) {
    final category = (_selectedCategory == _otherValue)
        ? _customCategoryController.text.trim()
        : (_selectedCategory ?? '').trim();
    final minutes = _hours * 60 + _minutes;
    final error = category.isEmpty
        ? l10n.clErrorCategory
        : (minutes <= 0 ? l10n.clErrorLimit : null);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    AppCategories.addCustomCategory(category);
    Navigator.of(context).pop(CategoryLimit(
      id: widget.existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      category: category,
      minutes: minutes.clamp(1, CategoryLimits.maxMinutes),
      enabled: widget.existing?.enabled ?? true,
      action: _action,
      excluded: _excluded.toList(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ContentDialog(
      title: Text(widget.existing == null ? l10n.clAdd : l10n.clEdit),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoLabel(
            label: l10n.crCategoryLabel,
            child: ComboBox<String>(
              value: _selectedCategory,
              isExpanded: true,
              placeholder: Text(l10n.crCategoryHint),
              items: [
                for (final n in _categories)
                  ComboBoxItem<String>(value: n, child: Text(n)),
                ComboBoxItem<String>(
                  value: _otherValue,
                  child: Text(l10n.customCategory),
                ),
              ],
              onChanged: (v) {
                setState(() {
                  _selectedCategory = v;
                  if (_error != null) _error = null;
                });
              },
            ),
          ),
          if (_selectedCategory == _otherValue) ...[
            const SizedBox(height: 8),
            TextBox(
              controller: _customCategoryController,
              placeholder: l10n.customCategoryPlaceholder,
              autofocus: true,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
          ],
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.clLimitLabel,
            child: DurationFields(
              hours: _hours,
              minutes: _minutes,
              onHoursChanged: (v) => setState(() => _hours = v),
              onMinutesChanged: (v) => setState(() => _minutes = v),
            ),
          ),
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.clActionLabel,
            child: ComboBox<CategoryLimitAction>(
              value: _action,
              isExpanded: true,
              items: [
                ComboBoxItem(
                    value: CategoryLimitAction.alert,
                    child: Text(l10n.clActionAlert)),
                ComboBoxItem(
                    value: CategoryLimitAction.soft,
                    child: Text(l10n.clActionSoft)),
                ComboBoxItem(
                    value: CategoryLimitAction.hard,
                    child: Text(l10n.clActionHard)),
              ],
              onChanged: (v) => setState(() => _action = v ?? _action),
            ),
          ),
          Builder(builder: (context) {
            final apps = _appsInCategory();
            if (apps.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: InfoLabel(
                label: l10n.clExcludedLabel,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.clExcludedHint,
                        style: FluentTheme.of(context).typography.caption),
                    const SizedBox(height: 4),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 140),
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          for (final a in apps)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Checkbox(
                                checked: _excluded.contains(a.key),
                                content: Text(a.value,
                                    overflow: TextOverflow.ellipsis),
                                onChanged: (v) => setState(() {
                                  if (v == true) {
                                    _excluded.add(a.key);
                                  } else {
                                    _excluded.remove(a.key);
                                  }
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_error!, style: TextStyle(color: Colors.red)),
            ),
        ],
      ),
      actions: [
        Button(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => _submit(l10n), child: Text(l10n.save)),
      ],
    );
  }
}

class DailyDigestSection extends StatefulWidget {
  const DailyDigestSection({super.key});

  @override
  State<DailyDigestSection> createState() => _DailyDigestSectionState();
}

class _DailyDigestSectionState extends State<DailyDigestSection> {
  final SettingsManager _settings = SettingsManager();
  late bool _enabled = _settings.getSetting('dailyDigest.enabled') == true;
  late int _hour =
      ((_settings.getSetting('dailyDigest.hour') as num?)?.toInt() ?? 21).clamp(0, 23);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SettingsCard(
      title: l10n.ddTitle,
      icon: FluentIcons.mail,
      children: [
        SettingRow(
          title: l10n.ddToggleTitle,
          description: l10n.ddToggleDescription,
          showDivider: _enabled,
          control: ToggleSwitch(
            checked: _enabled,
            onChanged: (v) {
              _settings.updateSetting('dailyDigest.enabled', v);
              setState(() => _enabled = v);
            },
          ),
        ),
        if (_enabled)
          SettingRow(
            title: l10n.ddHourLabel,
            description: '',
            showDivider: false,
            control: ComboBox<int>(
              value: _hour,
              items: [
                for (var h = 0; h < 24; h++)
                  ComboBoxItem(
                      value: h, child: Text('${h.toString().padLeft(2, '0')}:00')),
              ],
              onChanged: (v) {
                if (v == null) return;
                _settings.updateSetting('dailyDigest.hour', v);
                setState(() => _hour = v);
              },
            ),
          ),
      ],
    );
  }
}

// ============== CATEGORY VISIBILITY ==============

class CategoryVisibilitySection extends StatefulWidget {
  const CategoryVisibilitySection({super.key});

  @override
  State<CategoryVisibilitySection> createState() =>
      _CategoryVisibilitySectionState();
}

class _CategoryVisibilitySectionState extends State<CategoryVisibilitySection> {
  final CategoryVisibilities _visibility = CategoryVisibilities.instance;

  String _label(AppLocalizations l10n, CategoryVisibility v) => switch (v) {
        CategoryVisibility.normal => l10n.cvNormal,
        CategoryVisibility.private => l10n.cvPrivate,
        CategoryVisibility.hidden => l10n.cvHidden,
      };

  Widget _picker(AppLocalizations l10n, String category) => ComboBox<CategoryVisibility>(
        value: _visibility.of(category),
        items: [
          for (final v in CategoryVisibility.values)
            ComboBoxItem(value: v, child: Text(_label(l10n, v))),
        ],
        onChanged: (v) {
          if (v != null) _visibility.set(category, v);
        },
      );

  Future<void> _add() async {
    final taken = _visibility.configured.keys.map((k) => k.toLowerCase()).toSet();
    final all = <String>{
      ...CategoryCatalog.categories.map((c) => c.name),
      ...AppDataStore().allCustomCategories,
    }.where((c) => !taken.contains(c.toLowerCase())).toList()
      ..sort();
    if (all.isEmpty) return;
    final picked = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        return ContentDialog(
          title: Text(l10n.cvAdd),
          content: SizedBox(
            height: 280,
            child: ListView(
              children: [
                for (final c in all)
                  ListTile.selectable(
                    title: Text(c),
                    onPressed: () => Navigator.of(ctx).pop(c),
                  ),
              ],
            ),
          ),
          actions: [
            Button(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.cancel)),
          ],
        );
      },
    );
    // New entries start private; the picker on the row changes it.
    if (picked != null) _visibility.set(picked, CategoryVisibility.private);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);

    return ListenableBuilder(
      listenable: _visibility,
      builder: (context, _) {
        final entries = _visibility.configured.keys.toList()..sort();
        return SettingsCard(
          title: l10n.cvTitle,
          icon: FluentIcons.hide3,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(l10n.cvDescription, style: theme.typography.caption),
            ),
            for (final c in entries)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(c,
                          overflow: TextOverflow.ellipsis,
                          style: theme.typography.bodyStrong),
                    ),
                    _picker(l10n, c),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Button(onPressed: _add, child: Text(l10n.cvAdd)),
              ),
            ),
          ],
        );
      },
    );
  }
}
