import 'dart:convert';

import '../mcp/mcp_approvals.dart';
import '../mcp/mcp_guard.dart' show sanitizeUntrustedText;
import '../web/web_browser_data_provider.dart';
import 'ai_models.dart';
import 'tool_host_types.dart';

AiToolHost createToolHost() => WebToolHost();

/// Browser extension: read-only tools over the sites the extension tracked.
/// The desktop-only tools (apps, focus, limits, changes) do not exist here.
class WebToolHost implements AiToolHost {
  final WebBrowserDataProvider _data = WebBrowserDataProvider();

  static Json _schema(Json props, [List<String> required = const []]) => {
        'type': 'object',
        'properties': props,
        if (required.isNotEmpty) 'required': required,
        'additionalProperties': false,
      };

  static final Map<String, ({String title, String description, Json schema})> _defs = {
    'get_today_summary': (
      title: 'Today\'s browsing summary',
      description: 'Total time on websites today, how many sites and visits.',
      schema: _schema({}),
    ),
    'get_top_sites': (
      title: 'Top websites today',
      description:
          'Websites with the most time today, with category, visits and daily limit (seconds, 0 = none).',
      schema: _schema({
        'limit': {'type': 'integer', 'minimum': 1, 'maximum': 50, 'description': 'How many sites (default 10).'},
      }),
    ),
    'get_category_breakdown': (
      title: 'Time by category today',
      description: 'Today\'s website time grouped by category.',
      schema: _schema({}),
    ),
    'get_site_history': (
      title: 'History of one website',
      description: 'Time spent on one domain for each of the last days.',
      schema: _schema({
        'domain': {'type': 'string', 'description': 'Domain such as github.com.'},
        'days': {'type': 'integer', 'minimum': 1, 'maximum': 30, 'description': 'Days back (default 7).'},
      }, ['domain']),
    ),
    'get_history': (
      title: 'Daily browsing totals',
      description: 'Total website time and number of sites for each of the last days.',
      schema: _schema({
        'days': {'type': 'integer', 'minimum': 1, 'maximum': 30, 'description': 'Days back (default 7).'},
      }),
    ),
  };

  @override
  McpApprovals? get approvals => null;

  @override
  Future<void> init() async {}

  @override
  Future<List<AiToolSpec>> tools() async => [
        for (final e in _defs.entries)
          AiToolSpec(name: e.key, description: e.value.description, schema: e.value.schema),
      ];

  @override
  Future<List<AiToolInfo>> catalog() async => [
        for (final e in _defs.entries) AiToolInfo(e.key, e.value.title, false, 'websites'),
      ];

  @override
  bool isWrite(String name) => false;

  @override
  String title(String name) => _defs[name]?.title ?? name;

  static int _int(Object? v, int fallback, int min, int max) {
    final n = v is num && v.isFinite ? v.toInt() : fallback;
    return n < min ? min : (n > max ? max : n);
  }

  static String _name(String s) => sanitizeUntrustedText(s, maxLength: 80);

  @override
  Future<AiToolResult> call(String name, Json args) async {
    try {
      final Object result;
      switch (name) {
        case 'get_today_summary':
          final s = await _data.fetchTodaySummary();
          result = {'seconds': s.totalTime.inSeconds, 'sites': s.siteCount, 'visits': s.visitCount};
        case 'get_top_sites':
          final limit = _int(args['limit'], 10, 1, 50);
          final all = await _data.fetchAllWebsites();
          final sites = all.where((s) => !s.isPrivate && !s.isHidden && s.timeSpent.inSeconds > 0).toList()
            ..sort((a, b) => b.timeSpent.compareTo(a.timeSpent));
          result = {
            'sites': [
              for (final s in sites.take(limit))
                {
                  'name': _name(s.siteName.isNotEmpty ? s.siteName : s.domain),
                  'domain': _name(s.domain),
                  'category': _name(s.category),
                  'seconds': s.timeSpent.inSeconds,
                  'visits': s.visits,
                  'limitSeconds': s.dailyLimit.inSeconds,
                },
            ],
          };
        case 'get_category_breakdown':
          final cats = await _data.fetchCategoryBreakdown();
          result = {
            'categories': [
              for (final c in cats)
                {'category': _name(c.category), 'seconds': c.totalTime.inSeconds, 'sites': c.siteCount},
            ],
          };
        case 'get_site_history':
          final domain = args['domain'];
          if (domain is! String || domain.trim().isEmpty) {
            return const AiToolResult('"domain" is required.', isError: true);
          }
          final known = await _data.fetchAllWebsites(includeHistorical: true);
          final clean = domain.toLowerCase().replaceFirst(RegExp(r'^www\.'), '').trim();
          if (known.any((s) => s.domain == clean && (s.isPrivate || s.isHidden))) {
            return const AiToolResult('No website matches that domain.', isError: true);
          }
          final h = await _data.fetchSiteHistory(clean, days: _int(args['days'], 7, 1, 30));
          result = {
            'domain': _name(clean),
            'days': [
              for (final d in h) {'date': d.date, 'seconds': d.timeSpent.inSeconds, 'visits': d.visits},
            ],
          };
        case 'get_history':
          final h = await _data.fetchHistory(days: _int(args['days'], 7, 1, 30));
          result = {
            'days': [
              for (final d in h) {'date': d.date, 'seconds': d.totalTime.inSeconds, 'sites': d.siteCount},
            ],
          };
        default:
          return AiToolResult('Unknown tool: $name', isError: true);
      }
      return AiToolResult(jsonEncode(result));
    } catch (_) {
      return const AiToolResult('The tool failed unexpectedly.', isError: true);
    }
  }

  @override
  Future<String> context() async =>
      'This is the browser extension: you can read website time only (no desktop apps) and cannot change anything.';
}
