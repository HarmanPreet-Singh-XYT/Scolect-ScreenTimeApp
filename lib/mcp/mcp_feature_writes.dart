import 'package:screentime/utils/category_limits.dart';
import 'package:screentime/utils/category_rules.dart';
import 'package:screentime/utils/manual_log.dart';

import 'mcp_actions.dart';
import 'mcp_change.dart';
import 'mcp_data.dart';
import 'mcp_features.dart';
import 'mcp_guard.dart';
import 'mcp_policy.dart';
import 'mcp_protocol.dart';
import 'mcp_tools.dart';
import 'mcp_write_tools.dart';
import 'package:screentime/tray/tray_settings.dart';
import 'mcp_feature_tools.dart' show kTrayActionNames;

/// Write tools for the app's other features (category limits, manual log,
/// settings, rules, categories, names, visibility, blocking). They share the
/// approval, rate-limit, logging and undo plumbing of [McpWriteTools].
///
/// Ground rules, enforced here and not left to the model:
///  * an assistant may tighten privacy (make private/hidden) but never loosen it;
///  * it may never create, weaken or delete a `hard` block, or set `hard`
///    blocking behavior;
///  * free text is cleaned and category names must already exist;
///  * every change can be undone from Scolect unless it is a plain dismissal,
///    and an undo refuses when the user changed the value since.
class McpFeatureWrites {
  McpFeatureWrites(this.core);

  final McpWriteTools core;

  McpDataReader get _reader => core.reader;
  McpPolicy get _policy => core.policy;
  McpFeatures get _f => core.features;
  McpActions get _actions => core.actions;

  static const Duration _timeout = Duration(seconds: 60);
  static const int _maxCategoryLimits = 30;
  static const int _maxCustomCategories = 50;

  static Json _schema(Json props, List<String> required) => {
        'type': 'object',
        'properties': props,
        'required': required,
        'additionalProperties': false,
      };

  static const String _approve = 'The user is asked to approve the change in Scolect.';

  McpTool _tool(String name, String title, String description, String group,
          Json schema, Future<Json> Function(Json, McpCaller) handler,
          {bool idempotent = false}) =>
      McpTool(
        name: name,
        title: title,
        description: '$description $_approve',
        group: group,
        readOnly: false,
        idempotent: idempotent ? true : null,
        timeout: _timeout,
        inputSchema: schema,
        handler: handler,
      );

