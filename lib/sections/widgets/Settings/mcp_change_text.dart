import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/mcp/mcp_change.dart';

/// Describes an assistant's change in the user's language. Falls back to the
/// English sentence for a code this version doesn't know.
String mcpChangeText(AppLocalizations l10n, McpChange? c, String fallback) {
  if (c == null) return fallback;
  String s(String k) => '${c.params[k] ?? ''}';
  String minutes(String k) {
    final m = c.params[k];
    if (m is! int || m <= 0) return l10n.noLimit;
    return l10n.timeFormatMinutes(m);
  }

  switch (c.code) {
    case 'limit_set':
      return l10n.mcpChangeLimit(s('name'), minutes('limit'), minutes('previous'));
    case 'overall_set':
      return l10n.mcpChangeOverall(minutes('limit'), minutes('previous'));
    case 'category_set':
      return l10n.mcpChangeCategory(s('name'), s('from'), s('to'));
    case 'rule_add':
      return l10n.mcpChangeRule(s('text'), s('category'));
    case 'hide':
      return l10n.mcpChangeHide(s('name'));
    case 'focus_start':
      return l10n.mcpChangeFocusStart;
    case 'focus_pause':
      return l10n.mcpChangeFocusPause;
    case 'focus_resume':
      return l10n.mcpChangeFocusResume;
    case 'focus_stop':
      return l10n.mcpChangeFocusStop;
  }
  return fallback;
}

String mcpUndoNoteText(AppLocalizations l10n, String code) => switch (code) {
      'stale_limit' => l10n.mcpUndoStaleLimit,
      'stale_category' => l10n.mcpUndoStaleCategory,
      'rule_gone' => l10n.mcpUndoRuleGone,
      'stale_visibility' => l10n.mcpUndoStaleVisibility,
      _ => l10n.mcpUndoFailed,
    };

/// Localized title of an assistant tool, or null for an unknown one.
String? mcpToolTitle(AppLocalizations l10n, String name) => switch (name) {
      'get_server_info' => l10n.mcpToolGetServerInfo,
      'get_screen_time_summary' => l10n.mcpToolGetScreenTimeSummary,
      'get_daily_totals' => l10n.mcpToolGetDailyTotals,
      'get_top_apps' => l10n.mcpToolGetTopApps,
      'get_app_details' => l10n.mcpToolGetAppDetails,
      'get_top_websites' => l10n.mcpToolGetTopWebsites,
      'get_website_details' => l10n.mcpToolGetWebsiteDetails,
      'get_category_breakdown' => l10n.mcpToolGetCategoryBreakdown,
      'compare_periods' => l10n.mcpToolComparePeriods,
      'get_limits_status' => l10n.mcpToolGetLimitsStatus,
      'get_focus_stats' => l10n.mcpToolGetFocusStats,
      'list_categories' => l10n.mcpToolListCategories,
      'get_window_titles' => l10n.mcpToolGetWindowTitles,
      'set_app_limit' => l10n.mcpToolSetAppLimit,
      'set_site_limit' => l10n.mcpToolSetSiteLimit,
      'set_overall_limit' => l10n.mcpToolSetOverallLimit,
      'set_category' => l10n.mcpToolSetCategory,
      'add_category_rule' => l10n.mcpToolAddCategoryRule,
      'control_focus' => l10n.mcpToolControlFocus,
      'list_browsers' => l10n.mcpToolListBrowsers,
      'get_usage_patterns' => l10n.mcpToolGetUsagePatterns,
      'get_focus_status' => l10n.mcpToolGetFocusStatus,
      'list_category_rules' => l10n.mcpToolListCategoryRules,
      'get_streaks' => l10n.mcpToolGetStreaks,
      'hide_item' => l10n.mcpToolHideItem,
      _ => null,
    };
