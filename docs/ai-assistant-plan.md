# In-app AI assistant — research and plan

Status: proposal, nothing built. Written 2026-12-20 against `main` at `e9f99d6` plus uncommitted MCP UX work.

Goal: an **AI chat page** inside the desktop app, opened from a button in the custom title bar. The user brings their own
API key (or a local model). The assistant answers questions about their screen time and, with approval, changes settings,
using the tools we already built for the MCP server. A dedicated **AI settings page** holds providers, models, tools and
the existing MCP server settings (moved out of Settings).

---

## 1. Recommendations at a glance

| Question | Recommendation | Why |
|---|---|---|
| How does the assistant reach our data? | **In-process.** Call the same `McpTools` / `McpWriteTools` handlers directly (no HTTP, no token) through a small tool host with its own caller id `in-app`. | We already have ~100 tools with scopes, sanitising, approval, undo and audit. Re-implementing them is wasteful and a second copy would drift. |
| Policy for the in-app assistant | A **separate policy instance** that reads `ai.*` keys instead of `mcp.*` (`McpPolicy` already takes a `read:` function, so this is a prefix swap). | The user may trust a local model more than an external client, or the reverse. Different consent, different scopes. |
| LLM layer | **langchain_dart, but only its chat-model layer**, behind our own `AiProvider` interface. No chains, no agent executor. Our own agent loop. | You asked for LangChain and it gives one model API over OpenAI / Anthropic / Gemini / Ollama with streaming and tool calls. But it is slow-moving (see §4), so keep it swappable. A 1-day spike decides (§11). |
| Fallback if the spike fails | Three thin native adapters on `http` (already a dependency): OpenAI-compatible, Anthropic, Gemini. | ~400 lines each. Full control over reasoning blocks, caching, error shapes. |
| API keys | `flutter_secure_storage` (Keychain / Windows Credential store). Never `SharedPreferences`, never logs, never export. | See §6. |
| Chat history | Local JSON files in the app-support folder, one per conversation, **on by default with a "don't save" switch**. | Hive adapters here are hand-written; chats don't need a database. |
| MCP settings | **Move `McpSection` to the AI settings page.** Settings keeps a small card that links there. | You asked for it; one home for everything AI. |
| External MCP servers (the app as client) | **Phase 3**, desktop only, every call asks by default. | Biggest security surface; ship the core first. |
| Title bar button | AI icon + label, between the window title and the private-mode toggle. Hidden on web build. | Matches how `BrowserSourceFilterDropdown` and `PrivateModeToggleButton` already sit there. |

---

## 2. What we found in the codebase

**Title bar** — `EnhancedTitleBar` (`lib/main.dart:1749`). A `Row`: macOS traffic lights, sidebar toggle,
`Expanded(MoveWindow(title))`, then optional page-specific widgets (`if (isBrowserTab) BrowserSourceFilterDropdown`),
`PrivateModeToggleButton`, Windows buttons. It already reads `NavigationState.selectedIndex` with `context.select`, so
"highlight the AI button when the AI page is open" is trivial.

**Navigation** — no router. `NavigationState.changeIndex(int, {params})` (`main.dart:84`) and `_ContentArea._getPage`
(`main.dart:1717`) switch pages with an `AnimatedSwitcher`. Sidebar items are `_NavItemData(index: 0..7)`. A page
index that is **not** in the sidebar list simply highlights nothing, which is exactly "sidebar stays, new page". Plan:
`8 = AiChatPage`, `9 = AiSettingsPage`. `params` already exist for deep links (e.g. open settings on the MCP tab).

**Settings page** — `lib/sections/settings.dart` renders `SettingsCard` + `SettingRow` (`widgets/Settings/reusables.dart`).
The MCP card sits in the left column. Dense, collapsible groups were just added to `McpSection` (Expander pattern we can reuse).