  List<McpTool> build() => [
        _tool(
          'set_category_limit',
          'Set a category limit',
          'Create or change the daily limit for a whole category of apps (see list_category_limits). "alert" only notifies; "soft" shows an overlay the user can dismiss. A blocking ("hard") limit can only be set by the user.',
          McpGroups.limits,
          _schema({
            'category': {'type': 'string', 'description': 'An existing category name.'},
            'minutes': {'type': 'integer', 'minimum': 1, 'maximum': 1440, 'description': 'Daily limit in minutes.'},
            'action': {'type': 'string', 'enum': ['alert', 'soft'], 'default': 'alert'},
          }, ['category', 'minutes']),
          _setCategoryLimit,
          idempotent: true,
        ),
        _tool(
          'delete_category_limit',
          'Remove a category limit',
          'Remove the daily limit of a category. Limits that block apps ("hard") cannot be removed this way.',
          McpGroups.limits,
          _schema({'category': {'type': 'string', 'description': 'Category name.'}}, ['category']),
          _deleteCategoryLimit,
          idempotent: true,
        ),
        _tool(
          'exclude_from_category_limit',
          'Exclude an app from a category limit',
          'Exclude an app from a category\'s limit (it then does not count towards it and is never blocked by it), or include it again. Limits that block apps ("hard") cannot be edited this way.',
          McpGroups.limits,
          _schema({
            'category': {'type': 'string', 'description': 'Category name of an existing limit.'},
            'app': {'type': 'string', 'description': 'App name as shown in Scolect.'},
            'excluded': {'type': 'boolean', 'description': 'true to exclude, false to include again.'},
          }, ['category', 'app', 'excluded']),
          _excludeApp,
          idempotent: true,
        ),
        _tool(
          'add_manual_entry',
          'Log time by hand',
          'Add a block of time to the manual log (a meeting, reading, offline work), kept apart from tracked app time. It ends now unless "endedMinutesAgo" says otherwise.',
          McpGroups.manual,
          _schema({
            'label': {'type': 'string', 'minLength': 1, 'maxLength': 60},
            'minutes': {'type': 'integer', 'minimum': 1, 'maximum': 1440},
            'endedMinutesAgo': {'type': 'integer', 'minimum': 0, 'maximum': 10080, 'default': 0},
          }, ['label', 'minutes']),
          _addManual,
        ),
        _tool(
          'delete_manual_entry',
          'Delete a manual time entry',
          'Delete one entry of the manual log (ids come from get_manual_log).',
          McpGroups.manual,
          _schema({'id': {'type': 'string', 'description': 'Entry id from get_manual_log.'}}, ['id']),
          _deleteManual,
        ),
        _tool(
          'start_stopwatch',
          'Start the stopwatch',
          'Start the manual-log stopwatch with a label. Only one can run at a time.',
          McpGroups.manual,
          _schema({'label': {'type': 'string', 'minLength': 1, 'maxLength': 60}}, ['label']),
          _startStopwatch,
        ),
        _tool(
          'stop_stopwatch',
          'Stop the stopwatch',
          'Stop the running manual-log stopwatch and record the elapsed time as an entry.',
          McpGroups.manual,
          _schema({}, []),
          _stopStopwatch,
        ),
        _tool(
          'set_focus_settings',
          'Change focus settings',
          'Change the focus (Pomodoro) setup: work, short break and long break minutes, auto start, blocking distractions. Give only what should change.',
          McpGroups.focus,
          _schema({
            'workMinutes': {'type': 'integer', 'minimum': 1, 'maximum': 240},
            'shortBreakMinutes': {'type': 'integer', 'minimum': 1, 'maximum': 240},
            'longBreakMinutes': {'type': 'integer', 'minimum': 1, 'maximum': 240},
            'autoStart': {'type': 'boolean'},
            'blockDistractions': {'type': 'boolean'},
          }, []),
          _focusSettings,
          idempotent: true,
        ),
        _tool(
          'set_tray_settings',
          'Change tray icon settings',
          'Change what a click, double click and right click on the tray icon do, or turn the quick view popup on or off. At least one click has to open the menu or the quick view, since that is where Exit is. Give only what should change.',
          McpGroups.general,
          _schema({
            'quickView': {'type': 'boolean', 'description': 'The popup with today\'s summary.'},
            for (final k in ['click', 'doubleClick', 'rightClick'])
              k: {'type': 'string', 'enum': kTrayActionNames.values.toList()},
          }, []),
          _traySettings,
          idempotent: true,
        ),
        _tool(
          'set_alert_settings',
          'Change alert settings',
          'Change how limit alerts are delivered: popup, repeated reminders, sound, system notification and the reminder interval. Give only what should change. It cannot change what happens at a limit.',
          McpGroups.limits,
          _schema({
            'popup': {'type': 'boolean'},
            'repeatedReminders': {'type': 'boolean'},
            'sound': {'type': 'boolean'},
            'systemNotification': {'type': 'boolean'},
            'reminderEveryMinutes': {'type': 'integer', 'minimum': 1, 'maximum': 240},
          }, []),
          _alertSettings,
          idempotent: true,
        ),
        _tool(
          'set_notification_types',
          'Change notification types',
          'Turn Scolect notifications on or off: the master switch and the focus-mode, screen-time and per-app types. Give only what should change.',
          McpGroups.limits,
          _schema({
            'enabled': {'type': 'boolean'},
            'focusMode': {'type': 'boolean'},
            'screenTime': {'type': 'boolean'},
            'appScreenTime': {'type': 'boolean'},
          }, []),
          _notificationTypes,
          idempotent: true,
        ),
        _tool(
          'set_daily_digest',
          'Change the daily digest',
          'Turn the end-of-day summary notification on or off and choose the hour (0-23). Give only what should change.',
          McpGroups.limits,
          _schema({
            'enabled': {'type': 'boolean'},
            'hour': {'type': 'integer', 'minimum': 0, 'maximum': 23},
          }, []),
          _digest,
          idempotent: true,
        ),
        _tool(
          'update_category_rule',
          'Edit a category rule',
          'Change a category rule (ids come from list_category_rules): turn it on or off, change its category, or change the text it looks for.',
          McpGroups.apps,
          _schema({
            'id': {'type': 'string'},
            'enabled': {'type': 'boolean'},
            'category': {'type': 'string', 'description': 'An existing category name.'},
            'contains': {'type': 'string', 'minLength': 2, 'maxLength': 60, 'description': 'Plain text to look for (not a pattern).'},
          }, ['id']),
          _updateRule,
          idempotent: true,
        ),
        _tool(
          'delete_category_rule',
          'Delete a category rule',
          'Delete one category rule (ids come from list_category_rules). Apps already categorized keep their category.',
          McpGroups.apps,
          _schema({'id': {'type': 'string'}}, ['id']),
          _deleteRule,
          idempotent: true,
        ),
        _tool(
          'move_category_rule',
          'Reorder a category rule',
          'Move a category rule to a position in the list (1 = checked first). The first matching rule wins.',
          McpGroups.apps,
          _schema({
            'id': {'type': 'string'},
            'position': {'type': 'integer', 'minimum': 1},
          }, ['id', 'position']),
          _moveRule,
          idempotent: true,
        ),
        _tool(
          'create_category',
          'Create a category',
          'Create a custom category that apps and websites can then be placed in.',
          McpGroups.control,
          _schema({'name': {'type': 'string', 'minLength': 2, 'maxLength': 40}}, ['name']),
          _createCategory,
          idempotent: true,
        ),
        _tool(
          'rename_item',
          'Rename an app or website',
          'Change the name Scolect shows for an app or website. It does not change tracking.',
          McpGroups.apps,
          _schema({
            'type': {'type': 'string', 'enum': ['app', 'website']},
            'name': {'type': 'string', 'description': 'Current app name or domain.'},
            'newName': {'type': 'string', 'minLength': 1, 'maxLength': 60},
          }, ['type', 'name', 'newName']),
          _renameItem,
          idempotent: true,
        ),
        _tool(
          'set_category_visibility',
          'Make a category private or hidden',
          'Make every item in a category private or hidden in Scolect. It can only make things more private; showing them again is up to the user. Items become invisible to this connection too.',
          McpGroups.control,
          _schema({
            'category': {'type': 'string', 'description': 'An existing category name.'},
            'visibility': {'type': 'string', 'enum': ['private', 'hidden']},
          }, ['category', 'visibility']),
          _setVisibility,
          idempotent: true,
        ),
        _tool(
          'mark_private',
          'Mark an app or website private',
          'Mark an app or website private, so it is only shown in Scolect with private mode unlocked. It stops being visible to this connection. Making it visible again is up to the user.',
          McpGroups.apps,
          _schema({
            'type': {'type': 'string', 'enum': ['app', 'website']},
            'name': {'type': 'string', 'description': 'App name or domain.'},
          }, ['type', 'name']),
          _markPrivate,
          idempotent: true,
        ),
        _tool(
          'rename_browser',
          'Rename a browser',
          'Change the name Scolect shows for a synced browser (names come from list_browsers).',
          McpGroups.websites,
          _schema({
            'browser': {'type': 'string', 'description': 'Current browser name.'},
            'name': {'type': 'string', 'minLength': 1, 'maxLength': 40},
          }, ['browser', 'name']),
          _renameBrowser,
          idempotent: true,
        ),
        _tool(
          'dismiss_insight',
          'Dismiss an insight',
          'Dismiss one insight so it stops showing (ids come from get_insights). This cannot be undone from Scolect.',
          McpGroups.apps,
          _schema({'id': {'type': 'string'}}, ['id']),
          _dismissInsight,
        ),
        _tool(
          'set_blocking_behavior',
          'Set what happens at a limit',
          'Choose what happens when a daily limit is reached: "none" (reminder only) or "soft" (an overlay the user can dismiss). Hard blocking can only be chosen by the user, and a hard setting cannot be changed this way.',
          McpGroups.limits,
          _schema({
            'behavior': {'type': 'string', 'enum': ['none', 'soft']},
          }, ['behavior']),
          _blocking,
          idempotent: true,
        ),
        _tool(
          'set_idle_timeout',
          'Set the idle timeout',
          'Set after how many seconds without input Scolect treats the user as idle (10 to 3600).',
          McpGroups.control,
          _schema({
            'seconds': {'type': 'integer', 'minimum': 10, 'maximum': 3600},
          }, ['seconds']),
          _idle,
          idempotent: true,
        ),
      ];

