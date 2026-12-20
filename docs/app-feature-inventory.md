# Scolect feature inventory and MCP coverage

Built from a read of the code (settings defaults, `lib/utils`, controllers,
Settings widgets, extension server, `web/background.js`). Use it to decide
which tools to add next. Status: **Done** = an MCP tool exists, **Partial** =
some of it is exposed, **Gap** = nothing yet, **Never** = deliberately not
offered to assistants.

Tool risk: **R** read-only, **W** write (needs `allowWrites`, approval, undo),
**W!** write that is hard to undo or changes what is tracked, so it needs a
confirm-style approval and is off by default.

## Status (built)

All read tools, easy writes and careful writes from the plan below now exist
(`lib/mcp/mcp_feature_tools.dart`, `lib/mcp/mcp_feature_writes.dart`, seam in
`lib/mcp/mcp_features.dart`). Not built, with reasons:

- `set_tracking_paused`: the app has no pause-tracking feature (the old
  `applications.tracking` key is unrelated). Add the feature first.
- `set_reset_hour`: moves day boundaries and needs the tracker to re-anchor.
- `remove_browser`, `delete_category`: removing records that other data points at; left to the user.
- `get_trends`: `compare_periods` already reports which apps moved most; `get_daily_totals` now also names the busiest and lightest day.
- Per-app focus blocklist: the feature does not exist in the app.

Choices that differ from the first draft:

- Two new scope toggles, both off by default: **Manual time log** and **Other devices**.
- `list_privacy_filters` shows rule counts, targets and actions but never the patterns (a pattern can name the thing the user hides).
- `get_insights`, `get_habit_profile` and `get_weekly_story` need 60, 90 and 14 days of history access, and drop anything mentioning an item the connection cannot see.
- Switched off until the user enables them: `set_blocking_behavior`, `set_idle_timeout`, `set_category_limit`, `delete_category_limit`, `exclude_from_category_limit`, `set_category_visibility`, `mark_private`.
- No tool can create, weaken, exclude from or delete a `hard` limit, set hard blocking, unhide, make something public again, or unblock anything.

## 1. Tracking

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| App time per day, sessions, opens, hourly, window titles | `AppDataStore`, `application_controller` | Done | `get_top_apps`, `get_app_details`, `get_usage_patterns`, `get_window_titles` |
| Website time (extension), per browser | `web:` keys, `BrowserSource` | Done | `get_top_websites`, `get_website_details`, `list_browsers` |
| Browser sources: rename / remove a source | `renameBrowserSource`, `removeBrowserSource` | Gap | `rename_browser` (W), `remove_browser` (W!) |
| Tracking mode `polling` / `precise` | `tracking.mode` | Gap | `get_tracking_settings` (R) |
| Idle detection and timeout (10 s to 1 h, or never) | `tracking.idleDetection/idleTimeout` | Gap | `get_tracking_settings` (R), `set_idle_timeout` (W) |
| Pause when window loses focus | `tracking.pauseOnWindowBlur` | Gap | in `get_tracking_settings` (R) |
| Audio / keyboard activity counts as active | `tracking.monitorAudio/monitorKeyboard` (controllers and HID are disabled) | Gap | in `get_tracking_settings` (R) |
| Daily reset hour | `tracking.resetHour` | Partial (shown in `get_server_info`) | `set_reset_hour` (W!, shifts day boundaries) |
| Pause / resume tracking (`applications.tracking`) | settings | Gap | `set_tracking_paused` (W) |
| Manual time log and stopwatch (meetings, reading, offline work) | `lib/utils/manual_log.dart` | Gap | `get_manual_log` (R), `add_manual_entry` (W), `start_stopwatch` / `stop_stopwatch` (W), `delete_manual_entry` (W) |
| Window-title tracking switch | `trackWindowTitles` | Partial (title tool is gated by it) | `get_tracking_settings` (R); turning it on stays user-only |