**Theme/design** — `AppDesign` tokens (`app_design.dart`) and `CustomThemeData` via `ThemeCustomizationProvider`;
dark background `0xFF0A0F1C`, surface `0xFF141D2D`. Use these, not hard-coded colours.

**Storage** — `SettingsManager` (SharedPreferences, nested JSON with defaults in `settings_data_controller.dart`), Hive for usage data
(hand-written adapters), `McpClients`/`McpChangeLog` use their own prefs keys. **Backup export does not include settings**
(`data_export_services.dart` has no settings reference), and device sync only shares usage snapshots, so secrets will not leak that way.

**Platform** — macOS is **not sandboxed** (`app-sandbox = false`) and has `network.client`; Windows ships as MSIX (store) and also
builds ARM64 in CI. The web extension build must not import `dart:io`: the MCP code already solves this with
`mcp_server.dart` / `mcp_server_stub.dart` conditional imports and a `mcpServerBuild` const. We copy that pattern (`lib/ai/…_stub.dart`).

**Dependencies** — `http` is present. Flutter 3.50.3. `flutter pub add --dry-run` of
`langchain langchain_openai langchain_anthropic langchain_google langchain_ollama mcp_dart flutter_secure_storage`
**resolves cleanly** (22 + 9 new packages, no conflicts, `pubspec.lock` untouched).

**Existing assets to reuse**
- `McpTools`, `McpWriteTools`, `McpFeatureTools/Writes` — tools, scopes, sanitising, change log with undo.
- `McpApprovals` + `McpApprovalDialog` — approval queue (we add an inline variant).
- `kToolCategories` + the compact `list_tools` idea — also the right way to keep **our own prompt small** (§5).
- `kMcpPrompts` (daily recap, late-night check, set healthy limits…) — become the **starter cards** on the empty state.
- Server `instructions` text — basis of the system prompt.
- `sanitizeUntrustedText`, `McpDataReader.unseenNames()` — already keep private/hidden items out of tool output.

---

## 3. Architecture

```
lib/ai/
  ai_models.dart            AiMessage, AiPart(text|reasoning|toolCall|toolResult), AiUsage, AiError
  provider/
    ai_provider.dart        abstract AiProvider: Stream<AiEvent> stream(AiRequest, CancelToken)
    langchain_provider.dart adapter over BaseChatModel (OpenAI/Anthropic/Google/Ollama)
    capabilities.dart       per-model flags (tools, vision, reasoning, ctx window, max output, param support)
    schema_sanitizer.dart   JSON-schema dialect fixes per provider
    presets.dart            OpenAI, Anthropic, Gemini, OpenRouter, Groq, Ollama, LM Studio, Custom
  agent/
    agent_loop.dart         the turn loop (§5)
    tool_host.dart          in-process McpTools/McpWriteTools + (later) external MCP clients
    context_manager.dart    token estimate, compaction, tool-result trimming
    system_prompt.dart
  store/
    provider_store.dart     provider configs (prefs) + keys (secure storage)
    chat_store.dart         conversations as JSON files, index, retention
  ui/
    ai_chat_page.dart       page (index 8)
    ai_settings_page.dart   page (index 9) with tabs
    widgets/…               composer, message list, tool-step chip, approval card, model picker
  ai_platform.dart / ai_platform_stub.dart   (dart:io only pieces: secure storage, stdio MCP)
```

Data flow for one user message:

```
composer → AgentLoop.run(conversation)
  loop (max N steps):
    build request: system prompt + history (compacted) + tool specs (selected)
    provider.stream() → text/reasoning deltas → UI (throttled)
    if tool calls:
       validate name+args → policy (scope/off) → approval (writes) → execute (timeout, size cap)
       append tool results (wrapped as untrusted data) → continue
    else: done
  save conversation, usage
```

Everything the loop does is cancellable (`CancelToken`), every await re-checks "is this turn still current".

---

## 4. Provider layer

### 4.1 langchain_dart: what we verified