  // ── argument helpers ────────────────────────────────────────────────────

  static String _text(Json a, String key, {int max = 60, int min = 1}) {
    final v = a[key];
    if (v is! String) throw McpToolException('"$key" is required.');
    final t = sanitizeUntrustedText(v, maxLength: max).trim();
    if (t.length < min) {
      throw McpToolException('"$key" must be at least $min character${min == 1 ? '' : 's'}.');
    }
    return t;
  }

  static int _num(Json a, String key, int min, int max, {bool required = true, int? def}) {
    final v = a[key];
    if (v == null) {
      if (def != null) return def;
      if (required) throw McpToolException('"$key" is required.');
      return -1;
    }
    if (v is! num || !v.isFinite || v != v.toInt()) throw McpToolException('"$key" must be a whole number.');
    final n = v.toInt();
    if (n < min || n > max) throw McpToolException('"$key" must be between $min and $max.');
    return n;
  }

  static bool? _flag(Json a, String key) {
    final v = a[key];
    if (v == null) return null;
    if (v is! bool) throw McpToolException('"$key" must be true or false.');
    return v;
  }

  static String _norm(String s) => s.trim().toLowerCase();

  static String _plain(String pattern) =>
      sanitizeUntrustedText(pattern.replaceAllMapped(RegExp(r'\\(.)'), (m) => m[1]!), maxLength: 60);

  void _scope(bool site) {
    if (site ? !_policy.scopeWebsites : !_policy.scopeApps) {
      throw McpToolException('The user has not allowed access to ${site ? 'websites' : 'apps'}.');
    }
  }

  static bool _isSite(Json a) {
    final t = a['type'];
    if (t != 'app' && t != 'website') throw const McpToolException('"type" must be "app" or "website".');
    return t == 'website';
  }

  Json _noop(String note) => {'applied': false, 'note': note};

  // ── generic settings change ─────────────────────────────────────────────

  static const Set<String> _doubleKeys = {
    'focusModeSettings.workDuration',
    'focusModeSettings.shortBreak',
    'focusModeSettings.longBreak',
  };

  Object? _coerce(String key, Object? v) =>
      _doubleKeys.contains(key) && v is num ? v.toDouble() : v;

  bool _same(Object? a, Object? b) => a is num && b is num ? a == b : a == b;

  Future<void> _applySetting(String key, Object? v) async {
    final value = _coerce(key, v);
    if (key == 'tracking.idleTimeout' && value is num) {
      await _f.setIdleTimeout(value.toInt());
    } else if (key == 'limitsAlerts.blockingBehavior' && value is String) {
      _f.setBlockingBehavior(value);
    } else {
      _f.setSetting(key, value);
    }
  }

  /// Applies several settings as one approved change. Unchanged values are
  /// skipped; nothing to change means no question for the user.
  Future<Json> _settingsChange({
    required String tool,
    required McpCaller caller,
    required Map<String, Object> wanted,
    required McpChange Function(String details) change,
    required String Function(String key) label,
    Map<String, Object?> current = const {},
  }) async {
    if (wanted.isEmpty) throw const McpToolException('Give at least one value to change.');
    final changes = <String, Map<String, Object?>>{};
    final parts = <String>[];
    wanted.forEach((key, after) {
      // `current` covers settings that have no stored default yet.
      final before = current.containsKey(key) ? current[key] : _f.getSetting(key);
      if (_same(before, after)) return;
      changes[key] = {'b': before, 'a': after};
      parts.add('${label(key)} ${_show(before)} → ${_show(after)}');
    });
    if (changes.isEmpty) return _noop('Already set that way; nothing changed.');
    final details = parts.join(', ');
    return core.commit(
      tool: tool,
      caller: caller,
      change: change(details),
      apply: () async {
        for (final e in changes.entries) {
          await _applySetting(e.key, e.value['a']);
        }
        return true;
      },
      undoSpec: {'k': 'f_settings', 'changes': changes},
      result: () => {'changed': details},
    );
  }

  static String _show(Object? v) => v is bool ? (v ? 'on' : 'off') : (v is num ? '${v is double && v == v.toInt() ? v.toInt() : v}' : '$v');

  // ── category limits ─────────────────────────────────────────────────────

  bool _sameLimit(CategoryLimit a, CategoryLimit b) =>
      a.minutes == b.minutes &&
      a.action == b.action &&
      a.enabled == b.enabled &&
      a.category == b.category &&
      a.excluded.join('|') == b.excluded.join('|');

  Future<Json> _setCategoryLimit(Json a, McpCaller caller) async {
    final category = core.knownCategory(_text(a, 'category', max: 60));
    final minutes = _num(a, 'minutes', 1, 1440);
    final actionArg = a['action'] ?? 'alert';
    if (actionArg == 'hard') {
      throw const McpToolException(
          'Only the user can set a limit that blocks apps. Use "alert" or "soft".');
    }
    if (actionArg != 'alert' && actionArg != 'soft') {
      throw const McpToolException('"action" must be alert or soft.');
    }
    final action = actionArg == 'soft' ? CategoryLimitAction.soft : CategoryLimitAction.alert;
    final limits = _f.categoryLimits;
    final idx = limits.indexWhere((l) => _norm(l.category) == _norm(category));
    final before = idx < 0 ? null : limits[idx];
    if (before?.action == CategoryLimitAction.hard) {
      throw const McpToolException(
          'That limit blocks apps, so only the user can change it in Scolect.');
    }
    if (before != null && before.minutes == minutes && before.action == action && before.enabled) {
      return _noop('That limit is already set; nothing changed.');
    }
    if (before == null && limits.length >= _maxCategoryLimits) {
      throw const McpToolException('There are too many category limits already. Ask the user to remove some.');
    }
    final after = CategoryLimit(
      id: before?.id ?? 'mcp_${DateTime.now().microsecondsSinceEpoch}',
      category: category,
      minutes: minutes,
      action: action,
      excluded: before?.excluded ?? const [],
    );
    final soft = action == CategoryLimitAction.soft;
    return core.commit(
      tool: 'set_category_limit',
      caller: caller,
      change: McpChange(soft ? 'cat_limit_set_soft' : 'cat_limit_set', {
        'category': category,
        'limit': minutes,
        'previous': before?.minutes ?? 0,
      }, 'Set a ${soft ? 'soft' : 'alert'} limit of ${McpTools.formatSeconds(minutes * 60)} a day for the category "$category" (now: ${before == null ? 'none' : McpTools.formatSeconds(before.minutes * 60)})'),
      apply: () async {
        final now = List<CategoryLimit>.of(_f.categoryLimits);
        final i = now.indexWhere((l) => l.id == after.id);
        // The user may have added a limit for this category while we waited.
        if (i < 0 && now.any((l) => _norm(l.category) == _norm(category))) return false;
        if (i < 0) {
          now.add(after);
        } else {
          now[i] = after;
        }
        _f.saveCategoryLimits(now);
        return true;
      },
      undoSpec: {'k': 'f_climit', 'id': after.id, 'before': before?.toJson(), 'after': after.toJson()},
      result: () => {'category': category, 'minutes': minutes, 'action': action.name},
    );
  }

