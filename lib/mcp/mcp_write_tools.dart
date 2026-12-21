import 'package:screentime/sections/controller/category_catalog.dart';
import 'package:screentime/utils/category_rules.dart';

import 'mcp_actions.dart';
import 'mcp_approvals.dart';
import 'mcp_change.dart';
import 'mcp_data.dart';
import 'mcp_feature_writes.dart';
import 'mcp_features.dart';
import 'mcp_guard.dart';
import 'mcp_policy.dart';
import 'mcp_protocol.dart';
import 'mcp_tools.dart';

/// Tools that change settings. Each one:
///  1. validates its arguments and resolves the target (never a private item),
///  2. builds a plain-language summary of the exact change,
///  3. asks the user in Scolect unless the tool is set to `on`,
///  4. applies it through the same controllers the UI uses, and
///  5. records it (with an undo) in [McpChangeLog].
///
/// They are only listed when `mcp.allowWrites` is on, and a per-tool setting
/// of `off` hides them. The server never trusts the `readOnlyHint` annotation.
int _idCount = 0;

/// An id for something an assistant creates. The clock alone is not enough:
/// on Windows two calls can read the same time, and deleting one of the two
/// would then delete both.
String newMcpId() =>
    'mcp_${DateTime.now().microsecondsSinceEpoch}_${_idCount++}';

class McpWriteTools {
  McpWriteTools({
    required this.reader,
    required this.policy,
    required this.actions,
    required this.approvals,
    required this.changes,
    McpFeatures? features,
    McpRateLimiter? limiter,
  })  : features = features ?? AppFeatures(),
        _limiter = limiter ?? McpRateLimiter(maxPerWindow: 10);

  final McpFeatures features;
  late final McpFeatureWrites featureWrites = McpFeatureWrites(this);

  final McpDataReader reader;
  final McpPolicy policy;
  final McpActions actions;
  final McpApprovals approvals;
  final McpChangeLog changes;
  final McpRateLimiter _limiter;

  static const Duration _toolTimeout = Duration(seconds: 60);

  static Json _schema(Json props, List<String> required) => {
        'type': 'object',
        'properties': props,
        'required': required,
        'additionalProperties': false,
      };