## 2. Limits and blocking

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Per-app daily limit | `AppMetadata.dailyLimit` | Done | `set_app_limit` |
| Per-website daily limit | same, `web:` keys | Done | `set_site_limit` |
| Overall daily limit | `limitsAlerts.overallLimit` | Done | `set_overall_limit` |
| **Category limits**: minutes, enabled, action `alert` / `soft` / `hard`, excluded apps | `category_limits.dart`, `categoryLimits` setting | **Gap** (not in `get_limits_status`) | `list_category_limits` (R, with today's usage and state under / approaching / reached), `set_category_limit` (W), `delete_category_limit` (W), `exclude_app_from_category_limit` (W) |
| Global limit-reached behavior `none` / `soft` / `hard` | `limitsAlerts.blockingBehavior` | Partial (read in `get_limits_status`, `get_alert_settings`) | `set_blocking_behavior` (W!, `hard` hides windows; allow only `none`/`soft` over MCP, `hard` stays user-only) |
| "Unblock for today", grace and cooldown for a blocked app | `AppBlockingService` | Gap | Never. Letting an assistant bypass a block defeats the block. |
| Website blocking (blocked domains, unblocked today, `blocked.html`) | `web/background.js`, server `blockedDomains` | Gap | `list_blocked_sites` (R). Unblocking: Never. |
| Which limits are currently reached / blocked right now | `AppBlockingService`, `CategoryLimits.evaluate` | Partial | extend `get_limits_status` with category limits and `blockedNow` |

## 3. Alerts and notifications

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Limit popup, repeated reminders, sound, system notification | `limitsAlerts.*` | Done (read) | `get_alert_settings`; `set_alert_settings` (W) for popup / frequent / sound / system |
| Notification types (focus, screen time, per-app) and master switch | `notifications.*` | Done (read) | `set_notification_types` (W) |
| Reminder frequency (minutes) | `notificationController.reminderFrequency` | Done (read) | `set_alert_settings` (W) |
| Daily digest (hour, on/off) | `dailyDigest` | Gap | `get_daily_digest` (R), `set_daily_digest` (W) |
| Quick stats on the Alerts page | `alerts_limits_data_controller` | Partial | covered by `get_limits_status` |

## 4. Focus mode

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Pomodoro start, status, stats | `PomodoroTimerService` | Done | `control_focus`, `get_focus_status`, `get_focus_stats` |
| Control actions | `control_focus` supports start, pause, resume, stop; the timer also has short break, long break and restart | Partial | add `break` (short / long) and `skip` to `control_focus` (W) |
| Durations (work, short break, long break), auto start | `focusModeSettings.*` | Gap | `get_focus_settings` (R), `set_focus_settings` (W; bounded 1 to 240 min) |
| Block distractions during focus | `focusModeSettings.blockDistractions` | Partial (read) | `set_focus_settings` (W) |
| Focus mode (only `Custom` exists) | `FocusModeOptions` | n/a | nothing to expose yet |
| Sounds, voice gender | `enableSoundsNotifications`, `voiceGender` | Gap | UI preference, Never |
| Delete a past session | `deleteFocusSession` | Gap | Never (history rewrite) |
| Per-app focus blocklist | does not exist in the app | n/a | build it in the app first |

## 5. Categories and organisation

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Category of an app / site | metadata | Done | `set_category` |
| Category rules (pattern to category) | `category_rules.dart` | Done | `list_category_rules`, `add_category_rule` |
| Edit / delete / reorder / enable a rule | same | Gap | `update_category_rule`, `delete_category_rule`, `reorder_category_rules` (W) |
| Custom categories (create, delete) | `customCategories` | Partial (listed) | `create_category` (W), `delete_category` (W!, affects items) |
| **Category visibility** `normal` / `private` / `hidden` for a whole category | `category_visibility.dart` | **Gap** | `get_category_visibility` (R), `set_category_visibility` (W; `hidden` and `private` can be asked for, but making things *visible* again is user-only since it widens exposure) |
| Hide an item | metadata `isVisible` | Done | `hide_item` |
| Mark an item private | metadata `isPrivate` | Gap | `mark_private` (W; marking private only narrows exposure, un-marking is user-only) |
| Rename an app (display name) | `updateAppMetadata(displayName)` | Gap | `rename_item` (W) |
| Delete an app's data | `deleteAppMetadata`, `setAppUsage` | Gap | Never |
| Merge duplicate apps | `absorbLegacyEntryIfPresent`, maintenance | Gap | Never over MCP (maintenance job) |

## 6. Privacy

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Private mode (password, backup code, security question, timeout) | `private_mode_service`, `privacy.*` | Never | secrets and unlock stay in the app |
| Include private in totals | `privacy.includePrivateInTotals` | Never | MCP ignores it by design |
| **Privacy filters**: regex rules, target app / website / both, action exclude / redact | `privacy_filters.dart` | **Gap** | `list_privacy_filters` (R); creating or editing rules Never (a rule an assistant writes decides what is recorded) |
| Clear all data, clear web data, clear window titles | `clearAllData`, `clearWebData`, `clearWindowTitles` | Never | destructive |

## 7. Reports, insights, analytics

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Summary, daily totals, categories, compare | `reports_controller` | Done | `get_screen_time_summary`, `get_daily_totals`, `get_category_breakdown`, `compare_periods` |
| CSV export | `analytics_xlsx_exporter` | Done (CSV) | `export_usage_csv` |
| Busiest day, lightest day, busiest 7-day window, weekday and hour averages | `insights_data.dart` | Partial | extend `get_usage_patterns` with `busiestDay`, `lightestDay`, `busiestWeek` |
| Goal and streaks | `HistoryInsights` | Done | `get_streaks` |
| Productive vs other, late night, opens, app trends (up / down) | `HistoryInsights` | Partial | `get_trends` (R): per-app trend direction and the week-over-week pairs |
| **Personalised insights** (weekday pattern, app sequence, time-of-day focus, post-heavy usage, streak; severity positive / neutral / warning) | `personalization_engine` | **Gap** | `get_insights` (R) |
| **Habit profile** ("habit DNA") | `getHabitProfile` | **Gap** | `get_habit_profile` (R) |
| **Weekly story** and daily narrative | `buildWeeklyStory`, `DailyNarrative` | **Gap** | `get_weekly_story` (R) |
| Dismiss an insight | `dismissInsight` | Gap | `dismiss_insight` (W) |
| **Other devices** (device sync folder: apps per day from other machines) | `device_sync.dart`, `device_snapshot.dart` | **Gap** | `list_devices` (R), `get_device_usage` (R). Snapshots never contain private items. Add a scope toggle `scope.devices`, off by default, because it reveals other machines. |
| Import / export of all data (`.gz`) | `data_export_services` | Never | file picker, user action |

## 8. Browser extension

| Feature | Where | MCP | Proposed tool |
|---|---|---|---|
| Extension mode `standalone` / `trackerOnly` / `hybrid` | `extension_settings.dart` | Gap | `get_extension_status` (R): mode, connected browsers, last sync, approval needed |
| Pairing approval (`browserExtensionRequireApproval`) | `extension_auth.dart` | Never | security control, user only |
| Per-site category, limit, blocked state in the extension | metadata | Done via `set_site_limit` / `set_category` | |

## 9. App settings and system

| Feature | MCP |
|---|---|
| Theme, language, accent colours, custom themes, layout | Never (UI preference) |
| Launch at startup, start minimized, tray | Never (system integration) |
| Auto-update, changelog, crash reporting | Never |
| Onboarding | n/a |
| MCP's own settings | Never. An assistant must not widen its own access. |

## Proposed order

1. **Read-only first, high value** (low risk, fills real gaps): `list_category_limits` (plus category limits inside `get_limits_status`), `get_insights`, `get_habit_profile`, `get_weekly_story`, `get_manual_log`, `get_tracking_settings`, `get_focus_settings`, `get_daily_digest`, `get_category_visibility`, `list_privacy_filters`, `get_extension_status`, `list_blocked_sites`, `list_devices` and `get_device_usage` (behind a new scope toggle).
2. **Writes that are easy to undo**: `set_category_limit` / `delete_category_limit`, `add_manual_entry` / stopwatch, `set_focus_settings`, `set_alert_settings`, `set_daily_digest`, rule edit / delete, `create_category`, `rename_item`, `set_category_visibility` (to a more private state only), `mark_private`.
3. **Careful writes** (confirm-style approval, off by default): `set_blocking_behavior` (`none` / `soft` only), `set_idle_timeout`, `set_tracking_paused`, `remove_browser`, `delete_category`.
4. **Never**: private-mode secrets, unblocking, deleting history, privacy-filter authoring, the extension approval switch, anything that changes MCP's own access, and `hard` blocking set remotely.

Notes for building these:

- Every new tool needs a title key `mcpTool<Name>` in all 12 ARB files (the l10n test enforces it), a manifest entry, and a scope group (`limits`, `apps`, `focus`, `general`, or a new `devices` group).
- Writes follow the existing pattern in `mcp_write_tools.dart`: `_commit`, an `McpChange` code for localized text, and an `undoSpec`.
- Narrowing exposure (hide, mark private) can be offered to assistants; widening exposure (unhide, un-private, un-hide a category) stays with the user.
- An in-app assistant can reuse the same handlers; only the transport and the approval UI differ.