  CategoryLimit? _limitFor(String category) {
    // A limit on a private or hidden category is not visible to assistants.
    if (_f.categoryVisibility.keys.any((k) => _norm(k) == _norm(category))) return null;
    final limits = _f.categoryLimits;
    for (final l in limits) {
      if (_norm(l.category) == _norm(category)) return l;
    }
    return null;
  }

  Future<Json> _deleteCategoryLimit(Json a, McpCaller caller) async {
    final category = _text(a, 'category', max: 60);
    final l = _limitFor(category);
    if (l == null) return _noop('There is no limit for that category; nothing changed.');
    if (l.action == CategoryLimitAction.hard) {
      throw const McpToolException(
          'That limit blocks apps, so only the user can remove it in Scolect.');
    }
    return core.commit(
      tool: 'delete_category_limit',
      caller: caller,
      change: McpChange('cat_limit_delete', {'category': l.category},
          'Remove the daily limit for the category "${l.category}"'),
      apply: () async {
        _f.saveCategoryLimits([
          for (final x in _f.categoryLimits)
            if (x.id != l.id) x,
        ]);
        return true;
      },
      undoSpec: {'k': 'f_climit', 'id': l.id, 'before': l.toJson(), 'after': null},
      result: () => {'category': l.category},
    );
  }

  Future<Json> _excludeApp(Json a, McpCaller caller) async {
    _scope(false);
    final category = _text(a, 'category', max: 60);
    final excluded = _flag(a, 'excluded');
    if (excluded == null) throw const McpToolException('"excluded" is required.');
    final l = _limitFor(category);
    if (l == null) throw const McpToolException('There is no limit for that category. Use list_category_limits.');
    if (l.action == CategoryLimitAction.hard) {
      throw const McpToolException(
          'That limit blocks apps, so only the user can change it in Scolect.');
    }
    final appArg = a['app'];
    if (appArg is! String || appArg.trim().isEmpty) throw const McpToolException('"app" is required.');
    final key = core.target(_reader, appArg, site: false);
    final has = l.excluded.contains(key);
    if (has == excluded) return _noop('Already ${excluded ? 'excluded' : 'included'}; nothing changed.');
    final next = excluded ? [...l.excluded, key] : [for (final e in l.excluded) if (e != key) e];
    final after = l.copyWith(excluded: next);
    final name = _reader.nameForKey(key);
    return core.commit(
      tool: 'exclude_from_category_limit',
      caller: caller,
      change: McpChange(excluded ? 'cat_limit_exclude' : 'cat_limit_include',
          {'category': l.category, 'name': name},
          '${excluded ? 'Exclude' : 'Include'} "$name" ${excluded ? 'from' : 'in'} the limit for the category "${l.category}"'),
      apply: () async {
        _f.saveCategoryLimits([
          for (final x in _f.categoryLimits) x.id == l.id ? after : x,
        ]);
        return true;
      },
      undoSpec: {'k': 'f_climit', 'id': l.id, 'before': l.toJson(), 'after': after.toJson()},
      result: () => {'category': l.category, 'app': name, 'excluded': excluded},
    );
  }

  // ── manual log ──────────────────────────────────────────────────────────

  Future<Json> _addManual(Json a, McpCaller caller) async {
    final label = ManualLog.cleanLabel(_text(a, 'label'));
    if (label.isEmpty) throw const McpToolException('"label" is required.');
    final minutes = _num(a, 'minutes', 1, 1440);
    final ago = _num(a, 'endedMinutesAgo', 0, 10080, required: false, def: 0);
    ManualEntry? made;
    return core.commit(
      tool: 'add_manual_entry',
      caller: caller,
      change: McpChange('manual_add', {'label': label, 'minutes': minutes},
          'Log $minutes min as "$label" in the manual time log'),
      apply: () async {
        // Worked out now, not when asked: approval can take a while.
        final start = DateTime.now().subtract(Duration(minutes: minutes + ago));
        made = await _f.addManual(label, start, Duration(minutes: minutes));
        return made != null;
      },
      undoSpecAfter: () => {'k': 'f_manual_add', 'id': made!.id},
      result: () => {'label': label, 'minutes': minutes, 'id': made!.id},
    );
  }

  Future<Json> _deleteManual(Json a, McpCaller caller) async {
    final id = a['id'];
    if (id is! String || id.isEmpty) throw const McpToolException('"id" is required.');
    final entries = _f.manualEntries;
    final i = entries.indexWhere((e) => e.id == id);
    if (i < 0) throw const McpToolException('No manual entry has that id. Use get_manual_log.');
    final e = entries[i];
    return core.commit(
      tool: 'delete_manual_entry',
      caller: caller,
      change: McpChange('manual_delete', {'label': e.label},
          'Delete the manual time entry "${e.label}" (${McpTools.formatSeconds(e.seconds)})'),
      apply: () async {
        await _f.deleteManual(e.id);
        return true;
      },
      undoSpec: {
        'k': 'f_manual_restore',
        'label': e.label,
        'start': e.start.millisecondsSinceEpoch,
        'seconds': e.seconds,
      },
      result: () => {'deleted': e.label},
    );
  }

  Future<Json> _startStopwatch(Json a, McpCaller caller) async {
    final label = ManualLog.cleanLabel(_text(a, 'label'));
    if (label.isEmpty) throw const McpToolException('"label" is required.');
    if (_f.stopwatch != null) return _noop('A stopwatch is already running.');
    return core.commit(
      tool: 'start_stopwatch',
      caller: caller,
      change: McpChange('stopwatch_start', {'label': label}, 'Start the stopwatch for "$label"'),
      apply: () => _f.startStopwatch(label),
      undoSpec: {'k': 'f_sw_start', 'label': label},
      result: () => {'label': label},
    );
  }

