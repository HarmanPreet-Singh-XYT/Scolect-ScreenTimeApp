# Scolect MCP Server — Design

Status: draft for review. Nothing here is implemented.
Scope: lets AI assistants (Claude, Codex, Cursor, …) read Scolect's screen-time data and, if the user allows, change a small set of settings.

## 1. Goals and non-goals

**Goals**
- A separate, opt-in MCP server inside the desktop app. It shares no port, auth, or code path with the browser-extension server (`browser_extension_server.dart`, port 46000).
- Off by default. When off it costs nothing at startup: no listener, no catalog or cache work.
- Fine-grained user control: per-client tokens, per-tool Off / Ask / On, data-scope limits, audit log, kill switch.
- Read-only first. Writes are a second, separately enabled tier and ask for approval in the app by default.

**Non-goals (v1)**
- Web / browser-extension build (see §3).
- Remote access, OAuth, tunnels. Loopback only.
- Anything that deletes data, exports raw data, or touches security settings (see §7.4).

## 2. What other apps do (research summary)

| App | Pattern | What we take from it |
|---|---|---|
| Figma Dev Mode | Local server on `127.0.0.1:3845/mcp`, enabled by a toggle in the app. Forum threads show recurring pain: port conflicts, "shows connected but not working", toggle hard to find. | Show clear status, the bound port, the last bind error, and a Test button. Offer a fallback port. |
| Obsidian Local REST API (MCP endpoint) | `127.0.0.1:27124/mcp/` (HTTPS, self-signed) or `:27123` (HTTP, optional). Bearer token from settings. Config directory blocked unless advanced setting is on. | Bearer token on every request. Sensitive areas are blocked by default, with a deliberate opt-in. |
| Home Assistant MCP Server | Exposure-based allowlist: only entities the user exposed are visible. Admin-only. | Allowlist model for data scope (categories / sections), not blocklist. |
| Claude Desktop managed servers | Per-tool policy: `allow`, `ask`, `blocked`. | Same three states per tool. |
| Codex `config.toml` | `url`, `bearer_token_env_var`, `enabled_tools`, `disabled_tools`, per-tool approval mode. | Document env-var token usage. Per-tool enable lists are normal. |
| RescueTime (official) | Remote MCP, OAuth or API key. Reads activity, manages focus sessions. | Closest comparable: reads plus focus-session control. |
| Toggl (official) | Read and update entries, assistant acts only when asked. | Writes are user-initiated, not autonomous. |

The MCP spec and security guidance say:
- Servers must validate `Origin` on Streamable HTTP and answer 403 for a present-but-invalid one. Do not reject requests with no `Origin` (non-browser clients omit it).
- Binding to loopback does not stop DNS rebinding from a web page in the user's own browser. Add `Origin` + `Host` checks and a token.
- Authorization is optional for local servers, but the spec recommends a token (or stdio / restricted IPC) so other local processes cannot use the server.
- Tokens must not go in query strings. 401 for missing/invalid token.
- Tool annotations (`readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`) are hints only. Clients must not trust them for security. We must enforce policy server-side.
- Several MCP SDKs shipped without rebinding protection on by default. Do not assume a library protects us.

**Client reach (important):**
- Claude Desktop custom connectors by URL are called from Anthropic's cloud, so they cannot reach `127.0.0.1`. Local servers there are stdio, packaged as `.mcpb` bundles. So Claude Desktop needs a small stdio→HTTP bridge.
- Codex connects from the local machine and supports a plain `http://127.0.0.1:PORT/mcp` URL plus a bearer token env var.
- Claude Code supports HTTP servers with headers (exact CLI flags not verified in this research).

## 3. Platform scope

| Platform | v1 | Why |
|---|---|---|
| macOS / Windows desktop | Yes | The app is a long-running local process with the data. `com.apple.security.network.server` is already in both macOS entitlement files. Loopback binds do not trigger the Windows firewall prompt. |
| Browser extension (web build) | **No** | An MV3 service worker cannot listen on a port. The only route is Chrome Native Messaging, which needs the `nativeMessaging` permission (more store scrutiny) plus a native host binary. Extension data already reaches the desktop app through hybrid/trackerOnly sync, so MCP on the desktop sees website data from synced users anyway. |
| Store builds (`autoUpdates = false`) | Gate with a compile-time flag | App-store review may question a listening socket. Add `const bool mcpServer = true;` next to `autoUpdates` in `main.dart` so a store build can drop it. |

