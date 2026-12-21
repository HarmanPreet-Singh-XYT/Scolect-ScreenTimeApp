import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';

import 'mcp_protocol.dart';
import '../utils/app_profile.dart';

/// Scope groups a tool can belong to. `general` is always available while the
/// server is on; the rest follow the matching scope toggle.
class McpGroups {
  static const general = 'general';
  static const apps = 'apps';
  static const websites = 'websites';
  static const focus = 'focus';
  static const limits = 'limits';
  static const titles = 'titles';
  static const manual = 'manual';
  static const devices = 'devices';

  /// Write tools; also require `mcp.allowWrites`.
  static const control = 'control';
}

/// Reads the `mcp.*` settings and decides what a caller may see. The data
/// readers and tool listing both go through this, so the Settings page is the
/// single source of truth.
class McpPolicy implements McpToolGate {
  McpPolicy({Object? Function(String key)? read}) : _read = read ?? _fromSettings;

  static Object? _fromSettings(String key) {
    try {
      return SettingsManager().getSetting(key);
    } catch (_) {
      return null;
    }
  }

  final Object? Function(String key) _read;

  static const int defaultPort = kDevBuild ? 46110 : 46100;

  /// History caps offered in Settings. 0 means "all history".
  static const List<int> rangeChoices = [7, 30, 90, 365, 0];

  /// Treated as "all" when the cap is 0. Three years: enough for any real
  /// history, and it bounds how much one call scans on the UI thread.
  static const int allHistoryDays = 1095;

  bool _bool(String key, bool fallback) {
    final v = _read(key);
    return v is bool ? v : fallback;
  }

  int _int(String key, int fallback) {
    final v = _read(key);
    return v is num ? v.toInt() : fallback;
  }

  bool get enabled => _bool('mcp.enabled', false);
  int get port {
    final p = _int('mcp.port', defaultPort);
    return p >= 1024 && p <= 65535 ? p : defaultPort;
  }

  int get autoOffMinutes => _int('mcp.autoOffMinutes', 0);

  bool get scopeApps => _bool('mcp.scope.apps', true);
  bool get scopeWebsites => _bool('mcp.scope.websites', true);
  bool get scopeFocus => _bool('mcp.scope.focus', true);
  bool get scopeLimits => _bool('mcp.scope.limits', true);

  /// Window titles need both this toggle and the app's own title tracking.
  bool get scopeWindowTitles =>
      _bool('mcp.scope.windowTitles', false) && _bool('trackWindowTitles', false);

  /// Include apps/sites the user hid from the app's lists.
  /// Time the user logged by hand: free text they typed (meetings, reading),
  /// so it is off until they allow it, like window titles.
  bool get scopeManualLog => _bool('mcp.scope.manualLog', false);

  /// Usage reported by the user's other devices through device sync.
  bool get scopeDevices => _bool('mcp.scope.devices', false);

  bool get includeHidden => _bool('mcp.scope.hiddenCategories', false);

  /// Tool list shown as groups the assistant looks inside (saves its context).
  bool get compactTools => _bool('mcp.compactTools', true);

  bool get auditLogEnabled => _bool('mcp.auditLog', true);

  List<String> get allowedOrigins {
    final v = _read('mcp.allowedOrigins');
    if (v is! List) return const [];
    return v.whereType<String>().toList();
  }

  /// Days of history the global setting allows (0 in settings = everything).
  int get globalRangeDays {
    final v = _int('mcp.scope.rangeDays', 30);
    return v <= 0 ? allHistoryDays : v;
  }

  /// History reachable by [caller]: the tighter of the global and per-client
  /// caps. A client can only narrow what the global setting allows.
  int rangeDaysFor(McpCaller caller) {
    final own = caller.rangeDays;
    if (own == null) return globalRangeDays;
    final ownDays = own <= 0 ? allHistoryDays : own;
    return ownDays < globalRangeDays ? ownDays : globalRangeDays;
  }

  /// Second master switch: write tools are neither listed nor callable
  /// unless this is on.
  bool get allowWrites => !_managed && _bool('mcp.allowWrites', false);

  /// On a device with a guardian, no assistant (the in-app one or an outside
  /// MCP client) may change anything: approval would be given by whoever is
  /// at the keyboard, which is the person the limits are for. Reads are
  /// unaffected.
  bool get _managed {
    try {
      return GuardianService.instance.isManaged;
    } catch (_) {
      return false;
    }
  }

  /// Per-tool state: `off`, `ask` (needs in-app approval) or `on`. Read tools
  /// default to `on`; write tools default to `ask` and never to `on` unless
  /// the user chose it.
  String toolState(String name, {bool write = false}) {
    final v = _read('mcp.tools');
    final raw = v is Map ? v[name] : null;
    if (raw == 'off') return 'off';
    // Tools that change what is tracked or how limits bite stay off until the
    // user switches them on.
    if (write && raw == null && carefulTools.contains(name)) return 'off';
    if (write) return raw == 'on' ? 'on' : 'ask';
    return 'on';
  }

  /// Write tools that start switched off.
  static const Set<String> carefulTools = {
    'set_blocking_behavior',
    'set_idle_timeout',
    'set_category_limit',
    'delete_category_limit',
    'exclude_from_category_limit',
    'set_category_visibility',
    'mark_private',
  };

  bool toolSwitchedOn(String name) => toolState(name) != 'off';

  bool groupAllowed(String group) => switch (group) {
        McpGroups.general => true,
        McpGroups.apps => scopeApps,
        McpGroups.websites => scopeWebsites,
        McpGroups.focus => scopeFocus,
        McpGroups.limits => scopeLimits,
        McpGroups.titles => scopeWindowTitles,
        McpGroups.manual => scopeManualLog,
        McpGroups.devices => scopeDevices,
        McpGroups.control => true,
        _ => false,
      };

  @override
  bool isToolEnabled(McpTool tool, McpCaller caller) {
    if (!enabled) return false;
    if (!groupAllowed(tool.group)) return false;
    if (tool.readOnly) return toolState(tool.name) != 'off';
    return allowWrites && toolState(tool.name, write: true) != 'off';
  }
}