  Future<Json> _stopStopwatch(Json a, McpCaller caller) async {
    final running = _f.stopwatch;
    if (running == null) return _noop('No stopwatch is running.');
    ManualEntry? made;
    return core.commit(
      tool: 'stop_stopwatch',
      caller: caller,
      change: McpChange('stopwatch_stop', {'label': running.label},
          'Stop the stopwatch "${running.label}" and record the time'),
      apply: () async {
        made = await _f.stopStopwatch();
        return made != null;
      },
      undoSpecAfter: () => {'k': 'f_manual_add', 'id': made!.id},
      result: () => {'label': made!.label, 'time': McpTools.dur(made!.seconds)},
    );
  }

  // ── settings tools ──────────────────────────────────────────────────────

  Future<Json> _focusSettings(Json a, McpCaller caller) {
    final w = <String, Object>{};
    void mins(String arg, String key) {
      if (a[arg] != null) w['focusModeSettings.$key'] = _num(a, arg, 1, 240).toDouble();
    }

    mins('workMinutes', 'workDuration');
    mins('shortBreakMinutes', 'shortBreak');
    mins('longBreakMinutes', 'longBreak');
    final auto = _flag(a, 'autoStart');
    if (auto != null) w['focusModeSettings.autoStart'] = auto;
    final block = _flag(a, 'blockDistractions');
    if (block != null) w['focusModeSettings.blockDistractions'] = block;
    const names = {
      'workDuration': 'work min',
      'shortBreak': 'short break min',
      'longBreak': 'long break min',
      'autoStart': 'auto start',
      'blockDistractions': 'block distractions',
    };
    return _settingsChange(
      tool: 'set_focus_settings',
      caller: caller,
      wanted: w,
      label: (k) => names[k.split('.').last] ?? k,
      change: (d) => McpChange('focus_settings', {'details': d}, 'Change focus settings: $d'),
    );
  }

  Future<Json> _traySettings(Json a, McpCaller caller) {
    String? action(String arg) {
      final v = a[arg];
      if (v == null) return null;
      for (final e in kTrayActionNames.entries) {
        if (e.value == v) return e.key;
      }
      throw McpToolException(
          '"$arg" must be one of ${kTrayActionNames.values.join(', ')}.');
    }

    final quickView = _flag(a, 'quickView');
    final wanted = {
      TraySettings.clickKey: action('click'),
      TraySettings.doubleClickKey: action('doubleClick'),
      TraySettings.rightClickKey: action('rightClick'),
    };
    if (!_f.trayHasPopup &&
        (quickView != null || wanted[TraySettings.doubleClickKey] != null)) {
      throw const McpToolException(
          'The quick view and double click are not available on this system.');
    }

    String value(String key, String fallback) =>
        wanted[key] ?? _f.getSetting(key) as String? ?? fallback;
    final popupOn = _f.trayHasPopup &&
        (quickView ?? _f.getSetting(TraySettings.popupEnabledKey) != false);
    final result = TraySettings.resolve(
      (
        click: value(TraySettings.clickKey, TraySettings.popup),
        doubleClick: value(TraySettings.doubleClickKey,
            _f.trayHasPopup ? TraySettings.open : TraySettings.none),
        rightClick: value(TraySettings.rightClickKey, TraySettings.menu),
      ),
      popupEnabled: popupOn,
    );
    // Refuse rather than store something other than what was asked.
    final honoured = {
      TraySettings.clickKey: result.click,
      TraySettings.doubleClickKey: result.doubleClick,
      TraySettings.rightClickKey: result.rightClick,
    };
    if (wanted.entries
        .any((e) => e.value != null && e.value != honoured[e.key])) {
      throw const McpToolException(
          'That cannot be set: at least one click has to open the menu or the quick view (where Exit is), and quick_view needs the quick view turned on.');
    }

    const names = {
      TraySettings.popupEnabledKey: 'quick view',
      TraySettings.clickKey: 'click',
      TraySettings.doubleClickKey: 'double click',
      TraySettings.rightClickKey: 'right click',
    };
    return _settingsChange(
      tool: 'set_tray_settings',
      caller: caller,
      wanted: {
        if (quickView != null) TraySettings.popupEnabledKey: quickView,
        for (final e in wanted.entries)
          if (e.value != null) e.key: e.value!,
      },
      // Never-saved settings have no stored value for undo to go back to.
      current: {
        TraySettings.popupEnabledKey:
            _f.getSetting(TraySettings.popupEnabledKey) ?? true,
        TraySettings.clickKey:
            _f.getSetting(TraySettings.clickKey) ?? TraySettings.popup,
        TraySettings.doubleClickKey:
            _f.getSetting(TraySettings.doubleClickKey) ?? TraySettings.open,
        TraySettings.rightClickKey:
            _f.getSetting(TraySettings.rightClickKey) ?? TraySettings.menu,
      },
      label: (k) => names[k]!,
      change: (d) => McpChange(
          'tray_settings', {'details': d}, 'Change tray icon settings: $d'),
    );
  }

  Future<Json> _alertSettings(Json a, McpCaller caller) {
    final w = <String, Object>{};
    void flag(String arg, String key) {
      final v = _flag(a, arg);
      if (v != null) w[key] = v;
    }

    flag('popup', 'limitsAlerts.popup');
    flag('repeatedReminders', 'limitsAlerts.frequent');
    flag('sound', 'limitsAlerts.sound');
    flag('systemNotification', 'limitsAlerts.system');
    if (a['reminderEveryMinutes'] != null) {
      w['notificationController.reminderFrequency'] = _num(a, 'reminderEveryMinutes', 1, 240);
    }
    const names = {
      'popup': 'popup',
      'frequent': 'repeated reminders',
      'sound': 'sound',
      'system': 'system notification',
      'reminderFrequency': 'reminder every min',
    };
    return _settingsChange(
      tool: 'set_alert_settings',
      caller: caller,
      wanted: w,
      label: (k) => names[k.split('.').last] ?? k,
      change: (d) => McpChange('alert_settings', {'details': d}, 'Change alert settings: $d'),
    );
  }