Code layout follows the project's pattern: a real implementation for desktop and a `_stub.dart` for web, selected with `if (dart.library.io)`.

## 4. Architecture

```
AI client ──HTTP POST /mcp──▶ McpHttpServer (127.0.0.1 + ::1, own port)
                                 │  1. Host + Origin check
                                 │  2. Body size / content-type / rate limit
                                 │  3. Bearer token → McpClient (scopes)
                                 ▼
                             McpProtocol (JSON-RPC 2.0: initialize, ping, tools/list, tools/call)
                                 ▼
                             McpPolicy  (master switch, client scope, tool state, data scope)
                                 ▼
              read tools ─▶ existing controllers (read-only façade)
              write tools ─▶ McpApprovals (ask in app) ─▶ existing controllers
                                 ▼
                             McpAuditLog (every call, with undo info for writes)
```

**Transport.** Streamable HTTP, `POST /mcp` only. Responses are plain `application/json`, no SSE. `GET /mcp` returns 405. This is allowed by the spec and keeps the server stateless: **no `Mcp-Session-Id`**. (The 2026-07-28 release candidate removes protocol sessions, so stateless is also forward-compatible. Verify against the final spec before shipping.) JSON-RPC batches: reject or support only if the negotiated version allows them; simplest is to reject with a clear error.

**Protocol versions.** Negotiate 2025-11-25, 2025-06-18, 2025-03-26. Echo the highest mutual one in `initialize`.

**Implementation choice.** Hand-roll the ~400 lines (JSON-RPC envelope, `initialize`, `ping`, `tools/list`, `tools/call`, `notifications/*`) on `dart:io` rather than add a dependency:
- The Dart team's `dart_mcp` is described as local/stdio-focused and experimental.
- `mcp_dart` (community) claims Streamable HTTP, but adds a large surface and we still must write Host/Origin/token checks ourselves.
- Our surface is small, and a hand-rolled server is easy to unit test.
Revisit if we add resources, prompts, or sampling.

**Binding.** Bind both `InternetAddress.loopbackIPv4` and `loopbackIPv6` on the same port (ignore an IPv6 bind failure). Edge case: a client using the hostname `localhost` can resolve to `::1`; the existing extension server only binds IPv4, so this would silently fail.

**Port.** Default `46100` (distinct from 46000). User-configurable. On `EADDRINUSE`, show the error in settings (as `lastBindError` does today) and offer "pick a free port".

**Lifecycle.** Started in a `_guardedStep('mcpServer', …)` **after** `tracker.initializeTracking()` returns, so `AppDataStore` is ready. Until then it must not be listening (or must answer 503). Stopped on toggle-off, on auto-off timer, and on app quit.

## 5. Settings model (separate from the extension)

Own section in Settings, "AI assistants (MCP)", not inside `ExtensionAccessSection`. Own settings namespace `mcp.*` (added to `_buildDefaultSettings`; missing keys merge from defaults, so no migration needed). Client tokens live in their own `SharedPreferences` key (`mcp_clients_v1`), like `extension_auth_v1`.

| Setting | Default | Notes |
|---|---|---|
| `mcp.enabled` | `false` | Master switch / kill switch. |
| `mcp.port` | `46100` | |
| `mcp.autoOffMinutes` | `0` (never) | Choices: 30 min, 1 h, 8 h, until quit. Re-arm each time it is turned on. |
| `mcp.allowWrites` | `false` | Second master switch; write tools are not even listed when false. |
| `mcp.writeApproval` | `ask` | `ask` / `allow`. Per-tool override possible. |
| `mcp.scope.rangeDays` | `30` | Max history reachable: 7 / 30 / 90 / 365 / all. |
| `mcp.scope.apps` / `websites` / `focus` / `limits` / `devices` | on / on / on / on / **off** | Section toggles. |
| `mcp.scope.windowTitles` | `false` | Only effective if `trackWindowTitles` is also on. |
| `mcp.scope.hiddenCategories` | `false` | Include categories the user hid via `categoryVisibility`. |
| `mcp.tools.<name>` | `on` for read, `off` for write | `off` / `ask` / `on`. |
| `mcp.allowedOrigins` | `[]` | Advanced. Empty means every request that carries an `Origin` header is rejected. |
| `mcp.auditLog` | `true` | Cannot be turned off while writes are on. |

