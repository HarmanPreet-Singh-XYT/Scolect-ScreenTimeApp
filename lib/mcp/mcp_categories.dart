/// Groups of tools, so an assistant can look at the few it needs instead of
/// loading all of them into its context. Every tool belongs to exactly one
/// category (a test enforces it), and the compact tool list is built from this.
class McpToolCategory {
  const McpToolCategory(this.id, this.title, this.description);
  final String id;
  final String title;
  final String description;
}

const List<McpToolCategory> kToolCategories = [
  McpToolCategory('overview', 'Overview and reports',
      'Totals, daily series, categories, comparisons, patterns, streaks and CSV export.'),
  McpToolCategory('apps', 'Apps', 'Desktop apps: rankings, details, search and window titles.'),
  McpToolCategory('websites', 'Websites and browsers',
      'Websites from the browser extension, browsers, extension status and blocked sites.'),
  McpToolCategory('limits', 'Limits and alerts',
      'Daily limits for apps, sites, categories and overall; alerts, notifications, digest and what happens at a limit.'),
  McpToolCategory('focus', 'Focus timer', 'Focus (Pomodoro) status, history, settings and control.'),
  McpToolCategory('organize', 'Categories and names',
      'Categories, category rules, renaming apps, sites and browsers.'),
  McpToolCategory('privacy', 'Privacy', 'What is private, hidden or filtered; making things more private.'),
  McpToolCategory('insights', 'Insights', 'Patterns, habit profile and the weekly story.'),
  McpToolCategory('time_log', 'Manual time log', 'Time logged by hand and the stopwatch.'),
  McpToolCategory('devices', 'Other devices', 'Usage from the user\'s other devices.'),
  McpToolCategory('tracking', 'Tracking and tray icon',
      'How time is tracked (idle detection and modes) and what the tray icon does.'),
];

const Map<String, String> kToolCategoryOf = {
  // overview
  'get_server_info': 'overview',
  'get_screen_time_summary': 'overview',
  'get_daily_totals': 'overview',
  'get_category_breakdown': 'overview',
  'compare_periods': 'overview',
  'get_usage_patterns': 'overview',
  'get_streaks': 'overview',
  'export_usage_csv': 'overview',
  // apps
  'get_top_apps': 'apps',
  'get_app_details': 'apps',
  'search_items': 'apps',
  'get_window_titles': 'apps',
  // websites
  'get_top_websites': 'websites',
  'get_website_details': 'websites',
  'list_browsers': 'websites',
  'get_extension_status': 'websites',
  'list_blocked_sites': 'websites',
  'get_tray_settings': 'tracking',
  'set_tray_settings': 'tracking',
  // limits and alerts
  'get_limits_status': 'limits',
  'list_category_limits': 'limits',
  'get_alert_settings': 'limits',
  'get_daily_digest': 'limits',
  'set_app_limit': 'limits',
  'set_site_limit': 'limits',
  'set_overall_limit': 'limits',
  'set_category_limit': 'limits',
  'delete_category_limit': 'limits',
  'exclude_from_category_limit': 'limits',
  'set_alert_settings': 'limits',
  'set_notification_types': 'limits',
  'set_daily_digest': 'limits',
  'set_blocking_behavior': 'limits',
  // focus
  'get_focus_stats': 'focus',
  'get_focus_status': 'focus',
  'get_focus_settings': 'focus',
  'control_focus': 'focus',
  'set_focus_settings': 'focus',
  // organize
  'list_categories': 'organize',
  'list_category_rules': 'organize',
  'set_category': 'organize',
  'add_category_rule': 'organize',
  'update_category_rule': 'organize',
  'delete_category_rule': 'organize',
  'move_category_rule': 'organize',
  'create_category': 'organize',
  'rename_item': 'organize',
  'rename_browser': 'organize',
  // privacy
  'get_category_visibility': 'privacy',
  'list_privacy_filters': 'privacy',
  'hide_item': 'privacy',
  'mark_private': 'privacy',
  'set_category_visibility': 'privacy',
  // insights
  'get_insights': 'insights',
  'get_habit_profile': 'insights',
  'get_weekly_story': 'insights',
  'dismiss_insight': 'insights',
  // time log
  'get_manual_log': 'time_log',
  'add_manual_entry': 'time_log',
  'delete_manual_entry': 'time_log',
  'start_stopwatch': 'time_log',
  'stop_stopwatch': 'time_log',
  // devices
  'list_devices': 'devices',
  'get_device_usage': 'devices',
  // tracking
  'get_tracking_settings': 'tracking',
  'set_idle_timeout': 'tracking',
};

/// Tools listed directly even in the compact list: the ones most questions
/// start with.
const Set<String> kDirectTools = {
  'get_server_info',
  'get_screen_time_summary',
  'get_top_apps',
  'get_top_websites',
};

String toolCategoryOf(String tool) => kToolCategoryOf[tool] ?? 'other';

/// First sentence of a description, bounded, for compact listings.
String toolSummary(String description, {int max = 110}) {
  final first = description.split(RegExp(r'(?<=[.!?])\s')).first.trim();
  return first.length <= max ? first : '${first.substring(0, max - 1)}…';
}