  Future<Json> _notificationTypes(Json a, McpCaller caller) {
    final w = <String, Object>{};
    for (final k in ['enabled', 'focusMode', 'screenTime', 'appScreenTime']) {
      final v = _flag(a, k);
      if (v != null) w['notifications.$k'] = v;
    }
    const names = {
      'enabled': 'notifications',
      'focusMode': 'focus mode',
      'screenTime': 'screen time',
      'appScreenTime': 'per-app screen time',
    };
    return _settingsChange(
      tool: 'set_notification_types',
      caller: caller,
      wanted: w,
      label: (k) => names[k.split('.').last] ?? k,
      change: (d) => McpChange('notification_types', {'details': d}, 'Change notifications: $d'),
    );
  }

  Future<Json> _digest(Json a, McpCaller caller) {
    final w = <String, Object>{};
    final en = _flag(a, 'enabled');
    if (en != null) w['dailyDigest.enabled'] = en;
    if (a['hour'] != null) w['dailyDigest.hour'] = _num(a, 'hour', 0, 23);
    final on = en ?? (_f.getSetting('dailyDigest.enabled') == true);
    final hour = a['hour'] != null ? _num(a, 'hour', 0, 23) : ((_f.getSetting('dailyDigest.hour') as num?)?.toInt() ?? 21);
    return _settingsChange(
      tool: 'set_daily_digest',
      caller: caller,
      wanted: w,
      label: (k) => k.split('.').last == 'hour' ? 'hour' : 'digest',
      change: (d) => on
          ? McpChange('digest_set', {'hour': hour}, 'Change the daily digest: $d')
          : McpChange('digest_off', const {}, 'Change the daily digest: $d'),
    );
  }

  Future<Json> _blocking(Json a, McpCaller caller) async {
    final b = a['behavior'];
    if (b != 'none' && b != 'soft') {
      throw const McpToolException(
          '"behavior" must be none or soft. Only the user can choose hard blocking.');
    }
    final current = _f.blockingBehavior;
    if (current == 'hard') {
      throw const McpToolException(
          'Hard blocking is on, so only the user can change it in Scolect.');
    }
    return _settingsChange(
      tool: 'set_blocking_behavior',
      caller: caller,
      wanted: {'limitsAlerts.blockingBehavior': b as String},
      current: {'limitsAlerts.blockingBehavior': current},
      label: (_) => 'at a limit',
      change: (d) => McpChange(b == 'soft' ? 'blocking_soft' : 'blocking_none', const {},
          'When a limit is reached: $d'),
    );
  }

  Future<Json> _idle(Json a, McpCaller caller) {
    final s = _num(a, 'seconds', 10, 3600);
    return _settingsChange(
      tool: 'set_idle_timeout',
      caller: caller,
      wanted: {'tracking.idleTimeout': s},
      label: (_) => 'idle after s',
      change: (d) => McpChange('idle_set', {'seconds': s}, 'Change the idle timeout: $d'),
    );
  }

  // ── rules ───────────────────────────────────────────────────────────────

  CategoryRule _ruleById(String id) {
    final rules = _actions.categoryRules;
    for (final r in rules) {
      if (r.id == id) return r;
    }
    throw const McpToolException('No category rule has that id. Use list_category_rules.');
  }

  static Map<String, Object> _ruleJson(CategoryRule r) =>
      {'id': r.id, 'pattern': r.pattern, 'category': r.category, 'enabled': r.enabled};

  static CategoryRule _ruleFrom(Object? j) {
    final m = j as Map;
    return CategoryRule(
      id: m['id'] as String,
      pattern: m['pattern'] as String,
      category: m['category'] as String,
      enabled: m['enabled'] == true,
    );
  }

  bool _sameRule(CategoryRule a, CategoryRule b) =>
      a.pattern == b.pattern && a.category == b.category && a.enabled == b.enabled;

  Future<Json> _updateRule(Json a, McpCaller caller) async {
    final id = a['id'];
    if (id is! String || id.isEmpty) throw const McpToolException('"id" is required.');
    final before = _ruleById(id);
    final enabled = _flag(a, 'enabled');
    final category = a['category'] == null ? null : core.knownCategory(_text(a, 'category', max: 60));
    final text = a['contains'] == null ? null : _text(a, 'contains', min: 2);
    if (enabled == null && category == null && text == null) {
      throw const McpToolException('Give "enabled", "category" or "contains" to change.');
    }
    final after = before.copyWith(
      enabled: enabled,
      category: category,
      pattern: text == null ? null : RegExp.escape(text),
    );
    if (_sameRule(before, after)) return _noop('The rule already looks like that; nothing changed.');
    final shown = text ?? _plain(before.pattern);
    final code = (category != null || text != null)
        ? 'rule_update'
        : (after.enabled ? 'rule_enable' : 'rule_disable');
    return core.commit(
      tool: 'update_category_rule',
      caller: caller,
      change: McpChange(code, {'text': shown, 'category': after.category},
          'Change the category rule for "$shown": goes to "${after.category}", ${after.enabled ? 'on' : 'off'}'),
      apply: () async {
        _actions.saveCategoryRules([
          for (final r in _actions.categoryRules) r.id == id ? after : r,
        ]);
        return true;
      },
      undoSpec: {'k': 'f_rule_edit', 'id': id, 'before': _ruleJson(before), 'after': _ruleJson(after)},
      result: () => {'id': id},
    );
  }

  Future<Json> _deleteRule(Json a, McpCaller caller) async {
    final id = a['id'];
    if (id is! String || id.isEmpty) throw const McpToolException('"id" is required.');
    final rule = _ruleById(id);
    final rules = _actions.categoryRules;
    final index = rules.indexWhere((r) => r.id == id);
    final shown = _plain(rule.pattern);
    return core.commit(
      tool: 'delete_category_rule',
      caller: caller,
      change: McpChange('rule_delete', {'text': shown}, 'Delete the category rule for "$shown"'),
      apply: () async {
        _actions.saveCategoryRules([
          for (final r in _actions.categoryRules)
            if (r.id != id) r,
        ]);
        return true;
      },
      undoSpec: {'k': 'f_rule_restore', 'rule': _ruleJson(rule), 'index': index},
      result: () => {'deleted': shown},
    );
  }