**Clients (tokens).** Created in the UI ("Add client"), not self-registered:
- Name, preset (Read-only / Read + edit limits & categories / Custom), created, last used, request count.
- Token: 256-bit random, shown **once** at creation, only a SHA-256 hash is stored (same approach as `ExtensionAuth`). Constant-time compare. Revoke at any time. "Regenerate" replaces the hash.
- A client's scope can only narrow the global settings, never widen them.
- Connection help shows copy-ready snippets with a `<TOKEN>` placeholder: Codex (`url` + `bearer_token_env_var`), Claude Code, generic JSON, and Claude Desktop (bridge, see §9).

**Settings UI sections:** 1) status + master switch + Test, 2) clients, 3) data scope, 4) tools (grouped Read / Write, tri-state), 5) security (writes, approval, Origin allowlist, auto-off), 6) activity log, 7) connect help. All strings go through `AppLocalizations` (`app_en.arb` first, then the 13 other locales).

## 6. Tools (v1)

Names are snake_case. Every result is JSON text in `content` (no `structuredContent`, so clients do not send the payload twice). Durations are a human string such as `1h 10m`; `export_usage_csv` has exact seconds. Dates are ISO `YYYY-MM-DD` in the app's *logical* day (honors `tracking.resetHour`). Ranges accept `today`, `yesterday`, `last_7_days`, `last_30_days`, `this_week`, or `{from, to}`.

**Read (annotated `readOnlyHint: true`)**

| Tool | Backed by | Returns |
|---|---|---|
| `get_screen_time_summary` | `UsageAnalyticsController` | Total, daily average, change vs previous period, top 5 apps/sites. |
| `get_daily_totals` | `HistoryInsights.dailyTotals` | Per-day totals for a range. |
| `get_top_apps` | `ApplicationsDataController` | Ranked apps with category, productive flag, limit status. Default 10, max 50. |
| `get_app_details` | `fetchApplicationDetails` | Trend, sessions, averages for one app (by name or appId). |
| `get_top_websites` / `get_website_details` | `BrowserDataProvider` | Same for sites. |
| `get_category_breakdown` | overview / category summary | Time per category. |
| `get_limits_status` | `AlertsLimitsDataProvider` | Overall limit, app limits, near/exceeded. |
| `get_focus_stats` | `FocusAnalyticsService` | Sessions, work phases, streaks, trends. |
| `compare_weeks` | `HistoryInsights.compareWeeks` | Movers and category deltas. |
| `list_categories` | `CategoryCatalog` + custom | Names, productive flag. |
| `get_window_titles` | titles store | Off unless `scope.windowTitles`. Sampled seconds per title. |
| `get_server_info` | server | Scope in effect, range cap, writes on/off, so the model can explain "why can't I see X". |

**Write (hidden unless `allowWrites`; default `ask`)**

| Tool | Effect | Annotations |
|---|---|---|
| `set_app_limit` / `set_site_limit` | Daily limit for one app/site. | `destructiveHint: false`, `idempotentHint: true` |
| `set_overall_limit` | Overall daily limit. | same |
| `set_category` | Change an app/site category. | idempotent |
| `add_category_rule` | Add a rule to `categoryRules`. | not idempotent |
| `start_focus_session` / `pause_focus` / `stop_focus` | Drive the Pomodoro timer. | |

**Never exposed, by design (hard-coded, not a setting):** deleting or clearing data (`clear-web-data`, window-title clear), exporting the database or XLSX, private-mode lock/unlock/password, blocking behavior (`soft`/`hard`), launch-at-startup, any MCP setting, the extension pairing/approval list, privacy filters, update/install actions.

## 7. Security design

