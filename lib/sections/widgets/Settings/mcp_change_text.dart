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
    case 'cat_limit_set':
      return l10n.mcpChangeCatLimit(s('category'), minutes('limit'), minutes('previous'));
    case 'cat_limit_set_soft':
      return l10n.mcpChangeCatLimitSoft(s('category'), minutes('limit'), minutes('previous'));
    case 'cat_limit_delete':
      return l10n.mcpChangeCatLimitDelete(s('category'));
    case 'cat_limit_exclude':
      return l10n.mcpChangeCatLimitExclude(s('name'), s('category'));
    case 'cat_limit_include':
      return l10n.mcpChangeCatLimitInclude(s('name'), s('category'));
    case 'manual_add':
      return l10n.mcpChangeManualAdd(minutes('minutes'), s('label'));
    case 'manual_delete':
      return l10n.mcpChangeManualDelete(s('label'));
    case 'stopwatch_start':
      return l10n.mcpChangeStopwatchStart(s('label'));
    case 'stopwatch_stop':
      return l10n.mcpChangeStopwatchStop(s('label'));
    case 'tray_settings':
      return l10n.mcpChangeTraySettings(s('details'));
    case 'focus_settings':
      return l10n.mcpChangeFocusSettings(s('details'));
    case 'alert_settings':
      return l10n.mcpChangeAlertSettings(s('details'));
    case 'notification_types':
      return l10n.mcpChangeNotificationTypes(s('details'));
    case 'digest_set':
      return l10n.mcpChangeDigestSet('${s('hour').padLeft(2, '0')}:00');
    case 'digest_off':
      return l10n.mcpChangeDigestOff;
    case 'idle_set':
      return l10n.mcpChangeIdle(l10n.timeFormatSeconds(c.params['seconds'] is int ? c.params['seconds'] as int : 0));
    case 'blocking_soft':
      return l10n.mcpChangeBlockingSoft;
    case 'blocking_none':
      return l10n.mcpChangeBlockingNone;
    case 'rule_update':
      return l10n.mcpChangeRuleUpdate(s('text'), s('category'));
    case 'rule_enable':
      return l10n.mcpChangeRuleEnable(s('text'));
    case 'rule_disable':
      return l10n.mcpChangeRuleDisable(s('text'));
    case 'rule_delete':
      return l10n.mcpChangeRuleDelete(s('text'));
    case 'rule_move':
      return l10n.mcpChangeRuleMove(s('text'), s('position'));
    case 'category_create':
      return l10n.mcpChangeCategoryCreate(s('name'));
    case 'item_rename':
      return l10n.mcpChangeItemRename(s('name'), s('newName'));
    case 'visibility_private':
      return l10n.mcpChangeVisibilityPrivate(s('category'));
    case 'visibility_hidden':
      return l10n.mcpChangeVisibilityHidden(s('category'));
    case 'mark_private':
      return l10n.mcpChangeMarkPrivate(s('name'));
    case 'browser_rename':
      return l10n.mcpChangeBrowserRename(s('from'), s('to'));
    case 'insight_dismiss':
      return l10n.mcpChangeInsightDismiss(s('title'));
    case 'focus_short_break':
      return l10n.mcpChangeFocusShortBreak;
    case 'focus_long_break':
      return l10n.mcpChangeFocusLongBreak;
  }
  return fallback;
}

String mcpUndoNoteText(AppLocalizations l10n, String code) => switch (code) {
      'stale_limit' => l10n.mcpUndoStaleLimit,
      'stale_category' => l10n.mcpUndoStaleCategory,
      'rule_gone' => l10n.mcpUndoRuleGone,
      'stale_visibility' => l10n.mcpUndoStaleVisibility,
      'stale_value' => l10n.mcpUndoStaleValue,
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
      'search_items' => l10n.mcpToolSearchItems,
      'get_alert_settings' => l10n.mcpToolGetAlertSettings,
      'export_usage_csv' => l10n.mcpToolExportUsageCsv,
      'list_category_limits' => l10n.mcpToolListCategoryLimits,
      'get_category_visibility' => l10n.mcpToolGetCategoryVisibility,
      'list_privacy_filters' => l10n.mcpToolListPrivacyFilters,
      'get_tracking_settings' => l10n.mcpToolGetTrackingSettings,
      'get_focus_settings' => l10n.mcpToolGetFocusSettings,
      'get_tray_settings' => l10n.mcpToolGetTraySettings,
      'get_daily_digest' => l10n.mcpToolGetDailyDigest,
      'get_insights' => l10n.mcpToolGetInsights,
      'get_habit_profile' => l10n.mcpToolGetHabitProfile,
      'get_weekly_story' => l10n.mcpToolGetWeeklyStory,
      'get_manual_log' => l10n.mcpToolGetManualLog,
      'list_devices' => l10n.mcpToolListDevices,
      'get_device_usage' => l10n.mcpToolGetDeviceUsage,
      'get_extension_status' => l10n.mcpToolGetExtensionStatus,
      'list_blocked_sites' => l10n.mcpToolListBlockedSites,
      'set_category_limit' => l10n.mcpToolSetCategoryLimit,
      'delete_category_limit' => l10n.mcpToolDeleteCategoryLimit,
      'exclude_from_category_limit' => l10n.mcpToolExcludeFromCategoryLimit,
      'add_manual_entry' => l10n.mcpToolAddManualEntry,
      'delete_manual_entry' => l10n.mcpToolDeleteManualEntry,
      'start_stopwatch' => l10n.mcpToolStartStopwatch,
      'stop_stopwatch' => l10n.mcpToolStopStopwatch,
      'set_focus_settings' => l10n.mcpToolSetFocusSettings,
      'set_tray_settings' => l10n.mcpToolSetTraySettings,
      'set_alert_settings' => l10n.mcpToolSetAlertSettings,
      'set_notification_types' => l10n.mcpToolSetNotificationTypes,
      'set_daily_digest' => l10n.mcpToolSetDailyDigest,
      'update_category_rule' => l10n.mcpToolUpdateCategoryRule,
      'delete_category_rule' => l10n.mcpToolDeleteCategoryRule,
      'move_category_rule' => l10n.mcpToolMoveCategoryRule,
      'create_category' => l10n.mcpToolCreateCategory,
      'rename_item' => l10n.mcpToolRenameItem,
      'set_category_visibility' => l10n.mcpToolSetCategoryVisibility,
      'mark_private' => l10n.mcpToolMarkPrivate,
      'rename_browser' => l10n.mcpToolRenameBrowser,
      'dismiss_insight' => l10n.mcpToolDismissInsight,
      'set_blocking_behavior' => l10n.mcpToolSetBlockingBehavior,
      'set_idle_timeout' => l10n.mcpToolSetIdleTimeout,
      _ => null,
    };