  Future<Json> _moveRule(Json a, McpCaller caller) async {
    final id = a['id'];
    if (id is! String || id.isEmpty) throw const McpToolException('"id" is required.');
    final rule = _ruleById(id);
    final rules = _actions.categoryRules;
    final from = rules.indexWhere((r) => r.id == id);
    final to = _num(a, 'position', 1, rules.length) - 1;
    if (from == to) return _noop('The rule is already at that position; nothing changed.');
    final shown = _plain(rule.pattern);
    return core.commit(
      tool: 'move_category_rule',
      caller: caller,
      change: McpChange('rule_move', {'text': shown, 'position': to + 1},
          'Move the category rule for "$shown" to position ${to + 1}'),
      apply: () async {
        final list = List<CategoryRule>.of(_actions.categoryRules);
        final i = list.indexWhere((r) => r.id == id);
        if (i < 0) return false;
        final r = list.removeAt(i);
        list.insert(to.clamp(0, list.length), r);
        _actions.saveCategoryRules(list);
        return true;
      },
      undoSpec: {'k': 'f_rule_move', 'id': id, 'from': from, 'to': to},
      result: () => {'position': to + 1},
    );
  }

  // ── categories, names, privacy ──────────────────────────────────────────

  bool _categoryUsed(String name) {
    final n = _norm(name);
    for (final k in _reader.source.allKeys) {
      if (_norm(_reader.source.metadata(k)?.category ?? '') == n) return true;
    }
    return false;
  }

  Future<Json> _createCategory(Json a, McpCaller caller) async {
    final name = _text(a, 'name', max: 40, min: 2);
    final lower = _norm(name);
    if (lower == 'all' || lower == 'uncategorized') {
      throw const McpToolException('That name is reserved.');
    }
    final known = <String>{
      for (final c in _reader.source.customCategories) _norm(c),
    };
    try {
      core.knownCategory(name);
      return _noop('That category already exists; nothing changed.');
    } on McpToolException {
      // not known: go on
    }
    if (known.length >= _maxCustomCategories) {
      throw const McpToolException('There are too many custom categories already.');
    }
    return core.commit(
      tool: 'create_category',
      caller: caller,
      change: McpChange('category_create', {'name': name}, 'Create the category "$name"'),
      apply: () async {
        _f.addCustomCategory(name);
        return true;
      },
      undoSpec: {'k': 'f_cat_create', 'name': name},
      result: () => {'category': name},
    );
  }

  Future<Json> _renameItem(Json a, McpCaller caller) async {
    final site = _isSite(a);
    _scope(site);
    final nameArg = a['name'];
    if (nameArg is! String || nameArg.trim().isEmpty) throw const McpToolException('"name" is required.');
    final newName = _text(a, 'newName');
    final key = core.target(_reader, nameArg, site: site);
    final meta = _reader.source.metadata(core.rawKey(key, site));
    final old = site ? (meta?.siteName ?? '') : (meta?.displayName ?? '');
    final shown = _reader.nameForKey(key);
    if (shown == newName) return _noop('It already has that name; nothing changed.');
    return core.commit(
      tool: 'rename_item',
      caller: caller,
      change: McpChange('item_rename', {'name': shown, 'newName': newName},
          'Rename "$shown" to "$newName"'),
      apply: () => _f.renameItem(key, newName),
      undoSpec: {'k': 'f_rename', 'key': key, 'site': site, 'before': old, 'after': newName},
      result: () => {'renamedTo': newName},
    );
  }

  Future<Json> _setVisibility(Json a, McpCaller caller) async {
    final category = core.knownCategory(_text(a, 'category', max: 60), concealed: true);
    final v = a['visibility'];
    if (v != 'private' && v != 'hidden') {
      throw const McpToolException('"visibility" must be private or hidden.');
    }
    final map = _f.categoryVisibility;
    String? current;
    map.forEach((k, val) {
      if (_norm(k) == _norm(category)) current = val;
    });
    if (current == v) return _noop('That category is already $v; nothing changed.');
    if (current == 'hidden' && v == 'private') {
      return _noop('That category is already at least that private; nothing changed.');
    }
    return core.commit(
      tool: 'set_category_visibility',
      caller: caller,
      change: McpChange(v == 'private' ? 'visibility_private' : 'visibility_hidden',
          {'category': category}, 'Make the category "$category" $v'),
      apply: () async {
        _f.setCategoryVisibility(category, v as String);
        return true;
      },
      undoSpec: {'k': 'f_vis', 'category': category, 'before': current ?? 'normal', 'after': v},
      result: () => {'category': category, 'visibility': v},
    );
  }

  Future<Json> _markPrivate(Json a, McpCaller caller) async {
    final site = _isSite(a);
    _scope(site);
    final nameArg = a['name'];
    if (nameArg is! String || nameArg.trim().isEmpty) throw const McpToolException('"name" is required.');
    final key = core.target(_reader, nameArg, site: site);
    final shown = _reader.nameForKey(key);
    return core.commit(
      tool: 'mark_private',
      caller: caller,
      change: McpChange('mark_private', {'name': shown}, 'Mark "$shown" private'),
      apply: () => _f.setPrivate(key, true),
      undoSpec: {'k': 'f_private', 'key': key, 'site': site},
      result: () => {'target': shown},
    );
  }

  Future<Json> _renameBrowser(Json a, McpCaller caller) async {
    _scope(true);
    final q = a['browser'];
    if (q is! String || q.trim().isEmpty) throw const McpToolException('"browser" is required.');
    final name = _text(a, 'name', max: 40);
    final ids = _reader.matchBrowsers(q);
    if (ids.isEmpty) throw const McpToolException('No browser matches that name. Use list_browsers.');
    if (ids.length > 1) throw const McpToolException('Several browsers match. Use the exact name from list_browsers.');
    final id = ids.first;
    final old = _reader.browserName(id);
    if (old == name) return _noop('It already has that name; nothing changed.');
    return core.commit(
      tool: 'rename_browser',
      caller: caller,
      change: McpChange('browser_rename', {'from': old, 'to': name}, 'Rename the browser "$old" to "$name"'),
      apply: () => _f.renameBrowser(id, name),
      undoSpec: {'k': 'f_browser', 'id': id, 'before': old, 'after': name},
      result: () => {'renamedTo': name},
    );
  }