### 7.1 Request pipeline (all must pass, in order)
1. Server enabled, within auto-off window.
2. `Host` header is one of `127.0.0.1:<port>`, `[::1]:<port>`, `localhost:<port>`. Else 403. (Stops DNS rebinding even if `Origin` is absent.)
3. `Origin`: if present, must be in `mcp.allowedOrigins`, else 403. Absent is fine.
4. `Content-Type: application/json`, body ≤ 64 KB, valid JSON.
5. `Authorization: Bearer <token>` matches a non-revoked client, else 401 with `WWW-Authenticate: Bearer`. Query-string tokens are never accepted. Failed attempts are rate limited and back off (e.g. 5 failures → 30 s lockout per source port-less key, global because everything is `127.0.0.1`).
6. Per-client rate limit (e.g. 60 req/min reads, 10/min writes) and a concurrency cap (4 in flight).
7. Policy check for the specific tool and arguments.
8. Per-call timeout (10 s) and response cap (≈ 50 KB; truncate with `truncated: true` and a `next` hint).

### 7.2 Threats and mitigations

| Threat | Mitigation |
|---|---|
| Malicious web page reaches the server (DNS rebinding / fetch to localhost) | Host + Origin checks, token, no CORS headers at all (never send `Access-Control-Allow-*`). |
| Another local process or user connects to the port | Token required; scoped clients; read-only default. Residual risk: anything that can read the client's config file has the token. Mitigate with env-var usage in docs and fast revoke. |
| Token leakage (logs, shell history, crash reports) | Shown once; hash stored; never logged (audit log stores client id, not token); redact `Authorization` in any debug output; crash reporting must not include request headers. |
| **Prompt injection through data** (window titles, site names, app names are attacker-influenced) | Titles off by default. Strings are length-capped (e.g. 120 chars), control characters stripped, returned only inside structured JSON fields (never concatenated into instructions). Tool descriptions state that text fields are untrusted data. Aggregates preferred over raw strings. |
| "Lethal trifecta" (private data + untrusted content + a way out) | Scolect itself has no outbound channel, but the *client* may (web, email tools). So: minimal default scope, titles off, per-client range cap, and writes need in-app approval so an injected "set limit to 0 for Slack" cannot run silently. |
| Over-broad writes by a confused model | Approvals, per-tool state, rate limit, audit log with one-click revert. |
| Resource exhaustion (huge ranges, many calls) on the single UI isolate | Range cap, row caps, concurrency cap, timeouts, response cap; heavy lifetime queries are rejected when `rangeDays` is lower. |
| Private data leaking | Items with `isPrivate` are **never** returned or counted by MCP in v1, regardless of Private Mode lock state (an agent must not be able to bypass the password). |

### 7.3 Write approvals (client-independent)
MCP elicitation exists in the spec but client support is uneven, so approvals happen **in Scolect**:
- Tool call with state `ask` → request goes to `McpApprovals`, which shows an in-app dialog (and a system notification if the window is hidden/minimized to tray) describing the exact change: "Claude (client "Work laptop") wants to set the limit for Slack to 1 h (currently none)."
- Approve once / Approve for this session (30 min) / Deny. Timeout 60 s → denied. The MCP call blocks until decided (or times out with a tool error the model can read).
- If the window cannot be shown (app hidden and notifications disabled), fail closed.

### 7.4 Audit log and undo
Every call is recorded: time, client, tool, arguments summary (no secrets), outcome, bytes returned. Writes also store the previous value so the user can revert from the log. Capped (e.g. 500 entries), stored locally, with "Clear log". Shown in settings.

## 8. Edge cases

**Server / networking**
- Port in use → surface error, suggest another port. Never kill the other process.
- `localhost` resolving to `::1` → dual-stack bind (§4).
- Corporate proxy env vars → clients may try to proxy `127.0.0.1`; docs note `NO_PROXY=127.0.0.1,localhost`.
- App closed → server gone. MCP only works while Scolect runs (tracking has the same requirement). The app already minimizes to tray; docs should say so. Tool errors from clients will look like "connection refused".
- Second launch → single-instance IPC exits the newer process, so only one MCP listener ever exists.
- Sleep/wake and network changes do not matter on loopback; re-bind only if the listener died.
- Startup race → no listener (or 503) until the data store is initialized.
- Mac sandbox / store builds → entitlement exists; gate with compile flag if review objects.
- Host header tests: `Host: evil.com:46100` must 403 even with a valid token.