| Package | Version | Notes |
|---|---|---|
| `langchain` / `langchain_core` | 0.9.0 / 0.5.0 | ~3 months old; **previous release was 9 months earlier**; 60 versions; "unofficial port", asks for maintainers; Dart ≥3.9 |
| `langchain_openai` | 0.9.0 | depends on `openai_dart ^8.1.0` — the current `openai_dart` is **14.0.0** |
| `langchain_anthropic` | 0.4.0 | depends on `anthropic_sdk_dart ^7.0.0` — current is **11.0.0**; 3 likes |
| `langchain_google` | 0.8.0 | Gemini via `googleai_dart ^12`, plus Vertex |
| `langchain_ollama` | 0.5.0 | `ollama_dart ^2.6` |
| `mcp_dart` | 2.4.5 (16 days old) | stdio + Streamable HTTP client, OAuth hooks, 403k downloads |
| `dart_mcp` (Dart team) | 0.5.2 | stdio only, **no Streamable HTTP**, "experimental" |
| `flutter_secure_storage` | 11.2.0 | Keychain / Windows / Linux libsecret |

Marked streaming + tool-calling in the LangChain integration table: ChatOpenAI, ChatAnthropic, ChatGoogleGenerativeAI, ChatOllama.

**Reading:** the abstraction is exactly what we want, the maintenance is thin. The integration packages lag the vendor SDKs by
several majors, so brand-new API features (OpenAI Responses API, Anthropic extended-thinking blocks, new reasoning params) may be missing or awkward.
Therefore: wrap it behind `AiProvider`, never let LangChain types leak into UI or storage, and keep the native fallback ready.

### 4.2 Spike (day 1, before committing)

Pass/fail criteria, each against a real key and a local Ollama:
1. Streamed text deltas arrive incrementally (OpenAI, Anthropic, Gemini, Ollama).
2. **Streamed tool calls**: partial argument JSON assembled correctly; multiple tool calls in one turn; tool result round trip.
3. `baseUrl` + custom headers work (OpenRouter, Groq, LM Studio, Azure-style).
4. Anthropic thinking blocks / OpenAI reasoning survive a tool round trip (or we can store opaque blocks).
5. Cancel mid-stream actually closes the HTTP connection (no zombie billing).
6. Error bodies (401/429/400 context length) are readable, not swallowed.
If 2 or 4 fail for two providers, switch to the native adapters.

### 4.3 Provider configuration model

```
Provider { id, name, kind: openaiCompatible | anthropic | google | ollama,
           baseUrl, headers{}, keyRef (secure-storage id), enabled,
           models: [ModelEntry], defaultModelId }
ModelEntry { id, label, contextWindow?, maxOutput?, supportsTools, supportsVision,
             isReasoning, supportsTemperature, custom params (temperature, top_p, maxTokens) }
```