  List<McpTool> build() => [
        McpTool(
          name: 'set_app_limit',
          title: 'Set an app limit',
          description:
              'Set or remove the daily time limit for one app. The user is asked to approve the change in Scolect.',
          group: McpGroups.apps,
          readOnly: false,
          idempotent: true,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'app': {'type': 'string', 'description': 'App name as shown in Scolect.'},
            'minutes': {
              'type': 'integer',
              'minimum': 0,
              'maximum': 1440,
              'description': 'Daily limit in minutes. 0 removes the limit.',
            },
          }, ['app', 'minutes']),
          handler: (a, c) => _setLimit(a, c, 'set_app_limit', site: false),
        ),
        McpTool(
          name: 'set_site_limit',
          title: 'Set a website limit',
          description:
              'Set or remove the daily time limit for one website. The user is asked to approve the change in Scolect.',
          group: McpGroups.websites,
          readOnly: false,
          idempotent: true,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'domain': {'type': 'string', 'description': 'Domain such as github.com.'},
            'minutes': {
              'type': 'integer',
              'minimum': 0,
              'maximum': 1440,
              'description': 'Daily limit in minutes. 0 removes the limit.',
            },
          }, ['domain', 'minutes']),
          handler: (a, c) => _setLimit(a, c, 'set_site_limit', site: true),
        ),
        McpTool(
          name: 'set_overall_limit',
          title: 'Set the overall daily limit',
          description:
              'Set or turn off the limit on total daily screen time. The user is asked to approve the change in Scolect.',
          group: McpGroups.limits,
          readOnly: false,
          idempotent: true,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'minutes': {
              'type': 'integer',
              'minimum': 0,
              'maximum': 1440,
              'description': 'Daily limit in minutes. 0 turns the limit off.',
            },
          }, ['minutes']),
          handler: _setOverall,
        ),
        McpTool(
          name: 'set_category',
          title: 'Change a category',
          description:
              'Move an app or website into an existing category (see list_categories). The user is asked to approve the change in Scolect.',
          group: McpGroups.control,
          readOnly: false,
          idempotent: true,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'type': {'type': 'string', 'enum': ['app', 'website']},
            'name': {'type': 'string', 'description': 'App name or domain.'},
            'category': {'type': 'string', 'description': 'An existing category name.'},
          }, ['type', 'name', 'category']),
          handler: _setCategory,
        ),
        McpTool(
          name: 'hide_item',
          title: 'Hide an app or website',
          description:
              'Hide an app or website from Scolect\'s lists (it stops showing in the app and in this connection). It cannot be shown again through this connection; the user can unhide it in Scolect, or undo the change there. The user is asked to approve the change in Scolect.',
          group: McpGroups.apps,
          readOnly: false,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'type': {'type': 'string', 'enum': ['app', 'website']},
            'name': {'type': 'string', 'description': 'App name or domain.'},
          }, ['type', 'name']),
          handler: _hide,
        ),
        McpTool(
          name: 'add_category_rule',
          title: 'Add a category rule',
          description:
              'Add a rule that puts apps whose name or id contains some text into an existing category (for apps tracked from now on). Existing apps are not changed. The user is asked to approve the change in Scolect.',
          group: McpGroups.apps,
          readOnly: false,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'contains': {
              'type': 'string',
              'minLength': 2,
              'maxLength': 60,
              'description': 'Plain text to look for in the app name or id (not a pattern).',
            },
            'category': {'type': 'string', 'description': 'An existing category name.'},
          }, ['contains', 'category']),
          handler: _addRule,
        ),
        McpTool(
          name: 'control_focus',
          title: 'Control the focus timer',
          description:
              'Start, pause, resume or stop the focus (Pomodoro) timer, or jump to a short or long break. The user is asked to approve the change in Scolect.',
          group: McpGroups.focus,
          readOnly: false,
          timeout: _toolTimeout,
          inputSchema: _schema({
            'action': {
              'type': 'string',
              'enum': ['start', 'pause', 'resume', 'stop', 'short_break', 'long_break'],
            },
          }, ['action']),
          handler: _control,
        ),
        ...featureWrites.build(),
      ];

  // ── shared plumbing ─────────────────────────────────────────────────────

  /// Asks for approval (unless the tool is `on`), applies, and logs.
  Future<Json> commit({
    required String tool,
    required McpCaller caller,
    required McpChange change,
    required Future<bool> Function() apply,
    Json? undoSpec,
    Json Function()? undoSpecAfter,
    Json Function()? result,
  }) async {
    final summary = change.english;
    if (!_limiter.allow('${caller.id}|write')) {
      throw const McpToolException(
          'Too many changes in a short time. Wait a minute and try again.');
    }

    if (policy.toolState(tool, write: true) == 'ask') {
      bool ok;
      try {
        ok = await approvals.request(
          clientId: caller.id,
          clientName: caller.name,
          tool: tool,
          summary: summary,
          change: change,
        );
      } on StateError {
        throw const McpToolException(
            'Other changes are already waiting for the user. Try again shortly.');
      }
      if (!ok) {
        throw const McpToolException(
            'The user did not approve this change in Scolect. Nothing was changed.');
      }
    }

    // Policy may have changed while waiting for the user.
    if (!policy.enabled || !policy.allowWrites || policy.toolState(tool, write: true) == 'off') {
      throw const McpToolException('Changes are no longer allowed. Nothing was changed.');
    }

    final applied = await apply();
    if (!applied) {
      throw const McpToolException('Scolect could not apply the change.');
    }
    final spec = undoSpecAfter?.call() ?? undoSpec;
    changes.add(McpChangeEntry(
      time: DateTime.now(),
      clientName: caller.name,
      tool: tool,
      summary: summary,
      change: change,
      undo: spec == null ? null : undoFrom(spec),
      undoSpec: spec,
    ));
    return {'applied': true, 'summary': summary, ...?result?.call()};
  }

  String target(McpDataReader r, String query, {required bool site}) {
    final keys = r.matchKeys(query, site: site);
    if (keys.isEmpty) {
      throw McpToolException(
          'No ${site ? 'website' : 'app'} matches "${sanitizeUntrustedText(query, maxLength: 60)}". Use get_top_${site ? 'websites' : 'apps'} to see names.');
    }
    if (keys.length > 1) {
      throw McpToolException(
          'Several match: ${keys.take(8).map(r.nameForKey).join('; ')}. Repeat the call with the exact name.');
    }
    return keys.first;
  }

  static int _minutes(Json args) {
    final v = args['minutes'];
    if (v is! num || !v.isFinite || v != v.toInt()) {
      throw const McpToolException('"minutes" must be a whole number.');
    }
    final m = v.toInt();
    if (m < 0 || m > 1440) {
      throw const McpToolException('"minutes" must be between 0 and 1440.');
    }
    return m;
  }

  static int _asMinutes(Duration d) => (d.inSeconds / 60).round();

  /// Rebuilds the "undo" for a stored change. Each one first checks that the
  /// value is still what the assistant set, so it never overwrites a newer
  /// choice by the user.
  Future<void> Function()? undoFrom(Map<String, dynamic> spec) {
    final k = spec['k'];
    if (k is String && k.startsWith('f_')) return featureWrites.undoFrom(spec);
    switch (k) {
      case 'limit':
        final key = spec['key'], site = spec['site'] == true;
        final before = spec['before'], after = spec['after'];
        if (key is! String || before is! int || after is! int) return null;
        return () async {
          final m = reader.source.metadata(rawKey(key, site));
          final now = (m?.limitStatus ?? false) ? m!.dailyLimit : Duration.zero;
          if (now.inSeconds != after) throw const McpUndoRefused('stale_limit');
          await actions.setLimit(key, Duration(seconds: before));
        };
      case 'overall':
        final bl = spec['beforeLimit'], after = spec['after'];
        if (bl is! int || after is! int) return null;
        final be = spec['beforeEnabled'] == true;
        return () async {
          final now = actions.overallEnabled ? actions.overallLimit : Duration.zero;
          if (now.inSeconds != after) throw const McpUndoRefused('stale_limit');
          actions.setOverallLimit(Duration(seconds: bl), be);
        };
      case 'category':
        final key = spec['key'], site = spec['site'] == true;
        final old = spec['old'], neu = spec['new'];
        if (key is! String || old is! String || neu is! String) return null;
        final oldProductive = spec['oldProductive'] == true;
        return () async {
          final now = reader.source.metadata(rawKey(key, site))?.category;
          if (now != neu) throw const McpUndoRefused('stale_category');
          await actions.setCategory(key, old, oldProductive);
        };
      case 'hide':
        final key = spec['key'], site = spec['site'] == true;
        if (key is! String) return null;
        return () async {
          // Hidden items are not found by name, so check the stored record.
          final m = reader.source.metadata(rawKey(key, site));
          if (m == null || m.isVisible) throw const McpUndoRefused('stale_visibility');
          await actions.setHidden(key, false);
        };
      case 'rule':
        final id = spec['id'];
        if (id is! String) return null;
        return () async {
          final now = actions.categoryRules;
          if (!now.any((r) => r.id == id)) throw const McpUndoRefused('rule_gone');
          actions.saveCategoryRules([for (final r in now) if (r.id != id) r]);
        };
    }
    return null;
  }

  static String _fmt(Duration d) =>
      d == Duration.zero ? 'no limit' : McpTools.formatSeconds(d.inSeconds);

  // ── tools ───────────────────────────────────────────────────────────────

  Future<Json> _setLimit(Json args, McpCaller caller, String tool,
      {required bool site}) async {
    final query = args[site ? 'domain' : 'app'];
    if (query is! String || query.trim().isEmpty) {
      throw McpToolException('"${site ? 'domain' : 'app'}" is required.');
    }
    final minutes = _minutes(args);
    final key = target(reader, query, site: site);
    final meta = reader.source.metadata(rawKey(key, site));
    final before = (meta?.limitStatus ?? false) ? meta!.dailyLimit : Duration.zero;
    final after = Duration(minutes: minutes);
    final name = reader.nameForKey(key);

    if (before == after) {
      return {'applied': false, 'note': 'Already set to ${_fmt(after)}; nothing changed.'};
    }
    return commit(
      tool: tool,
      caller: caller,
      change: McpChange('limit_set', {
        'name': name,
        'limit': _asMinutes(after),
        'previous': _asMinutes(before),
      }, 'Set the daily limit for "$name" to ${_fmt(after)} (now: ${_fmt(before)})'),
      apply: () => actions.setLimit(key, after),
      undoSpec: {
        'k': 'limit',
        'key': key,
        'site': site,
        'before': before.inSeconds,
        'after': after.inSeconds,
      },
      result: () => {'target': name, 'limitMinutes': minutes},
    );
  }

  /// The metadata of a site may sit under a per-browser key; any stored key
  /// for the domain carries the same limit.
  String rawKey(String key, bool site) {
    if (!site) return key;
    for (final k in reader.source.allKeys) {
      if (McpDataReader.isSiteKey(k) && 'web:${McpDataReader.domainOf(k)}' == key) {
        return k;
      }
    }
    return key;
  }

  Future<Json> _setOverall(Json args, McpCaller caller) async {
    final minutes = _minutes(args);
    final beforeLimit = actions.overallLimit;
    final beforeEnabled = actions.overallEnabled;
    final after = Duration(minutes: minutes);
    final beforeShown = beforeEnabled ? beforeLimit : Duration.zero;
    if (beforeShown == after) {
      return {'applied': false, 'note': 'Already set to ${_fmt(after)}; nothing changed.'};
    }
    return commit(
      tool: 'set_overall_limit',
      caller: caller,
      change: McpChange('overall_set', {
        'limit': _asMinutes(after),
        'previous': _asMinutes(beforeShown),
      }, 'Set the overall daily limit to ${_fmt(after)} (now: ${_fmt(beforeShown)})'),
      apply: () async {
        actions.setOverallLimit(after, minutes > 0);
        return true;
      },
      undoSpec: {
        'k': 'overall',
        'beforeLimit': beforeLimit.inSeconds,
        'beforeEnabled': beforeEnabled,
        'after': after.inSeconds,
      },
      result: () => {'limitMinutes': minutes},
    );
  }

  Future<Json> _setCategory(Json args, McpCaller caller) async {
    final type = args['type'];
    final name = args['name'];
    final category = args['category'];
    if (type != 'app' && type != 'website') {
      throw const McpToolException('"type" must be "app" or "website".');
    }
    if (name is! String || name.trim().isEmpty || category is! String || category.trim().isEmpty) {
      throw const McpToolException('"name" and "category" are required.');
    }
    final site = type == 'website';
    if (site ? !policy.scopeWebsites : !policy.scopeApps) {
      throw McpToolException(
          'The user has not allowed access to ${site ? 'websites' : 'apps'}.');
    }

    final newCategory = knownCategory(category);

    final key = target(reader, name, site: site);
    final meta = reader.source.metadata(rawKey(key, site));
    final oldCategory = (meta?.category ?? 'Uncategorized');
    final oldProductive = meta?.isProductive ?? false;
    final newProductive = CategoryCatalog.isProductive(newCategory);
    if (oldCategory == newCategory) {
      return {'applied': false, 'note': 'Already in "$newCategory"; nothing changed.'};
    }
    final shown = reader.nameForKey(key);
    return commit(
      tool: 'set_category',
      caller: caller,
      change: McpChange('category_set', {
        'name': shown,
        'from': sanitizeUntrustedText(oldCategory, maxLength: 40),
        'to': newCategory,
      }, 'Move "$shown" from "${sanitizeUntrustedText(oldCategory, maxLength: 40)}" to "$newCategory"'),
      apply: () => actions.setCategory(key, newCategory, newProductive),
      undoSpec: {
        'k': 'category',
        'key': key,
        'site': site,
        'old': oldCategory,
        'oldProductive': oldProductive,
        'new': newCategory,
      },
      result: () => {'target': shown, 'category': newCategory},
    );
  }

  Future<Json> _hide(Json args, McpCaller caller) async {
    final type = args['type'];
    final name = args['name'];
    if (type != 'app' && type != 'website') {
      throw const McpToolException('"type" must be "app" or "website".');
    }
    if (name is! String || name.trim().isEmpty) {
      throw const McpToolException('"name" is required.');
    }
    final site = type == 'website';
    if (site ? !policy.scopeWebsites : !policy.scopeApps) {
      throw McpToolException(
          'The user has not allowed access to ${site ? 'websites' : 'apps'}.');
    }
    final key = target(reader, name, site: site);
    final shown = reader.nameForKey(key);
    return commit(
      tool: 'hide_item',
      caller: caller,
      change: McpChange('hide', {'name': shown}, 'Hide "$shown" from your lists'),
      apply: () => actions.setHidden(key, true),
      undoSpec: {'k': 'hide', 'key': key, 'site': site},
      result: () => {'target': shown},
    );
  }

  static const int _maxRules = 100;

  Future<Json> _addRule(Json args, McpCaller caller) async {
    final raw = args['contains'];
    final cat = args['category'];
    if (raw is! String || cat is! String) {
      throw const McpToolException('"contains" and "category" are required.');
    }
    final text = sanitizeUntrustedText(raw, maxLength: 60);
    if (text.length < 2) {
      throw const McpToolException('"contains" must be at least 2 characters.');
    }
    final newCategory = knownCategory(cat);
    // Plain text only: the pattern is escaped so an assistant can never submit
    // a regular expression (no catastrophic backtracking, no surprises).
    final pattern = RegExp.escape(text);
    final rules = actions.categoryRules;
    if (rules.any((r) => r.pattern == pattern && r.category == newCategory)) {
      return {'applied': false, 'note': 'That rule already exists; nothing changed.'};
    }
    if (rules.length >= _maxRules) {
      throw const McpToolException(
          'There are too many category rules already. Ask the user to remove some.');
    }
    final id = newMcpId();
    return commit(
      tool: 'add_category_rule',
      caller: caller,
      change: McpChange('rule_add', {'text': text, 'category': newCategory},
          'Add a rule: apps containing "$text" go to "$newCategory"'),
      apply: () async {
        // Re-read: the list may have changed while the user was deciding.
        actions.saveCategoryRules([
          ...actions.categoryRules,
          CategoryRule(id: id, pattern: pattern, category: newCategory),
        ]);
        return true;
      },
      undoSpec: {'k': 'rule', 'id': id},
      result: () => {'contains': text, 'category': newCategory},
    );
  }

  /// [concealed] lets a call name a category the user made private or hidden;
  /// everything else treats those as if they did not exist.
  String knownCategory(String category, {bool concealed = false}) {
    if (!concealed) {
      Iterable<String> concealedNames;
      try {
        concealedNames = features.categoryVisibility.keys.map((k) => k.toLowerCase());
      } catch (_) {
        concealedNames = const []; // settings not ready: nothing is concealed yet
      }
      if (concealedNames.contains(category.trim().toLowerCase())) {
        throw const McpToolException(
            'That category does not exist. Use list_categories to see the available ones.');
      }
    }
    final known = <String>{
      for (final c in CategoryCatalog.categories) c.name,
      ...reader.source.customCategories,
    };
    final wanted = known.where((c) => c.toLowerCase() == category.trim().toLowerCase());
    if (wanted.isEmpty) {
      throw const McpToolException(
          'That category does not exist. Use list_categories to see the available ones.');
    }
    return wanted.first;
  }

  Future<Json> _control(Json args, McpCaller caller) async {
    final action = args['action'];
    if (action is! String ||
        !['start', 'pause', 'resume', 'stop', 'short_break', 'long_break'].contains(action)) {
      throw const McpToolException(
          '"action" must be start, pause, resume, stop, short_break or long_break.');
    }
    final now = actions.focus;

    // No-ops are reported without asking the user.
    if (action == 'start' && !now.idle) {
      return {'applied': false, 'note': 'A focus session is already in progress.', 'phase': now.phase};
    }
    if (action == 'pause' && (now.idle || !now.running)) {
      return {'applied': false, 'note': 'Nothing is running to pause.', 'phase': now.phase};
    }
    if (action == 'resume' && (now.idle || now.running)) {
      return {'applied': false, 'note': 'There is no paused session to resume.', 'phase': now.phase};
    }
    if (action == 'stop' && now.idle) {
      return {'applied': false, 'note': 'No focus session is active.', 'phase': now.phase};
    }

    final summary = switch (action) {
      'short_break' => 'Start a short break',
      'long_break' => 'Start a long break',
      'start' => 'Start a focus session',
      'pause' => 'Pause the focus timer',
      'resume' => 'Resume the focus timer',
      _ => 'Stop the focus session (progress will be reset)',
    };
    return commit(
      tool: 'control_focus',
      caller: caller,
      change: McpChange('focus_$action', const {}, summary),
      apply: () async {
        switch (action) {
          case 'start':
            actions.focusStart();
          case 'pause':
            actions.focusPause();
          case 'resume':
            actions.focusResume();
          case 'short_break':
            actions.focusBreak(long: false);
          case 'long_break':
            actions.focusBreak(long: true);
          default:
            actions.focusStop();
        }
        return true;
      },
      result: () => {'phase': actions.focus.phase},
    );
  }
}