**Data correctness**
- Logical day: use `SettingsManager().getLogicalDate` (reset hour), not `DateTime.now()`. A 2 a.m. call with `resetHour = 4` is still "yesterday".
- DST and week boundaries: reuse the calendar-aware date helpers added in the DST fix; never add `Duration(days: n)`.
- "Today" is live: usage is batched before it reaches Hive. Read from the same in-memory cache the UI uses, so MCP and UI agree.
- Same app under different names/appIds (the appId migration): accept name or id; on ambiguity return candidates instead of guessing.
- Unknown app/site → clear tool error with suggestions, not an empty success.
- Hidden categories (`categoryVisibility`) and privacy-filter redactions are respected; redacted names stay redacted.
- Categories are returned as canonical English keys plus a localized label, so models do not see mixed languages.
- Device sync peers: opt-in, labelled by device name, read-only, never mixed into local totals.
- Website data only exists if the extension is in hybrid/trackerOnly mode; otherwise return `websites: unavailable` with a reason.
- Empty data (new install) returns zeros and a note, never an error.

**Writes**
- Write while the UI is open: go through the same controllers (`updateAppLimit`, `updateAppCategory`, `updateWebsiteMetadata`, timer service) so `notifyListeners` refreshes the UI and nothing diverges.
- Concurrent write and user edit: last write wins; the audit log records the previous value.
- Focus: starting a session while one runs returns the current state instead of restarting it.
- Limits that would instantly block the active app: warn in the approval dialog ("this app is in use now and would exceed the limit").
- App quits mid-approval → pending requests are dropped (fail closed).

**Clients**
- Clients that send `Origin` (browser-based tools) are rejected unless allow-listed; document that.
- Clients that cannot send custom headers cannot authenticate; they are unsupported by design.
- Protocol version mismatch → respond with a supported version, per spec.
- Batch requests, unknown methods, notifications without `id`, oversize bodies, invalid UTF-8: each has a defined JSON-RPC error and a test.

## 9. Distribution and client setup