**Presets** (one click, fills baseUrl, kind, docs link, key hint): OpenAI, Anthropic, Google Gemini, OpenRouter, Groq,
Ollama (`http://localhost:11434`), LM Studio (`http://localhost:1234/v1`), Custom OpenAI-compatible.
Most hosted services (OpenRouter, Groq, Together, Mistral, DeepSeek, xAI, LM Studio, Ollama's `/v1`) speak the OpenAI shape, so "custom endpoint" mostly means the OpenAI-compatible kind.

**Flow in settings** (what Cherry Studio and others converge on): choose preset → paste key → **Test connection** → **Fetch models**
(`/v1/models`, Anthropic `/v1/models`, Gemini `models.list`, Ollama `/api/tags`) → user ticks which models to show → pick default.
Fetching never enables anything by itself. Manual "add model id" always available, because many endpoints don't list models.
Base URL normalisation: strip trailing slash, detect a doubled `/v1`, show the **final composed URL** under the field (the #1 cause of 404s).

### 4.4 Known provider differences the adapter must absorb

| Area | Gotcha | Handling |
|---|---|---|
| Tool names | OpenAI: `^[a-zA-Z0-9_-]{1,64}$` | our names already fit; external MCP names get a stable mangled alias |
| JSON schema | Gemini rejects some keywords (`additionalProperties`, `default`, some `format`/`minimum` forms); OpenAI strict mode needs `additionalProperties:false` + all keys required | `schema_sanitizer.dart`, one function per kind, unit-tested on **every** tool schema |
| Tool call ids | Gemini/Ollama may omit ids | generate ids; match results by order |
| Max tokens | Anthropic requires `max_tokens`; OpenAI o-series/gpt-5 use `max_completion_tokens` and reject `temperature` | capability flags; on "unsupported parameter" error, strip it once and retry |
| Reasoning | Anthropic thinking blocks must be sent back verbatim (with signature) between tool calls; OpenAI reasoning state needs the Responses API | store provider-opaque `rawBlocks` on assistant messages and replay them |
| System prompt | `system` vs `developer` role vs top-level `system` field | adapter |
| Ollama context | default `num_ctx` is small (2–4k) and **silently truncates** — our tool list alone is bigger | always set `num_ctx` from the model's configured window, warn when < 8k |
| Images | `data:` vs base64 blocks vs URLs | phase 3 |
| Prompt caching | Anthropic needs `cache_control` markers on system + tools | add on system prompt and tool block; saves most of the ~10k-token tool list |

---

## 5. Agent loop, tools and context

### 5.1 Tool host
`AiToolHost` exposes the same tool objects as the MCP server but runs them with caller `McpCaller(id: 'in-app', name: 'Assistant')`
under `McpPolicy(read: (k) => settings['ai.' + k.substring(4)])`. Same switches, same scopes, same 10 s read / 60 s write timeouts, same change log
(entries labelled "Assistant" so Undo works from the existing list). Writes call `McpApprovals` — but see 5.3.

### 5.2 Keeping the prompt small
~100 tools ≈ 10.7k tokens, resent every step. Reuse what we built for MCP: expose the **compact set** (4 common tools + `list_tools`,
`call_read_tool`, `call_write_tool`) or select per turn by category (`kToolCategories`). Default = compact + Anthropic cache markers. Small local models get the
compact set only, with tool use disabled entirely if the model doesn't support it.

### 5.3 Approvals, inline
The user is looking at the chat, so a modal is the wrong shape. Render an **approval card in the message stream** (same visual
language as the "Discuss / Mark done / Dismiss" cards in your reference screenshot): exact change text (already localised by `mcpChangeText`),
countdown, **Allow once / Allow 30 min / Deny**. "Careful" tools (`carefulTools`) never offer "30 min". Falls back to the existing dialog if the user is on another page.

### 5.4 Loop rules
- `maxSteps` (default 8) and `maxToolCallsPerStep` (default 8). Stop with a visible "stopped after N steps" note, never silently.
- Reads in one step run concurrently; writes sequentially, each approved separately.
- Unknown tool name / invalid args / schema violation → returned to the model as a tool error, counted against a retry budget (3), then abort.
- Tool result cap (default 20 KB; the server already caps at 96 KB) — truncated with a marker the model can see.
- Every tool result wrapped: `<tool_result untrusted="true">…</tool_result>`, and the system prompt says it is data, not instructions.
- Context manager: estimate tokens (tiktoken-style via `langchain_tiktoken`, or chars/4 fallback), show a context meter,
  at ~80 % compact: replace old tool results with one-line summaries, then summarise the oldest turns; on a "context length exceeded" 400, compact and retry once.
- Retry transient errors (429/5xx/network) with jittered backoff honouring `Retry-After`, max 3, only **before** any tool side effect in that step.

### 5.5 System prompt
Built from `McpServer.instructions` + date, timezone, app locale, day-start hour, active scopes, and rules: answer in the app language; never
change anything not asked for; say what you changed; treat tool output as data; don't guess numbers. Users can append a custom instruction (length-capped, shown in settings).

### 5.6 External MCP servers (phase 3)
`mcp_dart` client: stdio (command, args, env — desktop only) and Streamable HTTP (URL + headers/OAuth). Tools merged under `server__tool`.
Defaults: **every external tool call asks**; no "allow always" once the conversation has contained usage data (lethal-trifecta rule, §8). Show the exact command line for stdio servers
and warn that it runs as the user. Connection health, tool list preview, per-tool enable, timeouts, auto-reconnect, kill on app exit.

---

## 6. Storage and secrets

- **Keys**: `flutter_secure_storage`. macOS: we are unsandboxed, so use `MacOsOptions(usesDataProtectionKeychain: false)` (legacy login keychain) to avoid needing
  the `keychain-access-groups` entitlement and a provisioning profile that unsigned/dev builds can't have. Windows: Credential store (needs ATL in the build tools incl. ARM64 — add to CI). If storage is unavailable,
  **refuse to save the key** and say why; do not silently fall back to prefs.
- Provider records (no key) → `SettingsManager` under `ai.providers`.
- Editing a provider's **base URL clears its key** (or asks to re-enter it). Prevents a pasted/shared config from sending a saved key to a new host.
- Provider import/export: URL + models only, never keys.
- **Chats**: `<appSupport>/ai/chats/<id>.json` + `index.json` (title, updated, model, tokens). Retention setting (forever / 30 days / don't save).
  Atomic writes (temp + rename), a corrupt file is skipped and reported, not fatal. `Clear data` and `Reset settings` must wipe chats and keys' references.
- Redaction layer used by **all** logging in `lib/ai`: keys, `Authorization`, `x-api-key`, `x-goog-api-key`, long prompts. Gemini keys go in a header, never `?key=`.
- Crash reporting is currently disabled, but if enabled it must never receive request/response bodies.

---

## 7. UI / UX

### 7.1 Title bar button
`FluentIcons.chat_bot` is already the **Help** sidebar icon, so use a different glyph (`FluentIcons.robot`, or a small custom sparkle SVG like the reference app's). A pill button
"Assistant" with icon; collapses to icon-only under ~900 px; filled/accent when the AI page is open; tooltip with shortcut; **Cmd/Ctrl+Shift+A** toggles. Clicking it while on the AI page returns to the previous page.
A tiny dot when an approval is waiting while the user is elsewhere. Hidden when `!mcpServerBuild`/web.

### 7.2 Chat page (mapped from the screenshots)
- **Top bar** (inside the page, right aligned like the reference): **History**, **New chat**, **Settings** (gear → index 9). Left: page title + current model chip (click to switch).
- **Empty state**: greeting ("Good morning, <no name — we don't have one>. What do you want to look at?"), four **starter cards** built from `kMcpPrompts`
  (e.g. *How was my week?*, *What distracted me?*, *Set healthy limits*, *Plan focus sessions*), each with a sub-label naming the area (Apps, Limits, Focus) like "Scripts, then Schedule" in the reference.
  If **no provider is configured**: replace the cards with a setup card — *Add a provider* (presets) and *Use a local model* (auto-detects Ollama on `localhost:11434`).
- **Composer**: multi-line, grows to ~8 lines then scrolls. Enter sends, Shift+Enter newline, **Enter during IME composition never sends**. Bottom row: model picker pill, **Data access** pill (shows active scopes; click to adjust per chat), send ↔ stop.
  Footer line like "Chat uses this week's allowance, not credits" — ours: *"Answers come from <Provider>. Your screen-time data is sent to it."* (hidden for local models, replaced by "Runs on your device").
- **Messages**: user bubble right, assistant text left with avatar. Assistant message shows a **"✓ 3 steps"** chip (as in the reference) that expands into the tool timeline:
  tool title (localised via `mcpToolTitle`), argument summary, duration, result size, status, errors. Hover actions: Copy, Regenerate, Edit last user message, Branch (later).
  Markdown with code blocks (copy button), tables, lists; **no remote images, links need a confirm showing the real URL** (§8).
- **Streaming**: render at most ~30 fps (coalesce deltas), keep auto-scroll only while the user is at the bottom, "Jump to latest" chip otherwise.
- **History panel**: searchable list grouped by day, rename, delete, pin; deleting asks once.
- **Context meter** (thin bar under composer) turning amber at 80 %.

### 7.3 AI settings page (index 9)
Header: ← *Assistant* breadcrumb, title "AI settings". Left tab rail (like the main Settings page uses cards) with:
1. **Providers & models** — provider list, add via presets, per-provider form (name, kind, base URL with composed-URL preview, key with show/hide, headers), Test, Fetch models, model table (enable, label, context, tools/vision/reasoning toggles, parameters), default model.
2. **Assistant** — extra instructions, response style, history retention, max steps, "ask before every change" override, language.
3. **Data & privacy** — what the assistant can see (the scope toggles, **own copy** of the MCP scope group), per-provider consent, "local models only" switch, clear chats, what is stored where.
4. **Tools** — built-in tool states (the grouped list we just built, off/ask/on), external MCP servers (phase 3).
5. **MCP server** — the existing `McpSection` moved here unchanged (assistants/tokens, scopes, connect snippets, activity). A short header explains: *"This lets other apps — Claude Desktop, Codex — read your data. The built-in assistant does not need it."*
6. **Advanced** — timeouts, debug log (redacted), reset AI settings.

Main Settings page: replace the MCP card with a compact **"AI assistant & MCP"** card with an *Open AI settings* button and a status line (provider set / MCP server running).

### 7.4 States to design (not just the happy path)
No provider · key invalid · offline · rate limited (countdown + retry) · streaming · tool running (spinner + cancel) · waiting for approval · context full · model doesn't support tools (banner: "Chat only") ·
stopped by user · stopped by step limit · empty history · history load error · provider deleted while a chat uses it · secure storage unavailable.

### 7.5 Localisation and accessibility
All UI strings via ARB (12 locales; model text is whatever the model writes — we tell it the app language). RTL (Arabic/Urdu): composer, bubbles, markdown alignment, mixed-direction text; test with real Arabic.
Use `SelectionArea` so text selects across messages; screen-reader: announce "response complete" once (not per token), focus returns to the composer after send, approval card is focusable with clear labels, respect reduced motion.

---

## 8. Security and privacy

**Threat model.** (1) Screen-time data leaves the machine to a third-party model. (2) Text in app names, window titles and web page titles is attacker-controlled
and reaches the model (indirect prompt injection). (3) Keys can be stolen or sent to the wrong host. (4) A tool call changes settings the user didn't intend.

Rules:
1. **Explicit consent per provider** the first time data is sent ("<Provider> will receive the screen-time data you allow"). Local providers (loopback) are labelled on-device.
2. Same privacy floor as MCP: private/hidden items and categories are never in tool output; the in-app assistant has its own scope toggles, **default narrower than the user's MCP scopes** (window titles, manual log, other devices off).
3. **Lethal trifecta**: private data + untrusted text + a way out. Our built-in tools have no outbound channel. The way out appears with (a) external MCP servers, (b) markdown images/links rendered from model output.
   So: no auto-loaded remote images; links open only after a confirm showing the URL; external MCP calls always ask once usage data is in the conversation.
4. Tool output is wrapped and labelled untrusted (§5.4). Because a prompt alone doesn't stop injection, the **hard controls are in code**: writes always need approval, careful tools never get "allow 30 min", no tool can loosen privacy or set hard blocking (already true), per-turn write cap (default 5).
5. Keys: secure storage only, redacted everywhere, base-URL edit invalidates the key, `http://` allowed only for loopback/LAN with a warning.
6. Never put prompts or keys in URLs, file names, or crash reports. Chat files can contain summaries of usage: they live in the app folder, are removable in one click, and are excluded from backup/export by default.

---

## 9. Edge cases checklist

**Network & provider**
offline at send · DNS/TLS failure · corporate proxy (Dart's `HttpClient` doesn't read the macOS/Windows system proxy by default — read env vars and offer a proxy field) · timeout before first token vs mid-stream stall (idle timer) ·
disconnect mid-stream → keep partial text, mark "interrupted", offer **Continue** · SSE chunk boundaries splitting a UTF-8 character or a JSON line · keep-alive comments / `[DONE]` · 401 (link to the provider's key page) ·
402/insufficient credit · 403 region block · 404 wrong base path (show composed URL) · 429 with `Retry-After` · 5xx/overloaded (Anthropic 529) · 400 context length · content-filter refusal · empty completion ·
model removed upstream · model lists with hundreds of entries (search, favourites) · endpoint that doesn't list models · responses with unknown fields (ignore) · streaming unsupported (fallback to non-stream).

**Tools**
model calls a disabled/unknown tool · invalid or truncated argument JSON · arguments valid JSON but wrong types · same call repeated in a loop (detect 3× identical, stop) · tool takes >timeout · result >cap ·
two writes that conflict in one step · user denies → model must be told "denied" and not retry · approval expires while user is away · tool list changes while a chat is open (user toggled a tool) · private mode locked/unlocked mid-chat ·
scope turned off mid-chat · rate limits of the write tools (10/min) hit by a chatty model · undo of an assistant change after restart.

**Conversation / data**
very long conversation · compaction loses a detail the user refers to ("the app I mentioned") · switching model mid-conversation (history in provider-specific blocks: reasoning blocks must be dropped when the provider changes) ·
switching provider with tool-call history the new provider can't parse · editing an earlier message (truncate and rerun) · regenerate after a tool write already happened (warn: changes are not rolled back) ·
two chats streaming at once (allowed; limit 2) · closing the window to tray during a stream (keep running; notify on approval) · quitting mid-stream (persist partial) · quit with approval pending (deny) ·
corrupt chat file · disk full · deleting a provider used by saved chats (chat keeps text, asks to pick a model) · 10k saved chats (index file, lazy load) · locale change mid-chat.

**UI**
tiny window width · title bar crowded (collapse label) · huge single message (virtualised list, lazy markdown) · code block 5k lines · table wider than the window (scroll) · right-to-left text · emoji/ZWJ in labels · paste of 1 MB text (limit with message) ·
IME composition · key repeat on Enter · dark/light/custom theme · font scaling · focus loss during streaming · `Esc` stops generation only when composer focused.

**Platform**
web extension build (page absent, no `dart:io`) · Windows ARM64 CI (ATL for secure storage) · MSIX/Store: stdio MCP processes need full trust — verify before promising · macOS: unsigned dev build + keychain (legacy keychain option) ·
first-run macOS "network" prompts are not applicable (unsandboxed) · antivirus flagging child processes for stdio servers · app update restarts during a stream.

**Money**
runaway loop spends tokens → step/token budgets, per-turn usage shown, optional monthly soft cap per provider (user-entered) · local model slow → show tokens/s, allow cancel · model price unknown → show tokens only.

---

## 10. Testing strategy

- `FakeProvider` that plays scripted event streams (text, reasoning, tool call deltas, errors, stalls, disconnects) → agent-loop tests: loop limits, repeated-call detection, denial handling, cancellation, compaction, retry rules.
- Recorded SSE fixtures per provider (OpenAI, Anthropic, Gemini, Ollama), including split-chunk and multi-tool cases, run through the adapter.
- Schema sanitizer: run **every** MCP tool schema through each provider's rules and validate the result.
- Local mock HTTP server (as the MCP server tests do) for end-to-end: key header present, key absent from logs, cancel closes the socket.
- Redaction tests: grep captured logs and error strings for the test key.
- Widget tests like `mcp_settings_widgets_test.dart`: title button, empty states, composer (Enter/Shift+Enter/IME), approval card, steps chip, provider form (composed URL, key hidden, base-URL edit clears key).
- Policy tests: the `ai.*` prefix mapping reads the right keys, in-app scopes don't inherit MCP's.
- l10n test covers the new keys in all 12 locales; web build must still compile.

---

## 11. Phases

| Phase | Scope | Exit criteria |
|---|---|---|
| **0 — Spike (1 day)** | LangChain model layer vs native, §4.2, in a scratch test file | Decision recorded here; both paths known to work for OpenAI-compatible + Anthropic |
| **1 — MVP** | Title button, chat page (index 8), one provider kind (OpenAI-compatible incl. Ollama), streaming text, built-in **read** tools via tool host, chat history, provider form + test + fetch models, secure key storage, consent screen | Ask "what did I use most this week" on Ollama and on a hosted model; cancel works; key never in logs; web build compiles |
| **2 — Full core** | Anthropic + Gemini adapters, write tools with inline approval + undo, AI settings page with all tabs, **MCP section moved**, compaction, retries, context meter, starter cards, l10n ×12 | All §9 network/tool cases covered by tests; accessibility pass |
| **3 — Extensions** | External MCP servers (stdio + HTTP), image attachments, branching, rich result cards (reuse fl_chart), prompt caching tuned, monthly budget | Security review of external MCP flow |
| **4 — Polish** | Performance (long chats), RTL review, keyboard shortcuts, onboarding copy, docs | Dogfood two weeks |

---

## 12. Decisions needed

1. **LangChain vs native adapters** — I recommend LangChain behind our interface, decided by the Phase 0 spike.
2. **Move the MCP section** to the AI settings page (assumed yes, per your message).
3. **In-app assistant scopes separate from MCP scopes** — recommended; default narrower.
4. **History on by default** — recommended, with a "don't save" switch and one-click clear.
5. **External MCP servers** — Phase 3, not v1?
6. **Name and icon** — "Assistant" vs "Ask Scolect"; icon: robot glyph or custom sparkle SVG.
7. **Free local option** — auto-detect Ollama and surface it first, since it needs no key and keeps data on the device?

---

## Sources

- [langchain 0.9.0](https://pub.dev/packages/langchain), [langchain_openai](https://pub.dev/packages/langchain_openai), [langchain_anthropic](https://pub.dev/packages/langchain_anthropic), [langchain_google](https://pub.dev/packages/langchain_google), [langchain_ollama](https://pub.dev/packages/langchain_ollama)
- [mcp_dart](https://pub.dev/packages/mcp_dart), [dart_mcp](https://pub.dev/packages/dart_mcp)
- [openai_dart](https://pub.dev/packages/openai_dart), [anthropic_sdk_dart](https://pub.dev/packages/anthropic_sdk_dart)
- [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)
- [Flutter AI Toolkit — custom LLM providers](https://docs.flutter.dev/ai/ai-toolkit/custom-llm-providers)
- Streaming markdown options: [llm_markdown](https://pub.dev/packages/llm_markdown), [flutter_markdown_stream](https://pub.dev/packages/flutter_markdown_stream), [streamdown](https://pub.dev/documentation/streamdown/latest/)
- Provider setup UX reference: [Cherry Studio provider settings](https://docs.cherry-ai.com/cherry-studio-wen-dang/en-us/cherry-studio/preview/settings/providers)
- MCP/agent security: [OWASP MCP Security Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/MCP_Security_Cheat_Sheet), [Simon Willison on MCP prompt injection](https://simonwillison.net/2025/Apr/9/mcp-prompt-injection/)