  Future<Json> _dismissInsight(Json a, McpCaller caller) async {
    final id = a['id'];
    if (id is! String || id.isEmpty) throw const McpToolException('"id" is required.');
    final list = await _f.insights();
    final hit = [for (final i in list) if (i.id == id) i];
    if (hit.isEmpty) throw const McpToolException('No insight has that id. Use get_insights.');
    final title = sanitizeUntrustedText(hit.first.title, maxLength: 80);
    return core.commit(
      tool: 'dismiss_insight',
      caller: caller,
      change: McpChange('insight_dismiss', {'title': title}, 'Dismiss the insight "$title"'),
      apply: () async {
        await _f.dismissInsight(id);
        return true;
      },
      result: () => {'dismissed': true},
    );
  }

  // ── undo ────────────────────────────────────────────────────────────────

  Future<void> Function()? undoFrom(Map<String, dynamic> spec) {
    switch (spec['k']) {
      case 'f_settings':
        final raw = spec['changes'];
        if (raw is! Map) return null;
        final changes = <String, Map>{
          for (final e in raw.entries)
            if (e.key is String && e.value is Map) e.key as String: e.value as Map,
        };
        if (changes.isEmpty) return null;
        return () async {
          for (final e in changes.entries) {
            if (!_same(_f.getSetting(e.key), _coerce(e.key, e.value['a']))) {
              throw const McpUndoRefused('stale_value');
            }
          }
          for (final e in changes.entries) {
            final b = e.value['b'];
            if (b != null) await _applySetting(e.key, b);
          }
        };
      case 'f_climit':
        final id = spec['id'];
        if (id is! String) return null;
        final before = spec['before'] == null ? null : CategoryLimit.fromJson(spec['before']);
        final after = spec['after'] == null ? null : CategoryLimit.fromJson(spec['after']);
        if (before == null && after == null) return null;
        return () async {
          final now = List<CategoryLimit>.of(_f.categoryLimits);
          final i = now.indexWhere((l) => l.id == id);
          if (after == null) {
            if (i >= 0 || now.any((l) => _norm(l.category) == _norm(before!.category))) {
              throw const McpUndoRefused('stale_value');
            }
            now.add(before!);
          } else {
            if (i < 0 || !_sameLimit(now[i], after)) throw const McpUndoRefused('stale_value');
            if (before == null) {
              now.removeAt(i);
            } else {
              now[i] = before;
            }
          }
          _f.saveCategoryLimits(now);
        };
      case 'f_manual_add':
        final id = spec['id'];
        if (id is! String) return null;
        return () async {
          final has = (_f.manualEntries).any((e) => e.id == id);
          if (!has) throw const McpUndoRefused('stale_value');
          await _f.deleteManual(id);
        };
      case 'f_manual_restore':
        final label = spec['label'], start = spec['start'], secs = spec['seconds'];
        if (label is! String || start is! int || secs is! int) return null;
        return () async {
          await _f.addManual(label, DateTime.fromMillisecondsSinceEpoch(start), Duration(seconds: secs));
        };
      case 'f_sw_start':
        final label = spec['label'];
        if (label is! String) return null;
        return () async {
          final sw = _f.stopwatch;
          if (sw == null || sw.label != label) throw const McpUndoRefused('stale_value');
          await _f.discardStopwatch();
        };
      case 'f_rule_edit':
        final id = spec['id'];
        if (id is! String || spec['before'] is! Map || spec['after'] is! Map) return null;
        final before = _ruleFrom(spec['before']);
        final after = _ruleFrom(spec['after']);
        return () async {
          final now = _actions.categoryRules;
          final i = now.indexWhere((r) => r.id == id);
          if (i < 0) throw const McpUndoRefused('rule_gone');
          if (!_sameRule(now[i], after)) throw const McpUndoRefused('stale_value');
          final list = List<CategoryRule>.of(now);
          list[i] = before;
          _actions.saveCategoryRules(list);
        };
      case 'f_rule_restore':
        if (spec['rule'] is! Map || spec['index'] is! int) return null;
        final rule = _ruleFrom(spec['rule']);
        final index = spec['index'] as int;
        return () async {
          final now = List<CategoryRule>.of(_actions.categoryRules);
          if (now.any((r) => r.id == rule.id)) throw const McpUndoRefused('stale_value');
          now.insert(index.clamp(0, now.length), rule);
          _actions.saveCategoryRules(now);
        };
      case 'f_rule_move':
        final id = spec['id'], from = spec['from'], to = spec['to'];
        if (id is! String || from is! int || to is! int) return null;
        return () async {
          final now = List<CategoryRule>.of(_actions.categoryRules);
          final i = now.indexWhere((r) => r.id == id);
          if (i < 0) throw const McpUndoRefused('rule_gone');
          if (i != to) throw const McpUndoRefused('stale_value');
          final r = now.removeAt(i);
          now.insert(from.clamp(0, now.length), r);
          _actions.saveCategoryRules(now);
        };
      case 'f_cat_create':
        final name = spec['name'];
        if (name is! String) return null;
        return () async {
          if (_categoryUsed(name)) throw const McpUndoRefused('stale_value');
          _f.removeCustomCategory(name);
        };
      case 'f_rename':
        final key = spec['key'], site = spec['site'] == true;
        final before = spec['before'], after = spec['after'];
        if (key is! String || before is! String || after is! String) return null;
        return () async {
          final m = _reader.source.metadata(core.rawKey(key, site));
          final now = site ? (m?.siteName ?? '') : (m?.displayName ?? '');
          if (now != after) throw const McpUndoRefused('stale_value');
          await _f.renameItem(key, before);
        };
      case 'f_vis':
        final cat = spec['category'], before = spec['before'], after = spec['after'];
        if (cat is! String || before is! String || after is! String) return null;
        return () async {
          String now = 'normal';
          (_f.categoryVisibility).forEach((k, v) {
            if (_norm(k) == _norm(cat)) now = v;
          });
          if (now != after) throw const McpUndoRefused('stale_value');
          _f.setCategoryVisibility(cat, before);
        };
      case 'f_private':
        final key = spec['key'], site = spec['site'] == true;
        if (key is! String) return null;
        return () async {
          final m = _reader.source.metadata(core.rawKey(key, site));
          if (m == null || !m.isPrivate) throw const McpUndoRefused('stale_value');
          await _f.setPrivate(key, false);
        };
      case 'f_browser':
        final id = spec['id'], before = spec['before'], after = spec['after'];
        if (id is! String || before is! String || after is! String) return null;
        return () async {
          if (_reader.browserName(id) != after) throw const McpUndoRefused('stale_value');
          await _f.renameBrowser(id, before);
        };
    }
    return null;
  }
}