- **Codex / Claude Code / Cursor / VS Code:** copy-paste snippet from the app (URL + token env var).
- **Claude Desktop:** needs stdio. Ship an `.mcpb` containing a tiny Node script (Claude Desktop bundles a Node runtime) that forwards stdio JSON-RPC to `http://127.0.0.1:PORT/mcp`, with the token supplied through `user_config` marked sensitive (stored in the OS keychain per Anthropic's docs). The exact `manifest.json` fields were **not** verified; read the MCPB `MANIFEST.md` before building. Do this in phase 2, not v1.
- **Future:** Unix domain socket / named pipe transport for stronger local isolation, reachable only via the stdio bridge.

## 10. Code layout

```
lib/mcp/
  mcp_server.dart            # HTTP listener, pipeline (desktop)       — stub for web
  mcp_server_stub.dart
  mcp_protocol.dart          # JSON-RPC, initialize, version negotiation
  mcp_clients.dart           # tokens, hashing, revoke (modeled on extension_auth.dart)
  mcp_policy.dart            # scope + tool state + range caps
  mcp_approvals.dart         # in-app approval queue
  mcp_audit_log.dart
  tools/read_tools.dart
  tools/write_tools.dart
lib/sections/widgets/Settings/mcp_section.dart
test/unit/mcp_protocol_test.dart, mcp_server_security_test.dart, mcp_policy_test.dart, mcp_tools_test.dart
```
Startup: one `_guardedStep('mcpServer', …)` in `_appMain`, only when `mcp.enabled`. Nothing else changes in the startup path.

## 11. Testing

- Unit: protocol errors, version negotiation, policy matrix (client × tool × scope), token hashing/compare, range and row caps, sanitizer (length, control chars).
- Security tests against a real loopback server: wrong `Host` → 403; `Origin: https://example.com` → 403; no token → 401; token in query → 401; oversize body; malformed JSON; rate-limit and lockout; revoked token; private items absent from every tool.
- Conformance: run the official MCP Inspector against it; connect from Codex and Claude Code for real.
- Manual: Windows + macOS, port conflict, IPv6 `localhost`, sleep/wake, app in tray.

## 12. Phasing

1. **P0 (read-only):** server, token clients, scope settings, read tools, audit log, settings UI, status/test. No write tools exist in the build path.
2. **P1 (writes):** `allowWrites`, approvals, write tools, revert from log.
3. **P2:** `.mcpb` for Claude Desktop, resources/prompts (e.g. a weekly-review prompt), socket transport.

## 13. Decisions taken

1. Private items: **never exposed** in v1, regardless of Private Mode state.
2. Window titles: the tool ships but is **off by default**, and also needs the app's own title tracking on.
3. Port: default 46100; on a conflict the error is shown and the user presses "Pick a free port" (no silent change, because client configs contain the URL).
4. Store builds: `mcpServerBuild` flag in `main.dart` (currently `true`); the server is still off until the user enables it.
5. Hand-rolled server on `dart:io`, no new dependency.
6. History cap is global, with an optional narrower per-client cap.

## 14. Status

Implemented in `lib/mcp/`, with the Settings section in `lib/sections/widgets/Settings/mcp_section.dart` and the approval dialog in `mcp_approval_dialog.dart`:

- Phase 0: read-only server, per-assistant tokens, scope settings, 12 read tools, activity log (persisted, last 200).
- Phase 1: write tools (`set_app_limit`, `set_site_limit`, `set_overall_limit`, `set_category`, `control_focus`) behind `mcp.allowWrites`; per-tool Off / Ask / Allow; in-app approval (allow once / 30 minutes / deny, 45 s timeout = deny); rate limit; undo list for changes.
- Phase 2 (partly): Claude Desktop extension (`assets/mcp/`, built into a `.mcpb` by the app's "Save Claude Desktop extension" button, with a zero-dependency Node bridge tested in `test/mcp_bridge/`); allowed-origins field; translations for all 11 non-English locales.

- Phase 3: `add_category_rule` (plain text only, escaped before it becomes a rule, capped at 100 rules, never touches apps already tracked); resources (`scolect://summary/today`, `.../last_7_days`, `limits`, `categories`, each following its backing read tool's on/off state and scope) and four prompts; the change list persists across restarts; undo is refused if the value was changed again since.
- The `.mcpb` manifest passes `mcpb validate`, `mcpb pack` and `mcpb unpack`. It has not been loaded into Claude Desktop itself.

- Phase 4: a valid token is never blocked by the failed-token lockout; undo is stored as structured specs, so changes can be undone after a restart for 7 days (still refused if the value changed again); write tools follow the apps / websites / limits / focus scope switches; approval and change text is localized (the server sends a code and parameters); tool titles are localized; the build was checked for the web target (the Settings section is desktop-only and the server is stubbed there); a test runs the Node bridge against the real server.

- Phase 5: per-browser data. `get_top_websites`, `get_website_details` and `get_usage_patterns` take a `browser` filter and show a per-browser split; `list_browsers` lists synced browsers with time per browser. Data synced before browsers were told apart is shown as "Unattributed" and is left out of a browser-specific view (same as the app). New read tools found by auditing the app against MCP: `get_usage_patterns` (hour of day / weekday, peaks, late-night share), `get_focus_status` (is the timer running now), `list_category_rules` (so assistants see rules before adding one).

- Phase 6, from rethinking what was left out:
  - Built: `get_streaks` (days in a row with tracked use; days in a row under the overall limit), `hide_item` (approval-gated; one-way through MCP, since showing an item again could expose something the user hid, so only the user can unhide it; Scolect's own change list can undo it), and read-only fields for how a reached limit behaves (none/soft/hard) and whether focus mode blocks distractions.
  - Fixed while doing it: a website's category was only stored on the base key, not on each browser's key, so `set_category` on a synced site could appear unchanged; and `get_limits_status` added website time to the overall total (the app counts desktop apps only).
  - Still out, with reasons: *marking items private* (hides data behind the user's password, so the user could not find or undo it without it); *changing the blocking behavior* (hard blocking hides app windows; only the user should choose that); *the app's narrative insights* (built for the UI, not per-assistant privacy scope or history caps; assistants can derive the same from the tools); *exports* (an assistant can summarize from tool output, and writing files at an assistant's request is more risk than value).

Not done: a Unix-socket transport (not needed: the bridge covers Claude Desktop; no client in scope requires it), the Node bridge's own error messages and the manifest text are English only, and testing against a live Claude or Codex client.

## Sources

- MCP Streamable HTTP transport (2025-11-25): https://modelcontextprotocol.io/specification/2025-11-25/basic/transports
- MCP authorization (2025-11-25): https://modelcontextprotocol.io/specification/2025-11-25/basic/authorization
- MCP security best practices (2025-11-25): https://modelcontextprotocol.io/specification/2025-11-25/basic/security_best_practices
- MCP 2026-07-28 release candidate (stateless protocol): https://blog.modelcontextprotocol.io/posts/2026-07-28-release-candidate/
- MCP tool annotations: https://blog.modelcontextprotocol.io/posts/2026-03-16-tool-annotations/
- OWASP MCP security cheat sheet: https://cheatsheetseries.owasp.org/cheatsheets/MCP_Security_Cheat_Sheet.html
- DNS rebinding advisory (TypeScript SDK): https://github.com/modelcontextprotocol/typescript-sdk/security/advisories/GHSA-w48q-cv73-mx4w
- Elastic Security Labs, MCP attack/defense: https://www.elastic.co/security-labs/mcp-tools-attack-defense-recommendations
- Claude Desktop managed MCP servers (per-tool policy): https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers
- Claude custom connectors / MCPB: https://claude.com/docs/connectors/custom/add-unlisted , https://claude.com/docs/connectors/building/mcpb
- Codex MCP configuration: https://learn.chatgpt.com/docs/extend/mcp
- Figma Dev Mode MCP (local server): https://developers.figma.com/docs/figma-mcp-server/local-server-installation
- Obsidian Local REST API MCP: https://community.obsidian.md/plugins/mcp-rest
- Home Assistant MCP Server: https://www.home-assistant.io/integrations/mcp_server/
- RescueTime MCP guide: https://www.rescuetime.com/mcp-guide
- Toggl MCP: https://toggl.com/ai/mcp
- Dart MCP packages: https://pub.dev/packages/dart_mcp , https://pub.dev/packages/mcp_dart

Caveat on sources: spec-revision details (2026-07-28 RC, sessions removal, batching) come from search summaries and subagent reads, not a full read of each page. Claude Code's exact HTTP flags and the `.mcpb` manifest fields are unverified.

### Audit pass (Phase 7)

Fixed: overlapping start/stop/restart now run one at a time (a double toggle could close a working server); a port change recovers a server that failed to bind; audit-log argument summaries no longer walk nested JSON; non-string `range` values get a short clean error; "all history" capped at 3 years; client list loads once (a new assistant could be lost); a site marked private in any one browser is hidden for all browsers; `get_limits_status` counts a site once across browsers and lists limits not used today; regenerating a token ends that client's approval grants; a failing "show window" callback can't strand an approval; focus sessions started by an assistant use the user's configured durations; "Clear data" also clears the MCP activity and change logs; "Reset settings" stops the server; the bridge explains 503/403 and dropped connections.


## Compact tool list (token cost)

With about 100 tools, listing them all costs an assistant roughly 10,000 tokens on every conversation.
**Compact tool list** (Settings → MCP, on by default) fixes this:

- `tools/list` returns only `get_server_info`, `get_screen_time_summary`, `get_top_apps`, `get_top_websites` and three lookup tools (about 2 KB instead of about 40 KB).
- `list_tools` with no arguments shows the categories (overview, apps, websites, limits, focus, organize, privacy, insights, time_log, devices, tracking) and the tool names in each. With `category` or `names` it returns full descriptions and input schemas.
- `call_read_tool` and `call_write_tool` run a tool by name. They go through the same path as a direct call: the same on/off switches, scopes, approvals, rate limits, timeouts and audit log. Reads and writes are separate entry points so a client that auto-allows read-only tools does not also auto-allow changes.
- Any tool can still be called directly by name in either mode; turning the setting off lists everything again.
- Every tool must have a category (`lib/mcp/mcp_categories.dart`; a test enforces it).

## Privacy of category names

The names of categories the user made private or hidden are not shared: `get_category_visibility` only counts them,
their limits are not listed, and write tools treat them as nonexistent (except making them stricter).
