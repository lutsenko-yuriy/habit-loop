# Changelog

A record of all versioned releases. For planned work and known issues, see @docs/BACKLOG.md.

---

## [0.62.2] — 2026-12-01 (PR #513 merged)

### Fixed

- [user] The pact status label (for example "Completed") no longer breaks onto a second line.
- [app] HAB-512: `StatusBadge` measures the widest label with the text scaler and treats the pinned width as a minimum, so it grows instead of wrapping.

## [0.62.1] — 2026-12-01 (PR #511 merged)

### Changed

- [user] Screen readers now announce the edit and close buttons, and the buttons next to checklists are larger and easier to tap.
- [user] The "no pacts" text on the iPhone home screen is easier to read.
- [app] (PRs #509, #510, #511) HAB-508: accessibility gaps outside the HAB-187 scope — labelled icon-only controls on Android (tooltips) and iOS (Semantics), 44pt/48dp checklist tap targets, iOS onSurfaceVariant text colours; new l10n keys closeTooltip, pactDetailEditTooltip, scheduleRemoveEntryTooltip.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-517: `pact_list_view_model_test.dart` used hardcoded December 2026 "future" showup dates that went stale on 2026-12-05 and turned CI red; switched to year-2099 dates like the neighbouring tests.
- [wip] (PR #510) HAB-508 WU2: iOS icon-only buttons get screen-reader labels via Semantics (pact-detail edit, close on creation/edit, legacy schedule remove x3), reusing WU1's l10n keys.
- [wip] (PR #509) HAB-508 WU1: Android icon-only buttons get tooltips (pact-detail edit, close on creation/edit/break, legacy schedule remove x3) + new l10n keys closeTooltip, pactDetailEditTooltip, scheduleRemoveEntryTooltip (en/fr/de/ru).
- [ci] (PR #507) HAB-506: CI pinned to Flutter 3.44.0 — unpinned `stable` picked up a release that flags 375 deprecation infos in `flutter analyze` and failed the `test` job on every PR.
- [meta] (PR #504) HAB-490: Habit Loop's PM tool moved from Linear to GitHub Issues (`pm = "github"`; HAB-N > 281 = GitHub #N, ≤ 281 = Linear archive; `state:*`/type/`priority:*` labels; open Linear tickets migrated; skills, workflows and the session hook de-Lineared).
- [test] (PR #485) GH-476 WU9 (final): remaining scenarios migrated to robots, transitional harness delegates removed; integration scenarios now drive the UI through screen robots (WU1–WU8: PRs #477–#484).
- [wip] (PR #484) GH-476 WU8: onboarding, name and kebab scenarios migrated to robots (`OnboardingRobot` swipes/language picker, `DashboardRobot` kebab/About/language helpers, `BaseRobot.selectLanguage`).
- [wip] (PR #483) GH-476 WU7: checklist scenarios migrated to robots (`ChecklistRobot`, `ShowupDetailRobot` run-checklist helpers, `PactDetailRobot.scrollToBottom`, `BaseRobot.backgroundAndResume`).
- [wip] (PR #482) GH-476 WU6: timeline + showup detail scenarios migrated to robots (`ShowupDetailRobot`, `TimelineRobot` milestone helpers, `PactDetailRobot.scrollToTop`); keyboard-only note-field tap removed.
- [wip] (PR #481) GH-476 WU5: break scenarios migrated to robots (`BreakRobot`, `TimelineRobot`, `PactDetailRobot` start/resume helpers, `DashboardRobot` panel filter helpers); keyboard-only post-entry wait removed.
- [wip] (PR #480) GH-476 WU4: pact chain and archive scenarios migrated to robots (`PactDetailRobot` chain-link/archive helpers, `PactWizardRobot.swipeToSummary`/`habitNameText`, `DashboardRobot` archived-row helpers).
- [wip] (PR #479) GH-476 WU3: pact note and stop-pact scenarios migrated to `PactDetailRobot` (`scrollToNoteField`/`enterNote`/`tapSaveNote`/`stopPact`); keyboard-only tap/settle removed from note entry.
- [wip] (PR #478) GH-476 WU2: pact wizard robot (`h.wizard`/`h.editWizard`) plus pact-detail edit/scroll helpers and `DashboardRobot.expandPactsPanelViaSummary`; create/edit pact scenarios migrated, dead keyboard-workaround waits removed.
- [wip] (PR #477) GH-476 WU1: test-robot foundation — `BaseRobot` + `DashboardRobot`/`PactDetailRobot`/`OnboardingRobot` under `integration_test/robots/`, exposed as `h.dashboard`/`h.pactDetail`/`h.onboarding`; harness nav helpers became one-line delegates; wait primitives moved to `integration_test/primitives.dart`; pact-detail list finder scoped by key prefix (the bare `ListView` finder also hit the pacts panel).
- [test] (PR #475) GH-474: scenarios now register flutter_test's fake keyboard (TestTextInput) per test in AppHarness.create — the real IME stayed attached and its stale updates reverted tester.enterText, causing CI-only text-entry flakiness (pact note, display name). Also fixed stop_pact_flow_test tapping "Stop Pact" just past the viewport edge. Robots migration split to GH-476.

## [0.62.0] — 2026-10-12 (PR #473 merged)

### Added

- [user] You can link a pact to a checklist from the Checklister app. Each showup of that pact then asks you to run the checklist before you can mark it done.
- [user] If you start the checklist before the showup's time is up, you get 15 extra minutes to finish it before the showup counts as missed.
- [user] Siri won't mark a showup done until you've run its checklist in the app.
- [app] (PR #473) GH-464 WU7 (final): Siri checklist gate — `VoiceChecklistGate.swift` (mirrors `ChecklistGate.resolve`; missing v8 tables read as no link) checked in `MarkShowupDoneIntent.markAndLog` before every write, logging `voice_mark_done_resolved.outcome=blocked_checklist_linked`; `VoiceRemoteConfigBridge` mirrors the release-gated `checklister_integration_enabled` into `UserDefaults`; the flag now defaults to `true`, release-gated to 0.62.0 (pinned off in `TestRemoteConfigDefaults` so unrelated tests keep their layout). Design round: the pact-detail Checklist section is a name-left/actions-right row with an empty state, crossfades on link/change/remove and collapses with `AnimatedReveal` when the pact stops; "Run checklist" no longer flashes grey while "Mark as failed" saves. The feature itself shipped across WU1–WU6b (PRs #466–#472).

## [Unreleased]

- [wip] (PR #472) GH-464 WU6b: late-finish exemption — a pending showup whose checklist run started inside its window is not auto-failed until 15 minutes after the window closes (showup detail load and dashboard `auto_fail_sweep`, runs batch-fetched via `ChecklistService.lateFinishExemptIds`; a failed lookup falls back to the plain sweep), S11 scenario filled.
- [wip] (PR #471) GH-464 WU6a: run-finished callback — `ChecklistService.applyRunResult` (only a matching unfinished run is finished; spoofed/duplicate callbacks ignored), showup detail reloads in place or opens (cold start) with "Mark as done" unlocked, one-shot unsuccessful-run dialog on iOS/Android, `checklist_run_finished` event, l10n in EN/FR/DE/RU.
- [wip] (PR #470) GH-464 WU5: showup-detail checklist gate — `ChecklistService.startRun` (run recorded before Checklister opens) and `statusFor`, "Run checklist" replaces "Mark as done" on iOS/Android while a run is required (re-derived when Checklister is installed/uninstalled on resume), could-not-open error, `checklist_run_started` event and `showup_marked_done.checklist_outcome`, l10n in EN/FR/DE/RU.
- [wip] (PR #469) GH-464 WU4: pact-detail Checklist section — `ChecklistService` (select/change/remove, stale-callback and idempotency guards), own view model and iOS/Android section widgets (hidden unless `checklister_integration_enabled` is on and Checklister is installed; active pacts only), selection callbacks wired into `ChecklisterCallbackListener` with a refresh signal, `pact_checklist_selection_started`/`linked`/`unlinked` events, l10n in EN/FR/DE/RU.
- [wip] (PR #468) GH-464 WU3: incoming `habitloop://` links — `IncomingLinkService` over `app_links` (`uriLinkStream` only), pure Checklister callback parser (`habitloop://checklist/selected` and `/run-finished`; malformed/foreign links rejected), duplicate-delivery filter, `ChecklisterCallbackNavigator` skeleton with no-op handlers, `habitloop` URL scheme on iOS/Android, Flutter built-in deep linking disabled on both.
- [wip] (PR #467) GH-464 WU2: outbound Checklister gateway (`ChecklisterGateway` via url_launcher, `checklister://select`/`run` link builders), installed check re-probed on app resume (`ChecklisterInstallWatcher`), `checklister_installed` user property, iOS `LSApplicationQueriesSchemes`/Android `<queries>` declarations, kill-switch `checklister_integration_enabled` (default false + release-gated until WU7).
- [wip] (PR #466) GH-464 WU1: Checklister link/run persistence — domain models (PactChecklistLink, ChecklistRun, ChecklistGate, ChecklistRunDerivation), SQLite + in-memory repositories, schema v8 with two local-only tables cleaned up by AFTER DELETE triggers.
- [meta] (PR #458) HAB-278 WU17: /onboard output resources for Habit Loop
- [meta] (PR #456) HAB-165: knowledge note capturing CheckLister's findings and proposed YAB/Habit Loop improvements; follow-ups HAB-278/HAB-279/HAB-280.
- [meta] HAB-266: audited `docs/knowledge/notes/BOOKMARKS.md` usage — 29 bookmarks, 170 note associations across 104 notes, 7 (24%) used on only one note, no true duplicates found. Decided to leave `/debrief` step 4's bookmark-proposal gate as-is; the existing quarterly heavy-`/checkup` dimension 9 ("Knowledge-corpus bookmark health," HAB-221 WU3) already covers pruning.
- [meta] HAB-253: adopted ADR-0009 — recommend a grep-based "oracle" Q&A skill over docs/skills/notes (no vector DB, mirrors the `/research` pattern), rejecting wikilink-style backlink adoption and a generated doc-graph as poor fits for this repo's solo-developer, CLI/agent-first workflow. Follow-up implementation tracked as HAB-273.
- [meta] HAB-255: adopted ADR-0008 — a "Brief" Linear ticket state before In Progress for multi-session/multi-day pre-implementation scoping; rejected a separate "Debrief" state as unsupported by precedent and not addressing the actual multi-day-visibility gap. `docs/workflows/FEATURE.md`/`RESEARCH.md` cross-reference the new state; adding it to the Linear team's workflow itself is a manual step, not part of this PR.
- [meta] HAB-268: added `.claude/hooks/break_reminder.sh` — a `UserPromptSubmit` hook that nudges a short break every ~20 minutes of active session time (20-20-20 rule), complementing the existing nightly working-hours block. Standing per-machine toggle via `.claude/break_reminder.env` (gitignored); wiring it into `.claude/settings.local.json` is a manual per-machine step (see PR #448) — the hook does nothing until wired in.
- [meta] HAB-274: backported harness fixes surfaced retrofitting mordovorot onto the `yuriys-agentic-boyz` template (also fixed upstream, YAB PR #13) — new `skills/shared/git-cli-safety.md` fragment (heredoc/backtick mangling in `git`/`gh` commands) referenced from `review-architecture`, `audit-code`, and `ship`; `calibrate`'s stub-formats resource gets a placeholder-check step before spawning; `calibrate` itself now cross-checks `docs/MODEL_TIERS.md`'s capability map against `skills/*/*/SKILL.md` on disk; `MULTI_WU.md` documents the `[Unreleased]` target for intermediate-WU `[wip]` entries and calls out the final-WU debrief-before-merge approval-order inversion explicitly.
- [meta] HAB-276: adopted ADR-0010 — sync template updates via plain-git diff-and-apply workflow (Copier's core idea, no new dependency), scoped to template-owned paths with agent-driven conflict resolution. Strategy evaluated against `docs/CONSTRAINTS.md`; precedent surveyed (git subtree/submodule, Copier, cruft, Yeoman, framework-native patterns).
- [meta] (PR #457) HAB-278 WU16: port the /onboard skill and onboarding gate from YAB; session_start defers to /onboard until the clone is marked.
- [meta] (PR #459) HAB-278 WU18: README refresh
- [meta] (PR #460) HAB-278 WU24: port YAB onboarding remote/README/CHANGELOG handling and the skill_router context guard; session start reads [providers].pm
- [meta] (PR #461) HAB-278 debrief: cross-repo rollouts become a parent ticket with one child ticket per repo (MULTI_WU.md guideline 4)
- [test] (PR #465) GH-464: Scenario-WU — 11 TODO-only integration scenario stubs for the Checklister checklist link and run flows (checklist_link_flow_test.dart, checklist_run_flow_test.dart); also glossary terms, analytics catalogue entries, ARCHITECTURE.md planned section, and the GH-464 knowledge note with Research-WU findings.

## [0.61.1] — 2026-09-08 (PR #447 merged)

### Changed

- [user] The welcome screen where you enter your name now matches the rest of the app's look and feel.
- HAB-272: EnterNamePageIos/EnterNamePageAndroid now set backgroundColor explicitly to theme.colorScheme.surface (iOS previously fell back to CupertinoColors.systemBackground); added EnterNameIllustration (assets/enter_name/wave_hello.svg), sized to match the onboarding carousel's own illustrations (200×150).

## [0.61.0] — 2026-09-08 (PR #445 merged)

### Added

- [user] You can now ask Siri what's on your to-do list today, or tell it to mark a habit done — no need to unlock your phone.
- HAB-269 (WU2): feature flag wiring (voice_mark_done_enabled flipped true), Darwin-notification dashboard refresh bridge, native Firebase Analytics calls, pact_breaks/window-end filters and native notification cancellation closing WU1's must-close gaps.

## [0.60.2] — 2026-09-08 (PR #444 merged)

### Changed

- [app] HAB-269 (WU1): native iOS App Intents data layer — VoiceShowupStore/VoiceShowup sqlite access, TodaysShowupsIntent/MarkShowupDoneIntent matching/confirmation flow, HabitLoopShortcuts registration. Gated behind voice_mark_done_enabled (defaults false; WU2 enables).

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [meta] HAB-251: research concludes — keep the fixed nightly clock-window block as-is, add a complementary next-request-triggered break reminder (ADR-0007); follow-up ticket HAB-268 filed for implementation; `research` skill's evidence-gathering instructions tightened (per-sub-question search passes, fewer snippet-only citations)
- [meta] (PR #442) HAB-200: logged a follow-up note about the ship subagent's mid-skill self-escalation attempt
- [meta] (PR #441) HAB-200: research concludes — adopt the "test robot" pattern incrementally starting from the next flaky-file fix, plus a centralized widget-Key file (ADR-0006)
- [test] HAB-258: fixed four confirmed races in `pact_note_flow_test.dart` causing intermittent `scenarios.yml` failures on the pact-note/timeline write-through scenarios — an ambiguous save-button-disabled poll that returned before the async write actually landed, missing settles after scrolling the note field and the Save button into view (hit-test misses on CI's slower/short-viewport Android emulator), and a silent wait-timeout that masked a real failure as a confusing downstream error. Residual CI-timeout-only flakiness at two spots split off to HAB-267.
- [ci] HAB-264: `release.yml` now serializes runs that build/tag on `main` (push or `workflow_dispatch` against `refs/heads/main`) via a `concurrency` group, so two merges landing close together can no longer both read the same highest `version-*` tag and resolve the same build number. Caught live when PR #435 (0.60.0) and PR #436 (0.60.1) raced and both resolved build number 192.
- [test] HAB-265: fixed `notification_navigation_flow_test.dart` assertions left stale by HAB-263 — the dashboard tile now shows "Planned" (uiState-based text) instead of "Pending" (raw domain status) for a not-yet-started showup, and the test still checked for the old text.
- [ci] HAB-205: added a hard 20-minute wrapper-level `timeout -k 1m` around the `flutter test` invocation for integration scenarios (CI's `run-scenarios` composite action and the local `/run-scenarios` skill, with a `gtimeout` fallback for macOS) — the test framework's own `--timeout=300s` bounds a single test, not the whole process, so a genuinely stuck run (e.g. a runaway fixture date range, seen in HAB-202) previously sailed past it silently instead of failing fast with a clear signal. A killed run also now skips the scenarios badge update, so a timeout can't publish a misleadingly green badge from truncated results.

## [0.60.1] — 2026-09-02 (PR #436 merged)

### Fixed

- [app] HAB-229: debug seed data re-run now cancels OS notifications scheduled for deleted pacts, preventing stale reminders from firing after seed reset

## [0.60.0] — 2026-09-02 (PR #435 merged)

### Added

- [user] Todo list now shows a filled amber clock icon for in-progress showups instead of the outline circle, matching the calendar and showup details
- [app] HAB-263: refactored todo-list icon and status-text logic to use `ShowupUiState` consistently instead of mixing UI state (for icons/colours) with domain status (for text labels), and unified to a `switch` expression over enum states instead of nested ternaries for improved readability

## [0.59.0] — 2026-09-01 (PR #429 merged)

### Added

- [user] You can now enter your first name (skippable) the first time you open the app, or add or change it anytime from the ⋯ menu.
- [user] Once you've added your name, it shows up in your dashboard greeting, your onboarding welcome, and your reminder notifications.
- [app] HAB-232 (WU10, final): fixed `scenarios.yml` CI flakiness surfaced by WU7's dispatches — a shared test-harness RC-override helper was missing a key, causing 9 scenarios across 5 unrelated files to render the wrong screen. No production code touched by this WU specifically; the user-facing feature itself (display-name personalization) was completed across WU1–WU9 (PRs #414, #417, #418, #420, #421, #423, #425, #426, #428).

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-259: fixed a latent time bomb in `pact_detail_view_model_test.dart` — its shared `_pact` fixture hardcoded `endDate: DateTime(2026, 9, 1)` with no pinned "now", so once wall-clock time caught up to that date the pact silently auto-completed mid-test (breaking two tests that assumed it stayed active; several others kept passing while silently running against the wrong pact status). Pinned `pactDetailNowProvider` as a default override inside the file's shared `_makeContainer` helper, covering every call site at once. No production code touched.
- [meta] HAB-257: aligned `implement` skill to auto-start review loop once PR opens, matching `FEATURE.md` documented default (PR #419 merged).
- [test] HAB-232 (Scenario-WU): integration scenario stubs for display-name personalization (`integration_test/display_name_flow_test.dart`) — EnterNamePage on fresh install, permanent skip, pre-fill from existing local data, changing the name via the ⋯ menu, personalized onboarding/dashboard copy, and personalized reminder notification text. No driver code yet.
- [wip] HAB-232 (WU7): Personalized notification titles — reminder, deadline, hurry-up, and welcome-back notifications now include the user's first name when one is on file. Flips `display_name_personalization_enabled` to `true` (release-gated to 0.59.0 via `FeatureFlags`). Removed dormant EXP-001 (notification-text-urgency) experiment code and RC dispatch (PR #425). No user-visible change yet (flag stays off in 0.58.0).
- [wip] HAB-232 (WU2): Firestore sync wiring for user profile — `FirestoreClient` methods (`getUserProfile`/`upsertUserProfile`), `SyncMapper` integration, and updated `SyncService`/`FirestoreSyncService` to push/pull the profile alongside pacts and showups. Synced via the existing machinery; no user-visible change yet.
- [wip] HAB-232 (WU3): displayNameProvider + personalizedNameProvider, RC kill-switch (default `false`), FeatureFlags, startup seed via AppContainer.overrides, AnalyticsService.setUserProperty property-setting (PR #418). No user-visible change yet (flag defaults off, no UI consumers until WU4–WU7).
- [meta] HAB-256: removed the `block-main-writes.sh` PreToolUse hook — redundant with `.git/hooks/pre-push` (the actual airtight backstop against direct pushes to `main`) and had a false-positive bug when a subagent ran from a git worktree, false-blocking every commit on a correctly-checked-out feature branch.
- [wip] HAB-232: Change Name dialog's Save button no longer stays disabled on an empty field — clearing the field and saving now removes the stored name, instead of being blocked. Still gated behind `displayNamePersonalizationEnabled` (off until WU7), so no user-visible change yet.
- [wip] HAB-232 (WU8): EnterNamePage visual redesign — bottom-anchored Continue/Skip buttons, centered content and text, underline text field (thickens on focus) replacing the boxed border, and an animated slide transition into onboarding (PR #426). Still gated behind `displayNamePersonalizationEnabled` (off until WU7), so no user-visible change yet.
- [wip] HAB-232 (WU9): moved the personalized dashboard greeting from a standalone header row into the app bar/nav bar title itself ("Hi {name}" replaces "Dashboard" when a name is on file), removing WU6's separate greeting row and its neutral "Welcome back" fallback copy (PR #428). Still release-gated to `0.59.0`, so no user-visible change yet in this release.
- [test] HAB-232 (WU10, final): fixed the `scenarios.yml` flakiness WU7's dispatches surfaced — `integration_test/harness.dart`'s shared `noAutoAdvance` RC override was missing `display_name_personalization_enabled: false`, so every scenario using it (onboarding carousel, sync-on-login, fresh-install keychain fix, language change, FakeFirestoreClient integration) got intercepted by `EnterNameScreen` instead of showing what the test actually expected. No production code touched.
- [test] HAB-260 (WU1): `FakeRemoteConfigService.withTestDefaults(...)` — a new factory that layers a shared `TestRemoteConfigDefaults.all` map underneath any caller-supplied `overrides`, so a future RC flag-default flip no longer needs a grep-and-patch sweep across every test construction site. The bare constructor is untouched and still returns production defaults. No production code touched.
- [test] HAB-260 (WU2): `AppHarness.create` now takes a `remoteConfigOverrides` map instead of a whole `FakeRemoteConfigService`, letting it merge that map into the shared test defaults before constructing the service. All call sites in `integration_test/` updated to pass a map instead (PR #433). No production code touched.
- [test] HAB-260 (WU3, final): migrated the remaining `integration_test/` call sites with inline `extraOverrides` (about screen, create pact, dashboard kebab menu, notification reconciliation, break timeline, pact timeline flows) to the new `remoteConfigOverrides` map, and added a guard test asserting nothing under `integration_test/` overrides `remoteConfigServiceProvider` directly, so the old footgun pattern can't silently return (PR #434). WU4 (optional widget-test cleanup) dropped per plan. No production code touched.

## [0.58.0] — 2026-08-28 (PR #412 merged)

### Added

- [user] Reminders for a paused pact are now automatically restored when the pause expires, without requiring any action from you.
- [app] HAB-254 (WU3, final): wired `NotificationReconciliationService.reconcile()` to three triggers via `AppLifecycleReconciler` (`lib/slices/reminder/ui/generic/`, wrapping the app tree in `main.dart`) — a one-shot cold-start pass, app foreground, and a new `SyncService.pullCompleted` broadcast stream (emitted by `FirestoreSyncService` at the end of every non-aborted `pullRemoteChanges()`). A shared `ReconciliationThrottle` (re-entrancy lock + 30s minimum interval) keeps the triggers from overlapping or thrashing. Notifications now self-heal drift (stale on-break state, missed reschedules) automatically instead of only on the next explicit scheduling call.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [ci] HAB-252: `release_notes.py` now actually calls `_clean_bullet`/`_should_skip` on every `[user]`/`[trivial]` bullet, so `HAB-XX`/`PR #N`/`WU` references and dev-only status lines are stripped from "What's New" text as `docs/VERSIONING.md` already claimed. Fixed a stray leading `: ` left behind when a bullet started with `HAB-XX: `. Added regression tests.
- [ci][meta] HAB-247: sealed `## [Unreleased]` batches now surface their `[trivial]` bullets in "What's New" once a later release seals them (`heading_boundaries.py`/`release_notes.py`), and `ship` gains `--release-now` to route a `[trivial]`-only entry to its own numbered heading instead (WU2 of 2, final).
- [wip] Recognize [trivial] as a valid CHANGELOG tag with build-gating support (HAB-247, WU1 of 2)
- [ci][meta] HAB-250: `scripts/notes/index.py` now scopes note discovery to git-tracked (or staged) files via `git ls-files`, instead of globbing the filesystem — an untracked `.md` file in `docs/knowledge/notes/` can no longer leak into the regenerated `INDEX.md` and fail CI's `--check` step (recurrence of HAB-248). `/note` and `/debrief` updated to stage a new note file before regenerating, and `/note` now commits it — otherwise the fix itself would flip the failure the other way.
- [wip] HAB-220 (WU1): added `scripts/docs/context_cost.py` to measure the fixed (always-loaded) vs. variable (per-skill) token cost of this project's `@`-include convention; recorded the baseline in `docs/knowledge/notes/HAB-220.md`. Merged `AGENTS.md`'s duplicate "Documentation"/"Slash commands" skill tables into one, added the previously-unindexed `skills/shared/*.md`, and fixed two bare-filename references that read as broken paths.
- [wip] HAB-220 (WU2): extracted CI/CD pipeline mechanics (job graph, manual-dispatch inputs, granular dispatch workflows, TestFlight distribution/What's-New, secrets/variables tables) out of `docs/VERSIONING.md` into a new `docs/CI_PIPELINE.md`; `VERSIONING.md` now covers only versioning rules (semver, build numbers, CHANGELOG tags, release-note content rules). Updated cross-references in `AGENTS.md`, `docs/workflows/FEATURE.md`, and `README.md`.
- [wip] HAB-220 (WU3): `AGENTS.md` now only unconditionally `@`-includes `docs/workflows/FEATURE.md`; `TROUBLESHOOT.md`/`RESEARCH.md`/`POSTMORTEM.md` are read on-demand by their trigger condition instead of loaded every session. Extracted the Multi-WU appendix (absorbing `skills/shared/wu-splitting-guidelines.md`) into a new `docs/workflows/MULTI_WU.md`, linked from `FEATURE.md` rather than inlined.
- [meta] (PR #407) HAB-220 (WU4, final): de-duplicated the In-QA path-pattern list (single-sourced to `skills/shared/project-config.md`) and the CHANGELOG tag taxonomy (single-sourced to `docs/VERSIONING.md`). Trimmed redundant explanations from `ship/SKILL.md` and `changelog-tags.md`, collapsed `changelog-tags.md`'s tag-taxonomy table to a bullet-syntax reference. Completed the Checklist-WU with ≈38% fixed token cost reduction.
- [test] HAB-254 (Scenario-WU): integration scenario stubs for the notification reconciliation sync mechanism (`integration_test/notification_reconciliation_flow_test.dart`) — break-elapsed restore, active-break non-interference, sync-pull trigger, idempotence, and kill-switch coverage. No driver code yet.
- [wip] HAB-254 (WU1): extracted `ReminderPlanner` — a pure desired-set computation — out of `ReminderSchedulingService` (`lib/slices/reminder/application/reminder_planner.dart`, `planned_reminder.dart`), behaviour-preserving. `ReminderSchedulingService` now resolves locale/remote-config context, delegates to the planner, then applies the plan and logs analytics. No functional change; sets up WU2's reconciliation diff to reuse the same planning logic.
- [wip] HAB-254 (WU2): added `NotificationReconciliationService` (`lib/slices/reminder/application/notification_reconciliation_service.dart`) — loads active pacts/showups/breaks, computes the desired notification set via `ReminderPlanner`, diffs it against `NotificationService.getPendingNotifications()` by id, and schedules whichever notification kind is missing / cancels a showup only when it's genuinely no longer eligible for any notification (done/failed or now on-break) — a showup merely in progress keeps its pending deadline/hurry-up. iOS's 64-notification budget is now shared across pacts in one run instead of each pact independently claiming 64. Added the `notification_reconciliation_enabled` kill-switch (default `true`) and the `notifications_reconciled` analytics event, logged only when a run actually changes something. Extracted `ReminderLocaleResolver` so locale resolution has one shared path (`ReminderSchedulingService` also updated to use it). Wired a provider (`notificationReconciliationServiceProvider`); no trigger calls `reconcile()` yet — that's WU3.
- [wip] HAB-232 (WU4): EnterNamePage (skippable first-launch page for fresh installs), isNameEntryShown onboarding preference flag, display_name_entry_completed analytics event, enter_name screen view (PR #420).
- [wip] HAB-232 (WU5): "Change name" menu entry and dialog (iOS + Android), display_name_changed analytics event, change_name screen view (PR #421).
- [wip] HAB-232 (WU6): personalized onboarding slide 0 title and a new dashboard greeting header, both reading `personalizedNameProvider` and falling back to existing neutral copy when no name is on file. No user-visible change yet (flag still defaults off until WU7).

## [0.57.0] — 2026-08-23 (HAB-246, WU4 of multi-WU, final)

### Added

- [user] Added a hurry-up reminder — a friendly nudge shortly before a pending showup's window closes, so you don't miss the chance to mark it before it auto-fails.
- [app] HAB-246 (WU4, final): debug screen fix for the hurry-up notification's fire-time classifier (`pending_notifications_view_model.dart` — was falling through to the reminder formula, showing a wrong time); `hurry_up_notification_enabled` flipped to `true` now that the feature is complete end-to-end.
- [app] HAB-249: debug RC overrides screen now shows a flag's minimum app version (e.g. "since 0.53.0") when one is registered in `RemoteConfigDefaults.releaseVersions` — surfaced live while device-testing HAB-246's flag flip.

## [0.56.2] — 2026-08-19 (PR #394 merged)

### Changed

- [user] Tidied up the wording on the "welcome back" notification after a break.
- [meta] HAB-245: introduced `[trivial]` CHANGELOG classification and fast-path workflow for content-only changes (docs/workflows/FEATURE.md, docs/VERSIONING.md)

## [0.56.1] — 2026-08-16 (PR #382 merged)

### Fixed

- [user] Notifications after breaks now appear at the right time with the correct message.
- HAB-234 (WU2, final): dashboard-triggered welcome-back reconciliation catches stale reminders synced from other devices or lingering from earlier breaks' failed cancellation sweeps; fixes two latent bugs in periodic vs. one-shot call contexts (derived target status check, same-day `now` normalization).

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [wip] (PR #399) HAB-246 (WU3 of multi-WU): hurry-up notification behavioural core — `ReminderSchedulingService` eligibility rule (duration >= 3x hurry_up_time), fire-time gate, and the iOS 64-request budget reworked to spend chronologically by actual per-showup cost instead of a fixed divisor. `NotificationsScheduledEvent` gains `hurry_up_count`. `hurry_up_notification_enabled` still defaults to `false`; flips in WU4.
- [wip] (PR #395) HAB-246 (WU1 of multi-WU): hurry-up notification foundations — RC keys (`hurry_up_time_in_minutes`, `hurry_up_notification_enabled`), ID formula and classifier, l10n strings (4 locales), notification text builder. No scheduling, cancellation, or eligibility logic yet.
- [wip] (PR #396) HAB-246 (WU2 of multi-WU): hurry-up notification transport layer — `NotificationService.scheduleHurryUpNotification` contract + implementations, cancellation extended to the new ID. No eligibility rule or `ReminderSchedulingService` wiring yet.
- [meta] (PR #397) HAB-248: regenerated `docs/knowledge/notes/INDEX.md`, dropping two orphaned references to a never-committed note file that were blocking CI's `test` job on every PR since HAB-246 WU1's ship.
- [meta] (PR #393) HAB-240 (research-only, debrief): release-batching research — solo dev + AI agents vs. hypothetical small team, Linear Milestone/Project/Cycle feature fit, impact on existing `[Unreleased]` batching model. Findings: current per-PR `/ship` model is solid for solo dev; small-team scale adds friction (release notes aggregation, duplicate version-bump safety check, partial-merge handling) addressable via a batching layer, but no precedent found that justifies building one today. ADR-0005 captures the decision to stay with per-PR releases for now.
- [ci] HAB-239: `scripts/design_system/lint.py` also enforces `AppTypography` token usage — flags a raw `TextStyle(...)` literal whenever its properties (fontSize/fontWeight/fontStyle/letterSpacing/height/fontFamily) exactly duplicate an existing token, so a call site that should be sharing a token can't silently drift back to a hand-rolled duplicate. Deliberately narrower than the spacing check: `AppTypography`'s own doc comment calls out that genuinely one-off styles are meant to stay raw, so only exact token duplicates are flagged, not every raw literal. Caught and fixed 3 pre-existing duplicates (`emphasis`, `caption`, `valueEmphasis`) as part of landing a clean baseline. Same CI wiring point as HAB-189 (`.github/actions/run-tests/action.yml`), same `typography_allowlist.txt` suppression convention.
- [ci] (PR #387) HAB-189: `scripts/design_system/lint.py` enforces `AppSpacing` token usage in `EdgeInsets`/`SizedBox`/`Padding` constructors at CI lint time — blocks raw numeric spacing literals (with allowlist exceptions for fixed dimensions like icon sizes). Wired into `.github/actions/run-tests/action.yml` alongside existing CHANGELOG and notes-index checks. Prevents backsliding on HAB-187's one-time spacing sweep to tokens.
- [meta] (PR #386) HAB-184: `dead-code-check`'s orphaned-test-file detector now exempts files that are relatively-imported from other test files or path-referenced in CI/skill files — fixes 3 false positives: `test_runner.dart` (referenced in `.github/actions/run-scenarios/` and `skills/run/run-scenarios/SKILL.md`), `language_change_flow_test.dart` and `onboarding_carousel_flow_test.dart` (relatively-imported into `test_runner.dart`). High-confidence bucket (all-missing `package:habit_loop` imports) unaffected. 6 unit tests added; live runs confirm no false positives remain.
- [meta] (PR #385) HAB-223: `ship` now rebases onto `origin/main` as its very first action (step 2), then regenerates `docs/knowledge/notes/INDEX.md` right before the final commit (step 8). Enforces "rebase before merging" guidance non-optionally, and closes the exposure window for stale-but-valid auto-merges on the notes index in the normal `ship`-mediated merge path.
- [wip] (PR #381) HAB-234 (WU1): stateless welcome-back-reminder reconciliation in PactBreakService — fixes a later break's cancellation sweep missing an earlier break's unpersisted welcome-back target. WU2 (dashboard-triggered reconciliation, multi-device staleness fix) still to come.

## [0.56.0] — 2026-08-15 (PR #380 merged)

### Added

- [user] When returning from a break, your first reminder back includes a special "welcome back" message instead of the standard reminder text.
- [app] New feature toggle `break_welcome_back_notification_enabled` (default enabled) to control welcome-back reminder text.

### Changed

- [user] Reminder notification titles have been improved for clarity.

## [0.55.2] — 2026-08-15 (PR #379 merged)

### Added

- [app] HAB-228: debug pending-notifications viewer screen — diagnostic tool for visualizing pending OS notifications and their scheduled fire times.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [meta] (PR #378) HAB-222 (WU2, final): opt-in HTML backlog view wired into `summarize`. `LinearProvider.format_context` stays pure markdown; new `render_backlog_view` method (gated by `render_html_view: true` frontmatter flag) renders/writes/opens a sortable HTML table (`backlog.local.html`) as a side effect — only `summarize` sets the flag, so `draft-scenarios` (which also declares `context: linear`) is unaffected. `docs/ARCHITECTURE.md` and `skills/manage/summarize/SKILL.md` updated. Review caught shared-method side effect leaking to all `context: linear` callers, silently-swallowed misconfiguration (now warns to stderr), and doc/code drift.
- [wip] (PR #376) HAB-222 (WU1): new `scripts/skill_router/providers/linear/html_view.py` renders the Linear backlog as a self-contained, sortable HTML table (`render_backlog_html`/`write_backlog_html`/`open_in_browser`) — fully tested but intentionally unwired; `/summarize` behaviour is unchanged until WU2 wires it in. `ISSUES_QUERY` gains a `url` field (per-issue link for the `#` column) and a fix for a filter bug found live: the `nin` exclusion listed `"cancelled"` (British spelling) instead of Linear's actual `"canceled"` enum value, so canceled/abandoned issues were never actually excluded from any backlog fetch — 8 of 34 issues in one live run. `first_line()` and a new `active_milestone()` extracted from `context.py` so the chat and HTML renderers share truncation/milestone-selection logic instead of drifting. `backlog.local.html` added to `.gitignore` ahead of WU2's wiring.
- [wip] (PR #373) HAB-221 (WU2): one-time corpus backfill of `docs/knowledge/notes/` — a single read-through of all 65 existing notes produced a 21-term emergent bookmark vocabulary (`BOOKMARKS.md`), applied to every note's frontmatter via `scripts/notes/index.py --apply-bookmarks`. Top recurring themes: `debugging-methodology`, `multi-wu-scope`, `planning-gaps` (10 notes each), `ci-flakiness` (9). `INDEX.md` regenerated.
- [wip] (PR #371) HAB-221 (WU1): new `scripts/notes/index.py` generates and validates a tagged table of contents (`INDEX.md`) over `docs/knowledge/notes/` — each note's `bookmarks:` frontmatter is checked against a hand-authored `BOOKMARKS.md` allow-list, distinguishing a missing key (not yet reviewed) from an explicit `bookmarks: []` (reviewed, nothing noteworthy). `--apply-bookmarks` does the one-shot corpus backfill, landing in WU2.
- [meta] (PR #370) HAB-217: new `skills/manage/draft-release-notes/` skill (invoked automatically from `ship` step 2) drafts plain-language `[user]` CHANGELOG bullets against a 7-item checklist before technical entries are written — reduces back-and-forth on release notes by grounding bullets in the checklist (understandable, cared-about, no jargon, plain language, right altitude, currently-true, no promotional/CTA language). Includes `user-bullet-checklist.md` resource and `.claude/commands/` stub.
- [meta] (PR #367) HAB-176 (WU1): new `skills/shared/linear-efficiency.md` documents Linear MCP field-selection defaults, a minimum-viable-field-set table, and the fetch-once/reuse-from-transcript convention — plus the finding that MCP tool search (on by default in this Claude Code version) already keeps the 46 unused Linear tool schemas out of context, so the ~12–18k-token fixed-cost estimate in the ticket's original plan didn't hold. `skills/shared/pm-tool-mapping.md` gains a "Default parameters" column.
- [meta] (PR #368) HAB-176 (WU2): `summarize` drops its per-ticket `get_issue` loop (`PLAN.local.md` survey step) for a single `fields`-scoped `list_issues` call. `ship` collapses its two adjacent `get_issue` preconditions into one fetch. `brief`'s duplicate-ticket search now passes explicit `fields`/`includeArchived: false`. Highest-value WU of the ticket — est. ~30k+ tokens off a session start. (WU2 also deleted `summarize`'s live-MCP fallback branch entirely; WU3, below, restored it — see that bullet.)
- [meta] (PR #369) HAB-176 (WU3, final): `analyze`, `plan`, `draft-scenarios`, and `implement` now reuse an issue's full details or plan comment from the session transcript when a preceding step already fetched them this session, instead of unconditionally re-fetching — cuts the up-to six/seven full `get_issue` calls a single ticket's lifecycle could otherwise cost. Also restores `summarize`'s live `list_issues`/`list_milestones` fallback (and its product-vs-process classification) that WU2 had deleted outright — a broken `skill_router` (LM Studio down, missing env vars, or a script bug) was leaving sessions stuck with no backlog and no way around it.
- [meta] (PR #374) HAB-221 (WU3, final): write-time bookmarking added to `/note` and `/debrief` skills; quarterly re-bookmark dimension added to `/checkup heavy`; blocking `--check` step wired into CI (`run-tests` composite action) to prevent `docs/knowledge/notes/` corpus from decaying out of sync. Docs updated (`docs/knowledge/README.md`, `AGENTS.md`). Audits caught and fixed two real bugs: `TEMPLATE.md` missing fail-safe `bookmarks: []` default (would fail CI for any future note created via `/plan`), and `skill_router` config's kill-switch field having three fail-open holes (bare `python3` no `tomllib`, cwd-relative path, untyped string-vs-bool parsing). All three WUs are shipping (WU1 in #371, WU2 in #373, WU3 in #374) — related tickets HAB-223 (merge-race race on `INDEX.md`) and HAB-224 (hardware for local LLM) deferred for follow-up.

## [0.55.1] — 2026-08-10 (PR #365 merged)

### Fixed

- [user] A break on your timeline now always shows as a single entry, no matter how long it was or when it happened.
- HAB-216 (WU2, final): removed the now-dead `isOnBreak`/`breakRationale` fields left over from WU1's `BreakMilestone` migration (#364); updated `docs/ARCHITECTURE.md`/`docs/ANALYTICS_EVENTS.md` to describe the new behaviour. Net -13 LoC.
- [user] The "Take a break", "Stop pact", and "Archive"/"Unarchive" buttons on the pact detail screen are full width again.
- HAB-218: fixed a regression from HAB-206 WU3, which wrapped these buttons in an `AnimatedReveal`-owned `Column` that shrink-wrapped them to text width instead of stretching to the row.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [wip] (PR #364) HAB-216 (WU1): `BreakMilestone` sealed-union member added and `PactTimelineGrouper.groupWithStats` restructured to merge every showup covered by the same `PactBreak` into one timeline entry — tail zone included, and regardless of an explicit `done`/`failed` mark inside the break window. `tailStartIndex` resolved lazily at break-run flush time via a `touchesTail` flag, staying a single forward pass. Both platform pages render the new milestone (new `_BreakLabel` widget, non-tappable). Old `isOnBreak`/`breakRationale` fields left in place (dead but compiling) — removed in WU2, which also flips the CHANGELOG classification to `[user]`.

## [0.55.0] — 2026-08-09 (PR #362 merged)

### Added

- [user] The break screen now shows when the next showup is expected, right below the end date, once its end date would push scheduling past it.
- [user] A break's end date can now be the same day it starts — previously the shortest possible break was two days.
- HAB-215: `PactBreakCreationState.nextShowupAfterEnd` derives the hint from showups fetched via a new `PactBreakService.getShowupScheduledDatesForPact` (keeps the pact-slice UI off another slice's repository); rendered as an `AnimatedReveal`-wrapped caption row (`break-next-showup-hint-row`) between the end-date row and the toggle on both platform pages, freezing its last non-null value while collapsing (mirrors `ShowupDetailContent`'s `_lastOnStartBreak` pattern) so the fade-out shows real text instead of blanking instantly. `setStartDate`'s endDate-bump only fires for an inverted (not merely equal) window; both date pickers' minimum end date dropped from `startDate + 1 day` to `startDate`. `pact_break_started`'s `duration_days` is now inclusive of both endpoints (matching `pact_created`'s convention) — a same-day break reports `1`, not `0`.

### Fixed

- [user] Fixed a break resuming a day too early — a pact now stays on break through the entire day the break was set to end, instead of resuming that same evening. This corrects the on-break status and auto-fail suppression for any unstopped break already saved from before this fix, without needing to recreate it — though a reminder already cancelled for that day, or a break already stopped before this fix shipped, is not retroactively corrected.
- HAB-215: `PactBreak.contains()`/`isResolved()`/`stop()` now treat `plannedEndDate` as naming a whole calendar day (compared against its end-of-day instant) rather than a precise midnight timestamp — fixed at the domain read boundary rather than at write time, so it self-heals breaks already persisted with a midnight `plannedEndDate`. `stoppedAt` (the exact "Resume pact" instant) is unaffected, so an already-stopped legacy break keeps its old (midnight-clamped) window permanently.

## [0.54.3] — 2026-08-05 (PR #361 merged)

### Changed

- [user] Showup detail screen now transitions smoothly — the status badge, action buttons, and all conditional sections (auto-fail banner, Take a Break button, action buttons, note/mark errors, pact-link row) now fade and slide in/out instead of popping abruptly when the showup's state changes. Status badge holds a fixed width so the header row doesn't shift as the label length changes (e.g. "Pending" → "On break").
- HAB-213 (WU3): Reused `AnimatedReveal` and `AnimatedValueTransition` (existing patterns from pact detail screen); `StatusBadge` takes an optional fixed width (`widestOf`), action-button slot moved inside `AnimatedReveal` so gaps collapse cleanly. Added widget tests for mid-animation states and settled-state badge rendering.
- [app] Fixed button color flashing on Mark Done/Mark Failed actions — disabled-state colors are now correctly matched to their enabled counterparts (`onSurface` → `onSurfaceVariant`, tracking the button's disabled state directly instead of snapping on spinner visibility).
- [app] Fixed pact-link row alignment shifting when visible/hidden on break state change.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-213 (WU0): Added stub integration scenarios for the overflow-dot on-break color fix and hiding Done/Failed actions on an on-break showup — `showup_on_break_flow_test.dart` (new) and an addition to `break_flow_test.dart`. Stubs only; `implement` fills in driver code in WU1/WU2.
- [wip] HAB-213 (WU1): Fixed the calendar-strip overflow dot (4+ showups on one day) forcing blue "on break" as soon as *any* showup that day was on break. `ShowupStatusColors.overflowForUiState` now only returns the on-break color when *all* of the day's showups are on break; a mixed day falls through to the existing amber (active)/grey (planned)/green-or-red (resolved) priority logic on its non-break showups alone, same as before on-break entries existed. Rewrote the three unit tests that asserted the old "any on break" rule and added mixed-day coverage (amber, grey, done, failed, empty-list cases) in `showup_status_colors_test.dart` and `showup_status_dots_test.dart`. Makes WU0's `overflow_dot_not_blue_when_only_some_showups_on_break` scenario green.
- [wip] HAB-213 (WU2): Showup detail screen now hides the Mark Done/Mark Failed buttons entirely while the showup is on break — the existing "On break" status badge already carries the state, so no replacement control is shown. `ShowupDetailContent` gates its action-buttons slot on `isPending && uiState != ShowupUiState.onBreak`. Makes WU0's `onbreak_showup_detail_hides_done_failed_actions` scenario green.

## [0.54.2] — 2026-08-04 (PR #359 merged)

### Added

- [app] Debug seed-data screen: added a pact-count stepper (1-10) so testers can choose how many pacts get generated instead of always using the max_active_pacts Remote Config value.
- HAB-214: `DebugSeedDataState.pactCount` (defaulted from `max_active_pacts` RC, clamped 1-10, overridable via `setPactCount`); `SeedSection` gained a `buildCountStepper` slot implemented on both platform pages; `seedLocalPacts`/`seedRemotePacts` now read `state.pactCount` instead of recomputing from RC each call.

## [0.54.1] — 2026-08-03 (PR #356 merged)

### Changed

- [user] The pacts list now shows on-break habits by default.
- HAB-212: `PactListState.breakSelected` default flipped `false` → `true`.
- [user] The "Archived" filter chip on the pacts list is gone — archived pacts are still reachable via the existing "Archived pacts" expandable row.
- HAB-212: removed the `archive-filter-chip` `FilterChip` from `_PactFilterChipsRow` (`lib/slices/pact/ui/generic/pacts_summary_bar.dart`); the pre-existing `_ArchivedPactsSection` expandable row already toggled `showArchived` independently and is unaffected.
- [user] The pacts list's "Done"/"Stopped" counts now spell out how many are archived (e.g. "3 pacts done (2 archived)") instead of silently excluding archived pacts from the total.
- HAB-212: `archivedNote`'s base count now uses the full `doneCount`/`cancelledCount` rather than `count - archivedCount`; `pactsArchivedParenthetical`/`pactsAllArchived` l10n strings reworded to "X archived"/"all archived" across all 4 locales.

## [0.54.0] — 2026-08-02

### Added

- [user] Hopping between a habit's different attempts now feels instant: tapping the previous/next pact link swaps the screen's content in place — no page flip, no loading spinner — with a quick slide/fade instead of a hard cut.
- HAB-206 (WU4, final): `ChainNavigationStripe` (`lib/slices/pact/ui/generic/chain_navigation_stripe.dart`) replaces the plain Previous/Next Pact `TextButton` row with a shared 2-slot (predecessor/successor) widget reused by both platform pages, keeping the pre-existing `pact-detail-previous-pact-link`/`-next-pact-link` keys so `pact_chain_test.dart`'s scenarios needed no changes. A center current-pact chip was part of the original spec but dropped before merge (user call, post-implementation) — it added no information the screen's own title didn't already show. Each slot's content crossfades independently via `AnimatedValueTransition` rather than the whole stripe sliding as one spatial strip, since a slot's identity changes on every navigation regardless of direction — the plan's own pre-approved fallback if a true spatial carousel proved too fiddly. A slot appearing or disappearing (e.g. the chain head gaining a predecessor slot after one hop) now fades/slides in or out the same way instead of popping — caught live by the user testing the chain-head/chain-tail edges, gated on `direction != null` so it never fires on a plain screen load. Fixed a follow-on bug from that same fix: `PactDetailScreen._lastDirection` was never cleared after a transition settled, so ~250ms after every chain-link swap (when `_outgoingSnapshot` clears on its own timer) a slot present both before and after would misread the now-null `previousPact` as "just appeared" and replay its reveal animation a second time — also caught live. `_lastDirection` now clears in the same `setState` as `_outgoingSnapshot`. Removed the now-dead `pactDetailPreviousPact`/`pactDetailNextPact` l10n strings across all 4 locales.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [wip] HAB-206 (WU3): Chain-link navigation on `PactDetailScreen` now animates only the individual values that actually change — habit name, status badge, and each unconditionally-shown stat/timeline tile value — as a small combined slide + fade (250ms, ease-out), direction-aware. Section headers, buttons, dividers, and structurally-conditional rows (e.g. the "Remaining"/"Cancelled" stat cell, the stopped-date tile) stay static/instant rather than animating. New `AnimatedValueTransition` wraps each value; `PactDetailScreen` snapshots the outgoing pact's state for the duration of the transition and passes it down explicitly, so the outgoing/incoming comparison doesn't depend on Element/State identity surviving the swap. The content `ListView`'s own key now stays pinned to the screen's *original* entry pact id (previously the currently-displayed one) so its whole subtree — including `BreakBannerReveal`'s own reveal animation and the notes section — survives a chain-link swap instead of popping in/out; a small invisible marker exposes the currently-displayed pact id to integration scenarios instead. `PactDetailViewModel.load()` and `PactDetailCache` now remember resolved chain-neighbor identities as they're discovered (and warm one hop further in the background) so a chain-link swap along an already-visited branch resolves its own neighbors from memory instead of a fresh DB round trip — this is what actually keeps the swap free of a loading-spinner blink, not just the WU2 bundle prefetch. The `_isAnimating` guard from WU1 still stays set for the full visual transition, not just the data reload. `AnimatedValueTransition` adopts a new `previousChild` from both `initState` and `didUpdateWidget` — with the ListView subtree now stable, most instances survive a swap and only ever see the change via a rebuild, not a fresh Element. While a reload is in flight, the platform pages now render the outgoing pact's own already-loaded content (via `previousState`) instead of a spinner, closing the residual loading-blink gap regardless of cache timing. Widget- and unit-tested; the full `pact_chain_test.dart` integration suite verified passing live on an iOS simulator.
- [wip] HAB-206 (WU3 polish): The Remaining/Cancelled stat cell now crossfades label+value together on any chain-link swap where both pacts show one (previously gated on an unchanged label, which meant it almost never animated for the common active↔stopped hop). `StatusBadge` takes an optional fixed `width`, pinned on pact detail to the widest of the three status labels, so it no longer visibly jumps sideways as the Row relayouts around it growing then shrinking. The stopped-date tile, days-remaining tile, notes section, and archive section now all reveal/collapse via `AnimatedReveal` instead of popping in/out via a bare `if`; the end-date tile's own label ("Ends"/"Ended") now crossfades alongside its value. Root-caused the days-remaining tile rendering narrow and centered (and the notes section's earlier internal-scrolling regression): the `Column` wrapping each revealed section needs `crossAxisAlignment.stretch`, not just `mainAxisSize.min` — `Align` (inside `AnimatedReveal`) loosens the incoming width constraint, and without `stretch` a `min`-sized `Column` shrink-wraps to its content's own intrinsic width instead of filling the row. The archive section's header is explicitly left-aligned via `Align` rather than blanket `stretch`, since stretching would also grow its button to full width, away from its established small-centered-link style. The "Take a Break"/"Stop Pact" section (active-pact-only) gets the same `AnimatedReveal` treatment, `mainAxisSize.min` without `stretch` — same button-sizing rationale as the archive section.
- [wip] HAB-206 (WU3 review fixes): `AnimatedValueTransition` moved from the pact slice to `lib/theme/widgets/` and lost its pact-specific naming (`ChainNavigationDirection` → `SlideDirection`, `kChainNavigationTransitionDuration` → `kAnimatedValueTransitionDuration`) — it has no domain coupling, so it belongs alongside `AnimatedReveal` rather than only reachable from the pact slice. `PactDetailCache.evict()` now also clears the reverse `_successorByPredecessorId` index (previously only the forward `_pactsById` entry was cleared, leaving a stale successor identity reachable via `peekSuccessor` after an evicted pact's neighbor relationship changed). `AnimatedReveal` now ignores hit-testing on its child while collapsing (`visible` just went `false`, value still fading out) so a tap can't land on a lifecycle button (Stop pact, Save note, Archive) that's visually on its way out and act against pact data that's already stale by the time it lands.
- [wip] HAB-206 (WU2): `PactDetailViewModel.load()` now warms `PactDetailCache` for the predecessor/successor pact bundle as a fire-and-forget call, so a subsequent chain-link swap (WU1) hits a warm cache instead of a fresh DB round trip. Unit-tested only — no visible UI change.
- [wip] HAB-206 (WU1): `PactDetailScreen`'s "Previous Pact"/"Next Pact" links now swap the currently-displayed pact in place (`_currentPactId` internal state) instead of pushing a new route, so a single screen instance stays mounted no matter how far the user bounces through a chain — the system back button always exits directly to wherever the screen was originally opened from. Removed the now-unnecessary `cameFromPactId` pop/push disambiguation. Added an `_isAnimating` guard so a second chain-link tap mid-swap is a no-op (data reload today; the WU3 transition animation will extend this same guard). Makes WU0's in-place-swap stub scenarios green and deletes the WU0-restored legacy push/pop scenario group in the same commit — see `docs/knowledge/notes/HAB-206.md`.
- [test] HAB-206: Restored the two original push/pop nav-stack scenarios (deleted by the WU0 stub commit below) as an explicitly-labeled legacy group, alongside the new in-place-swap stubs — the app still ships the push/pop model until WU1 lands, so deleting its coverage early would have left a real gap for an urgent release during that window. Deleted in the same commit that makes the new stubs green.
- [test] HAB-206 (WU0): Rewrote `pact_chain_test.dart`'s two nav-stack scenarios as stubs asserting in-place-swap semantics (single mounted `PactDetailScreen`, no push/pop) instead of the old pop/push model, and added a new stub scenario asserting the back button exits directly to the Pacts List after a single chain-navigation hop.
- [ci] HAB-210: Fixed `version-tag`'s build-number-bump step overwriting a concurrently-merged PR's `pubspec.yaml` version-name bump with a stale value captured at pipeline-start. It now re-derives the version name from the freshly-pulled `pubspec.yaml` instead of trusting `resolve-version`'s pipeline-start output — only the build number is this job's own to advance. `main` had briefly shown this exact corruption (`0.53.2` reverted to `0.53.1`) before a later, independently-triggered pipeline run happened to self-correct it by the luck of race ordering — this fix removes the ordering dependency rather than relying on that luck recurring.

## [0.53.3] — 2026-08-01 (PR #345 merged)

### Fixed

- [test] HAB-211: Replaced bare `waitFor` with `dragUntilVisible` in harness.dart (openPactDetail, openTimeline) — scenario failures on CI's short-viewport Android emulator were caused by list entries sitting below the fold in lazy Slivers that only realize Elements within the viewport + cache extent. Bare `waitFor` polls the Element tree and can never find unrealized widgets no matter how long it waits; `dragUntilVisible` scrolls to make them visible first. Scoped finders to each widget's nearest Scrollable ancestor to disambiguate when the same text (habit name) appears twice on screen. Verified passing on local `API29_CI_Match` emulator and confirmed via live `scenarios.yml` dispatch.
- [app] HAB-211: `PactListViewModel._loadInner` now reads `todayProvider` instead of `DateTime.now()`, matching every other view model in the app that threads an overridable "now" through. This fixes `pact_list_break_chip_filters_to_onbreak_pacts` which was silently ignoring test-override `todayProvider` values for on-break filtering — the pact never evaluated as on-break against real wall-clock time, so it leaked into the wrong filter bucket.
- [meta] HAB-211: Updated TROUBLESHOOT_WORKFLOW.md step 4 to flag CI-dispatch-heavy fix loops explicitly (at ticket start or the moment it becomes apparent mid-ticket) so the user can choose to step away during long-running real-time CI round-trips instead of staying attached.

## [0.53.2] — 2026-07-31 (PR #342 merged)

### Added

- [app] HAB-207: Remote Config feature-flag kill-switches introduced from this point onward can be gated on the app's real running version via a new `RemoteConfigDefaults.releaseVersions` map — flipping a flag `true` in the console can no longer expose an unfinished feature before its intended release actually reaches users. Debug/profile builds and all pre-existing toggles are unaffected. No user-visible behavior change.

## [0.53.1] — 2026-07-31 (PR #343 merged)

### Fixed

- [user] Stopping a pact no longer resets its stats to zero or leaves a stuck "on break" banner when you come back to it later.
- [app] HAB-208: `stopPactTransaction` now only deletes showups scheduled after the stop moment, preserving past showups so stats recompute correctly on reload. `stopPact` now also resolves any active break before finishing, clearing the break banner.

## [0.53.0] — 2026-07-31 (PR #341 merged)

### Added

- [user] You can now adjust and restart a habit that didn't quite work — create a new pact pre-filled from a finished one (same schedule, showup length, and reminder, with a fresh start date) right from its detail screen. Pact detail screens now show links to hop between a habit's different attempts.
- [app] HAB-202 WU4 (final): Added the "Adjust and start again" button to a finished pact's detail screen (bottom action area, gated on no successor existing yet); `PactDetailScreen._onAdjustAndStartAgain` builds the chain prefill via `PactChainService`, seeds the creation wizard via `pactCreationConfigProvider`, and resets scroll position + reloads detail state on return. Added `PactAdjustAndStartAgainTappedEvent` analytics and an optional `source` field on `PactWizardAbandonedEvent`. Regrouped "Previous Pact"/"Next Pact" into a single row under the habit name (shrink-wrapped, `MainAxisAlignment.spaceBetween`) per live UI review, replacing WU3's original split (Next Pact previously lived alone in the bottom action area). Drives all 7 `pact_chain_test.dart` integration scenarios green. Flips the `pact_chaining_enabled` Remote Config default to `true`, completing the feature end-to-end — **note: the live Firebase console value still needs a manual flip to match** (see `docs/knowledge/notes/HAB-202.md`).

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-202: Added `integration_test/pact_chain_test.dart` (5 stub scenarios covering pact chaining — adjust-and-start-again creation with prefill/backlink, root-based default naming, completed-pact eligibility, feature-flag gating, and wizard cancellation), registered in `test_runner.dart`. Plan approval also folded in `docs/GLOSSARY.md` ("Chain (of pacts)"), `docs/ANALYTICS_EVENTS.md` (`pact_adjust_and_start_again_tapped`, `pact_chain_link_tapped`, and enrichments to `pact_created`/`pact_wizard_abandoned`), and `docs/ARCHITECTURE.md` (`Pact.predecessorPactId`, `PactChainService`, `PactRepository.getSuccessor`, schema v6) updates from the approved plan.
- [test] HAB-202 WU0-scenario_correction: Added 2 stub scenarios to `pact_chain_test.dart` covering "Previous Pact"/"Next Pact" navigation-stack behaviour — bouncing between a predecessor and successor pact's detail screens must pop back to the existing page instance instead of pushing a duplicate, so the back stack never grows unbounded. Correction to the plan, made before WU1 started; the underlying nav rule (`cameFromPactId`-based pop-or-push) is implemented in WU3.
- [wip] HAB-202 WU1: Added `Pact.predecessorPactId` (nullable, immutable after insert) through `Pact`, `PactMapper` (`toRow`/`fromRow` only), and `SyncMapper`. Schema migration v6 adds the `predecessor_pact_id` column plus a partial unique index (`idx_pacts_predecessor_pact_id ... WHERE predecessor_pact_id IS NOT NULL`) enforcing "at most one successor per pact" — no self-referential FK, so an out-of-order Firestore pull can't trigger a violation. Added `PactRepository.getSuccessor(pactId)` and a `savePact` successor-uniqueness guard to both `SqlitePactRepository` and `InMemoryPactRepository`. No UI yet.
- [wip] HAB-202 WU2: Added `PactChainService` (default versioned habit name via root-walk, prefilled `PactBuilder` for "Adjust and start again"). `PactBuilder.build` and `PactService.createPactFromBuilder` now accept `predecessorPactId`. `PactCreationState` gained `source`/`predecessorPactId`/`prefillBuilder`, seeded from a new `pactCreationConfigProvider` in `PactCreationViewModel.build()`; `submit()` persists the predecessor link and enriches `PactCreatedEvent` with `source`, `predecessor_pact_id`, and the `*_changed_from_*` diff flags. No UI entry point yet.
- [wip] HAB-202 WU3: Pact detail screen now shows "Previous Pact"/"Next Pact" links, gated behind a new `pact_chaining_enabled` kill-switch (defaults `false` during the WU3/WU4 rollout, flips to `true` at the end of WU4). Tapping a link pops back to an existing page instance instead of pushing a duplicate when bouncing between a predecessor and successor pact, making the two navigation-stack scenarios from WU0-scenario_correction green. Added `PactChainLinkTappedEvent` analytics. Also fixed a sync-conflict gap flagged by WU1's audit: two offline devices independently creating a successor for the same predecessor now resolves via last-write-wins (the losing pact's link is cleared, not the record itself) instead of the losing record silently never landing on other devices.

## [0.52.1] — 2026-07-28 (PR #335 merged)

### Fixed

- [user] Pact list and detail screen no longer show "On break" status for a break scheduled to start in the future — only shows once the break actually begins.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-198: Fixed `break_flow_test.dart`'s `onbreak_showup_not_autofailed_by_sweep_or_late_open` asserting a stale "Pending" status text for an on-break showup — WU5.1 (HAB-195) changed `ShowupUiState.onBreak` to render as "On break" instead, but this WU3-era test was never updated to match, so it had been failing deterministically (not flakily, as previously assumed across several HAB-195 WUs) ever since. Updated the assertion to wait for the correct post-WU5.1 text. Verified passing on both the Android emulator and the iOS simulator.
- [test] HAB-199: Fixed 4 `break_flow_test.dart` failures that were deterministic on the CI Android emulator (short viewport) while passing locally (taller viewport) — `pact-detail-start-break-button` and the pacts-panel's `Cycling` entry sit below the fold in lazy Sliver-backed lists (`ListView`/`SliverList.builder`), which only realize an `Element` for children within the viewport + cache extent. `waitFor` polls the Element tree, so it can never find a widget that hasn't been realized yet, no matter how long it waits; the same is true of a bare `expect` with no preceding scroll. Replaced both patterns with `tester.dragUntilVisible`, scoped to each widget's nearest `Scrollable` ancestor — same fix as HAB-196 Fix 4, applied to a different screen. Verified passing on the `API29_CI_Match` local emulator (mirrors CI's AVD) and confirmed live via a standalone `scenarios.yml` dispatch.

## [0.52.0] — 2026-07-27 (PR #332 merged)

### Added

- [user] You can now pause a pact with a break instead of stopping it — showups during the break won't count as failures, and you can pick up right where you left off with a "Resume pact" action whenever you're ready. Pacts on break now show an "On break" status in the pact list instead of "Active," and a new "Break" filter chip lets you find them.
- [app] HAB-195 WU6 (final): Added the pact list's "Break" filter chip (`PactListState.breakSelected`) as an independent multi-select toggle alongside the existing status chips — not a new `PactStatus`, but Active and Break are mutually exclusive for on-break pacts specifically: `filteredEntries` is `e.onBreak ? breakSelected : activeFilters.contains(status)`, so Active alone never surfaces an on-break pact, only Break does (or both together). `PactListEntry.onBreak` is derived per active pact via a new `PactListQueryService.getBreaksForPact`; `_PactTile` now shows a distinct "On break" badge (reusing the `showupOnBreak` string) instead of "Active" for those entries. Hidden entirely when `pact_breaks_enabled` is off. Reworked `_PactFilterChipsRow` from a horizontally-scrolling `Row` to a staggered, no-scroll `Wrap` (`showCheckmark: false`) to fit the 5th chip. Reworded the pact-creation commitment gate across all 4 languages to acknowledge breaks as the one exception to "no exceptions" instead of promising "no pausing a pact." Flipped the `pact_breaks_enabled` Remote Config default from `false` to `true`, completing the pact-breaks feature end-to-end. Filled integration scenario S9. Updated `docs/PRODUCT_SPEC.md` and `docs/FEATURE_TOGGLES.md`.
- [app] HAB-195 WU6: Fixed `ShowupDetailViewModel.canStartBreak` (WU4.2) offering "Take a break" on a showup that's already on break — reachable once a break is resumed, since the showup it covered stays marked on-break permanently (by design) even though the break itself no longer blocks starting a new one. Added an `!isOnBreak` condition, computed once and shared with the existing late-open auto-fail suppression check.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [wip] HAB-195 WU5.2: Added the "In a break" banner + "Resume pact" action on Pact Detail (iOS + Android), replacing the (now-hidden) Take a Break button whenever a break is active — shows the break's rationale and either its planned end date or "No end date yet", with the compact "Resume pact" button placed beside the text (not stacked below it) to keep the banner short. Tapping "Resume pact" opens a confirm dialog, then calls `PactBreakService.stopBreak` and fires a new `PactBreakStoppedEvent` analytics event; the banner fades/collapses out on success instead of vanishing instantly, reusing the same `AnimatedReveal` widget as the break-creation flow's end-date toggle. `PactDetailState` gained `isStoppingBreak`/`stopBreakError`. Filled integration scenario S7: resuming a break stops it at the current instant, keeps already-in-window showups on break permanently, releases later ones, and re-schedules their reminders. New `pactOnBreakTitle`/`pactBreakUntilLabel`/`resumePact*` l10n strings across all 4 locales; added "resume" to the GLOSSARY per-language canonical-terms table.
- [wip] HAB-195 WU5.1: Added the blue on-break display treatment across every read surface. New `ShowupUiState.onBreak` value (checked after done/failed, before active/waitingForStart/planned) and a matching blue `ShowupStatusColors.onBreak`, shown as a plain blue color on the dashboard calendar-strip dots, a blue pause icon + label on the daily showup-list tile, and the showup detail status badge. On the pact timeline, an on-break showup now paints its existing streak/single milestone blue instead of getting a separate entry — consecutive on-break days form a streak exactly like a done/failed run, showing the covering break's rationale in place of a note. New `showupOnBreak` l10n string across all 4 locales.
- [wip] HAB-195 WU4.2: Added the tail-zone showup entry point into the break-creation flow — a "Take a Break" button now also appears on `ShowupDetailScreen` for a showup that's auto-failed or still unresolved (not done) and within the tail-zone window (last N days, `pact_timeline_no_grouping_tail_period_in_days`), reusing the same `PactBreakCreationScreen` already wired from Pact Detail (WU4.1) with `source: 'tail_zone_showup'`. `ShowupDetailViewModel.load()` now computes `canStartBreak` (flag on, no unresolved break already blocking a new one, pact still exists) alongside the existing on-break auto-fail suppression check, sharing the same break lookup. Filled integration scenario S4: opening the flow from a past tail-zone showup still defaults the break's start date to today, leaves the triggering showup untouched, and correctly marks a later in-window showup on-break.
- [wip] HAB-195 WU4.1 polish: Separated "Take a Break"/"Stop Pact" from the read-only sections above with a divider on Pact Detail (iOS + Android). Replaced the break-creation screen's "No end date yet" toggle animation (previously `AnimatedSize` wrapping `AnimatedSwitcher`, which didn't actually stay synchronized) with a new shared `AnimatedReveal` widget (`lib/theme/widgets/`) that drives the end-date row's height and opacity from a single animation value every frame, so the toggle shift and the row's fade happen simultaneously — and, since it doesn't clip, the fading row visibly overlaps behind the toggle as it slides into place instead of looking like an opaque panel covering it.
- [wip] HAB-195 WU4.1: Added the break-creation flow (start date, end date or "until pact ends"/open-ended toggle, mandatory rationale) launched from a new "Take a Break" entry point on Pact Detail (iOS + Android). `PactBreakCreationViewModel` calls `PactBreakService.startBreak` (from WU2) and fires a new `PactBreakStartedEvent` analytics event; the break-creation screen also fires its own `PactBreakCreationAnalyticsScreen` screen-view event. `PactDetailViewModel.load()` now derives `PactDetailState.activeBreak` from the pact's already-fetched break history, gating the entry point (hidden when the feature flag is off, the pact isn't active, or a break already blocks starting a new one) — the button is grouped visually next to "Stop Pact". Filled integration scenarios S1 (fixed end), S2 (open-ended), S3 (mandatory rationale), and S8 (blocked while a break is active). New l10n strings across all 4 locales (en/de/fr/ru), including renaming the open-ended toggle label to "No end date yet" after product review. Not yet wired for the tail-zone showup entry point — that's WU4.2.
- [test] HAB-195 WU0: Added `integration_test/break_flow_test.dart` (10 stub scenarios covering pact breaks — start/stop, tail-zone entry, auto-fail/notification suppression, streak/stats, and the pact-list Break filter chip), registered in `test_runner.dart`. Plan approval also folded in `docs/ANALYTICS_EVENTS.md` (`pact_break_started`, `pact_break_stopped`) and `docs/ARCHITECTURE.md` (new `PactBreak` domain entity, schema v5, `pact_breaks_enabled` flag) updates from the approved plan.
- [wip] HAB-195 WU1.1: Added the `PactBreak` domain model (`lib/domain/pact/pact_break.dart`) — `stop()`, `effectiveEnd`, `contains()`, `isActiveAt()`, `isResolved()` — and the `PactBreakRepository` interface. Pure domain, no I/O; not yet wired into any UI or persistence.
- [wip] HAB-195 WU1.2: Added the `pact_breaks` table (schema v5 migration in `HabitLoopDatabase`), `PactBreakMapper`, and `SqlitePactBreakRepository`/`InMemoryPactBreakRepository` implementing `PactBreakRepository`. Added the `pact_breaks_enabled` Remote Config flag (defaults `false`) wired through `RemoteConfigDefaults`/`FeatureFlags`. Not yet wired into DI or any UI — no consumer until WU2.
- [wip] HAB-195 WU1.3: Extended the pact/showup Firestore sync pattern (SyncMapper, FirestoreClient, SyncService/FirestoreSyncService — upload, flush, force-sync, pull-remote-merge) to a third entity, `PactBreak`; added `PactBreakSyncRepository`/`NoopPactBreakSyncRepository` implementing the sync interface; `SqlitePactBreakRepository` now also implements `PactBreakSyncRepository` and gained `getBreakById` method; wired `pactBreakRepositoryProvider` and `pactBreakSyncRepositoryProvider` into DI and `main.dart` (production instance uses `SqlitePactBreakRepository`, inert in-memory default for other environments); `ForceSyncResult` gained `pactBreaksFailed` counter. `pactBreakRepositoryProvider` deliberately does NOT follow the must-override-throw pattern of `pactRepositoryProvider`/`showupRepositoryProvider` — it defaults to an inert in-memory repo since nothing outside the sync layer reads pact breaks yet. Not yet used by any application service — `PactBreakService` lands in WU2.
- [wip] HAB-195 WU2: Added `BreakDerivation.isShowupOnBreak` (pure on-break predicate, `lib/domain/pact/break_derivation.dart`) and `PactStats.skippedOnBreak` (derived from break windows via `compute`/`fromCounts`). Threaded `PactBreak` through `PactDetailCache`/`PactDetailBundle` (now fetches/caches a pact's breaks alongside its showups so `skippedOnBreak` is always correct on the live read path) and `PactStatsService.buildStats`/`currentStats`/`persistStats` (the frozen `pact.stats` snapshot persisted by `persistStats` conservatively computes `skippedOnBreak: 0` until a caller supplies real breaks — no existing call site does yet — while the cache itself stays correct regardless, so no regression). Added `PactBreakService` (`startBreak`/`stopBreak`/`getActiveBreak`/`getBreaksForPact`) — validates the single-active-break rule, persists, cancels in-window reminders, write-through syncs, and evicts the pact's detail cache; wired as `pactBreakServiceProvider`. Not yet wired into any UI or the dashboard's auto-fail/notification sweeps — that's WU3.
- [wip] HAB-195 WU3: Wired `PactBreakService` into the dashboard's auto-fail/gap-fill sweeps and showup-detail late-open path — both now skip on-break showups (load active breaks per active pact at sweep time). Extended `ReminderSchedulingService.scheduleRemindersForShowups` with an optional `breaks` parameter; it now filters out showups inside an active break window. `PactBreakService.stopBreak()` (from WU2) now reschedules reminders for showups released when a break ends (a gap discovered while filling scenario S10: auto-fail resumption works "for free" since on-break state is derived at read time, but notification scheduling is a one-shot side effect). Extended `integration_test/harness.dart` with `pactBreakRepo` and a `buildBreak` fixture; filled in scenarios S5 (on-break showups not auto-failed) and S10 (reminders inside break window suppressed + restored on break end). Also folded in two minor code-style cleanups discovered during refactor: collapsed guard-clause chains into single logical expressions in `reminder_scheduling_service.dart` and `debug/ui/{android,ios}/remote_config_overrides_page_{android,ios}.dart`.

## [0.51.0] — 2026-07-24 (PR #318 merged)

### Fixed

- [user] Buttons across the app now consistently show which action is the primary one, and the sync status icon on iOS now matches the rest of the app's visual style instead of looking out of place.
- [app] HAB-188 (final): Checkup cleanup consolidating 5 independent findings — deleted a dead pagination test stub with no driver code (WU1); fixed two Android buttons using the wrong emphasis level to match the `FilledButton`/`OutlinedButton`/`TextButton` hierarchy used everywhere else (WU2); split the sync-status icon into Material/Cupertino variants so iOS renders `CupertinoIcons` instead of a Material icon, plus a follow-up fix for two integration tests that had the same bug baked into their assertions (WU3); split `DashboardViewModel._loadInner` into named steps with a shared `_autoFailShowup` helper to de-duplicate two near-identical sweep loops (WU4); unified Firestore's duplicate pact/showup merge-rule logic behind one generic `_mergeRemoteRecord<T>` helper (WU5, final). All refactors are behaviour-preserving, verified by their existing test suites.

## [0.50.40] — 2026-07-23 (PR #311 merged)

### Changed

- [user] Improved text readability throughout the app, especially in dark mode.
- [app] HAB-187 WU6 (final): WCAG AA contrast pass — replaced `CupertinoColors.systemGrey` (~2.85:1) with a new AA-compliant adaptive `HabitLoopColors.secondaryText` token across `pact_detail_page_ios.dart`, `pact_timeline_page_ios.dart`, `showup_detail_page_ios.dart`, and `wizard_style.dart` (`CupertinoColors.secondaryLabel` was tried first but only reaches ~3.4:1, still short of the 4.5:1 minimum); gave `DateRowTile`'s default `valueColor` an AA-safe default. Also fixed `HabitLoopTheme`'s `colorScheme.copyWith(primary/secondary/tertiary/error: ...)` overrides silently breaking their paired `onPrimary`/`onSecondary`/`onTertiary`/`onError` companions in dark mode (measured 2.48:1 against the always-fixed brand primary) — now derived per-role via `ThemeData.estimateBrightnessForColor`; fixed the one concrete site this broke, `showup_detail_page_android.dart`'s "Mark Done" button. A related, larger dark-mode contrast gap (brand colors used as raw text-on-surface, e.g. the default `TextButton` foreground and `colorScheme.error` across ~7 Android files) was found but deliberately deferred as a follow-up — see `docs/knowledge/notes/HAB-187.md`. Added `flutter_test`'s `meetsGuideline(textContrastGuideline)` as a real regression net on the touched screens, plus direct contrast unit tests for the new token and the theme's on-color pairing.

## [Unreleased]

Internal-only changes (CI, tooling, tests, workflow/skill docs) that did not change the app — no `pubspec.yaml` version bump, no build, no release. See `docs/VERSIONING.md` for the rule.

- [test] HAB-196: Fixed all 4 integration test failures found when `run-scenarios` was dispatched for the first time in a while (`full_wizard_creates_pact`, `rename_from_pact_detail_updates_displayed_name`, `rename_via_showup_detail_updates_shown_name`, `showup_note_write_through_visible_in_timeline_same_session`) — every one turned out to be a distinct, concrete test-authoring bug rather than the CI-hardware instability tracked separately in GitHub issue #297. `create_pact_flow_test.dart` never fixed its clock, so the wizard's Mon-Fri 08:00 schedule was evaluated against real wall-clock time and today's showup was legitimately absent whenever the suite ran after 08:00 — fixed by freezing `pactCreationTodayProvider`/`pactCreationSubmitNowProvider`/`todayProvider` to one consistent value, matching the pattern already used elsewhere. `edit_pact_flow_test.dart`'s wizard-swipe helper dragged from the PageView's exact center, which landed on the just-focused habit-name field and lost the gesture arena to text selection — fixed by mirroring `create_pact_flow_test.dart`'s working top-right-zone drag. `pact_timeline_flow_test.dart` waited for the note-save button before scrolling it into view, but `ShowupDetailContent`'s `ListView` only lazily realizes children within the viewport, and the on-screen keyboard pushed the button below the fold — fixed by replacing `waitFor`+`ensureVisible` with `tester.dragUntilVisible`. Also removed a redundant `hasActivePactsProvider` invalidation in `dashboard_screen.dart`'s `navigateToPactCreation()` that duplicated `dashboardRefreshSignalProvider`'s own listener (behaviour-preserving cleanup, not itself a fix for any of the four).
- [test] HAB-188: Fixed two integration tests (`sync_on_login_flow_test.dart`, `fresh_install_flow_test.dart`) that hardcoded Material icon assertions against the iOS dashboard's sync-status icon — a regression from WU3's Material/Cupertino icon-family fix, since these tests previously passed on iOS only because of the bug WU3 fixed. Added a platform-aware `syncIconFor` helper to the integration test harness.
- [wip] HAB-188 WU1: Deleted the dangling "Load more" pagination test stub (`integration_test/pact_timeline_flow_test.dart`) — 6 unfilled TODO steps with no driver code, for a feature (timeline pagination) that was already fully dropped from `PactTimelineService` back in HAB-116. No production code changed.
- [wip] HAB-188 WU2: Fixed Android primary-button hierarchy inconsistency — the dashboard's "create first pact" empty-state CTA and the pact-detail "save note" button both used `ElevatedButton`; changed both to `FilledButton` to match the primary/high-emphasis styling used everywhere else in the Android UI (`OutlinedButton`=secondary, `TextButton`=tertiary were already correct and untouched).
- [wip] HAB-188 WU3: Fixed iOS dashboard toolbar sync-status icon rendering as a Material icon instead of Cupertino — split `syncStatusIconData` into `syncStatusIconDataMaterial`/`syncStatusIconDataCupertino` (mirroring the existing `ShowupStatusColors.material()`/`.cupertino()` pattern) and routed each platform's dashboard to the correct variant.
- [wip] HAB-188 WU4: Split `DashboardViewModel._loadInner` (~175-line method doing 6 distinct jobs) into six named private steps (`_loadPactsContext`, `_runGapFillSweepAndScheduleReminders`, `_computeTodayIndex`, `_runAutoFailSweep`, `_assembleAndSetState`), and extracted a shared `_autoFailShowup` helper to de-duplicate the near-identical gap-fill-sweep and auto-fail-sweep try/catch-log-analytics-cancel-increment shape. Pure, behaviour-preserving refactor — the existing 1259-line test suite passed unmodified.
- [ci] HAB-192: Fixed `resolve-version` composite action failing on every real `main` build (`grep: lookbehind assertion is not fixed length`) — the build-number extraction regex used a variable-length PCRE lookbehind, which is invalid and could never have matched; replaced with a `\K` reset so the pattern matches whether or not the preceding text is fixed-length. Latent since HAB-183 WU1 (2026-07-19), only just exposed because every `main` push since then was HAB-187's `[wip]`-tagged WUs, which skip this job.
- [test] HAB-179: Re-enabled 2 previously-flaky Android CI scenarios with real timing fixes; broader CI infra instability tracked separately in a GitHub issue.
- [ci] HAB-185 WU2: Added Unreleased section validation to `lint.py` to enforce tag-classification rules on `## [Unreleased]` entries, ensuring non-app-changing entries use only `[ci]`/`[meta]`/`[test]`/`[wip]`/`[user-none]` tags and preventing misclassified `[user]`/`[app]` bullets.
- [wip] HAB-185 WU1: Gate `pubspec.yaml` version bumps on app-changing CHANGELOG entries. Reworked `ship` skill step 2 to route entries by classification tag: `[user]`/`[app]` entries get a fresh numbered `## [X.Y.Z]` heading inserted at the file top (sealing any open `## [Unreleased]` batch); non-app-changing entries append to the open batch or open a fresh one if none exists. Step 4 (version bump) becomes conditional—only runs if step 2 created a new heading. Added shared `heading_boundaries.py` helper to bound each entry's body by the next `## [...]` heading of any kind, fixing silent entry absorption in `distribute.py`/`release_notes.py`/`lint.py`. Updated `docs/VERSIONING.md` to clarify `pubspec.yaml` represents app build version, not repo commit history. Net LoC: +184 (scripts), -0 (docs).
- [meta] HAB-186: Added a `SessionStart` Claude Code hook (`.claude/hooks/session_start.sh`, matcher `startup`) that automatically injects the AGENTS.md session-start checklist (Linear MCP auth check, communication style, `summarize` skill, `checkup/due.py`) as context at the start of every new session, instead of relying on Claude to remember the manual instruction.
- [meta] HAB-187 WU0: Plan approval for the design-system + accessibility pass consolidating checkup findings CHK-2026-07-20-heavy-2/-3/-7/-8/-9. Documented the new `AppSpacing`/`AppTypography` theme classes in `ARCHITECTURE.md`. No new integration scenarios (infra/refactor exemption — verified at the widget-test level in later WUs); recorded the WU0 regression-baseline audit (63/64 integration tests green, one pre-existing flake in `pact_timeline_flow_test.dart` confirmed non-reproducible in isolation and unrelated to this ticket).
- [wip] HAB-187 WU1: Split `_PactsPanelState.build` (357-line God-widget, 6-7 levels of nesting — checkup finding `CHK-2026-07-20-heavy-2`) into four sub-widgets in `lib/slices/pact/ui/generic/pacts_summary_bar.dart`: `_PactsPanelHeader` (drag handle + counts + gesture math), `_PactFilterChipsRow`, `_PactListBody` (the sliver `CustomScrollView`), `_ArchivedPactsSection`. Behaviour-preserving — `pactsPickSnapTarget` and the `DraggableScrollableController`/outer `LayoutBuilder` wiring stay in the parent `_PactsPanelState`. Added `test/slices/pact/ui/pacts_summary_bar_test.dart` (8 widget tests covering header, filter-chip switching, list-body content, and the archived-pacts section) as a regression net, written and confirmed green against the pre-split widget before refactoring, then re-confirmed green after. Existing `pacts_panel_test.dart` suite (snap-target unit tests + header/hidden-state widget tests) untouched and stays green. Net LoC: +624/-261.
- [wip] HAB-187 WU2: Extracted `showCupertinoPickerSheet` (`lib/slices/pact/ui/ios/cupertino_picker_sheet.dart`, feature-local — not promoted to `lib/theme/` since it has only one consumer so far) from the 5 duplicated Cupertino picker-sheet scaffolds in `schedule_step_ios.dart` — checkup finding `CHK-2026-07-20-heavy-3`. Behaviour-preserving. Added `test/slices/pact/ui/ios/cupertino_picker_sheet_test.dart` (6 widget tests for the new helper, written red before implementation) and `test/slices/pact/ui/ios/schedule_step_ios_picker_sheets_test.dart` (4 widget tests exercising the daily/weekday/monthly-by-weekday/monthly-by-date picker call sites end to end, confirmed green both before and after the extraction as a regression net). Net LoC: `schedule_step_ios.dart` -105 (711→606), +38 new helper file.
- [wip] HAB-187 WU3: Added `AppSpacing` (`lib/theme/spacing.dart`, scale `xs=4/sm=8/md=12/lg=16/xl=24`) and `AppTypography` (`lib/theme/typography.dart`, named `wizardStepTitle`/`wizardHeroNumber` styles + a `CupertinoTextThemeData` wired into `HabitLoopTheme.cupertinoTheme`) — checkup findings `CHK-2026-07-20-heavy-7`/`-8`. Extracted `HabitLoopColors` out of `habit_loop_theme.dart` into `lib/theme/colors.dart` (re-exported) to break a would-be import cycle with `typography.dart`. Behaviour-preserving: every migrated `EdgeInsets`/`SizedBox` literal is replaced only where it already matched a scale value exactly, and the new `CupertinoTextThemeData` override forwards the same primary color the theme already derived implicitly (`tabLabelTextStyle` is the one exception — the app has no `CupertinoTabBar` yet, so it was safe to give it a real value to make the wiring widget-testable). Adopted in the WU1/WU2 widgets (`pacts_summary_bar.dart` and its sub-widgets, `schedule_step_ios.dart`) plus the other iOS wizard step widgets found in scope (`reminder_step_ios.dart`, `showup_duration_step_ios.dart`, `summary_step_ios.dart`, `pact_duration_step_ios.dart`, `habit_name_step_ios.dart`); `cupertino_picker_sheet.dart` had no literal matching the new scale so was left unchanged. Android widgets untouched per plan. Added `test/theme/spacing_test.dart` (scale is ascending and distinct) and `test/theme/typography_test.dart` (widget test proving `HabitLoopTheme.cupertinoTheme` resolves `AppTypography.cupertinoTextTheme`, not Flutter's implicit default). Net LoC: +62/-67 (widget migrations), +108 (new theme + test files).
- [wip] HAB-187 WU7: Renamed `AppSpacing` (`lib/theme/spacing.dart`) from the WU3 named scale (`xs/sm/md/lg/xl`) to a numeric `s`-prefixed scale where each constant is named after its own value (`s4=4`, `s8=8`, `s12=12`, `s16=16`, `s24=24`), and widened it with `s2/s6/s10/s14/s20/s32` ahead of the WU8 app-wide sweep. Mechanical rename across all 41 existing call sites (`pacts_summary_bar.dart` and the 6 iOS `*_step_ios.dart` wizard widgets migrated in WU3) — behaviour-preserving, no rendered layout change. Updated `test/theme/spacing_test.dart` for the new token names and widened scale, and the stale `xs`/`sm`/`md`/`lg`/`xl` naming reference in `docs/ARCHITECTURE.md`.
- [wip] HAB-187 WU8: App-wide `AppSpacing` token sweep — migrated 274 raw `EdgeInsets`/`SizedBox` numeric literals onto the widened `AppSpacing` scale across 40 files under `lib/` (the 6 iOS `*_step_ios.dart` wizard widgets and `pacts_summary_bar.dart` were WU7's charter and untouched here). Snapped the two approved near-miss one-offs (`7 → AppSpacing.s8`, `5 → AppSpacing.s6`) alongside exact-scale matches. Behaviour-preserving, uniform mechanical substitution — deliberately exceeds the usual file-count/LoC review caps. Left raw: `showup_status_dots.dart:62`'s `horizontal: 1` margin (snapping to `s2` would double the inter-dot spacing) and any literal that does not exactly match the scale (`0`, `28`, `44`, `110`, `216`, `200`, etc.). Also swept 22 exact-scale literals in `habit_name_step_ios.dart` and `schedule_step_ios.dart` that WU7's mechanical rename missed, since those two files were out of WU7's stated file list. Added `AppSpacing.s0 = 0` and snapped the last two raw-0 `EdgeInsets.fromLTRB` components (`wizard_page_scaffold.dart`, `remote_config_overrides_page_android.dart`) so the scale covers every spacing value in the app with no raw-literal exceptions.
- [wip] HAB-187 WU4: Dashboard accessibility pass — covers the dashboard portion of `CHK-2026-07-20-heavy-8` and the day-circle text-scaling half of `CHK-2026-07-20-heavy-9`. Calendar-strip day buttons (`dashboard_body.dart`) now carry a localized `Semantics(button: true, selected: ...)` node (date + "today" wording via new `dashboardDayToday` l10n key and `formatAccessibleDate()`), meet the Android/iOS tap-target minimum via `Expanded` + `ConstrainedBox(minHeight: 48)`, and wrap the day digit in a `FittedBox` so it no longer overflows at large system text-scale settings. Dashboard app-bar icon buttons (rcOverrides, sync status, language picker, about, kebab, create-pact FAB) now expose an accessible label — a Material `tooltip` on Android, a `Semantics` label on iOS (`CupertinoButton` has no built-in tooltip) — via a new shared `dashboardActionLabel()` helper. New l10n keys (`dashboardMoreOptionsTooltip`, `dashboardDayToday`) added to all four ARB files. Added 8 widget tests exercising `meetsGuideline(androidTapTargetGuideline/iOSTapTargetGuideline)`, `matchesSemantics(...)`, and a large-text-scale overflow check, per the WU4-6 test-rigor requirement noted in `docs/knowledge/notes/HAB-187.md`.
- [wip] HAB-187 WU5: Wizard/pact-creation accessibility pass — covers the wizard portion of `CHK-2026-07-20-heavy-8`. `WizardStepIndicator` segments (`wizard_step_indicator.dart`, previously a 4px-tall bar with no semantics) now carry a `Semantics(button: true, selected: ...)` node with a new `wizardStepIndicatorLabel` l10n key ("Step N of M") and meet the 48pt tap-target minimum via `ConstrainedBox`. `OptionTile` (schedule-type selector) now exposes `Semantics(selected: isSelected, button: true, label: ...)` reusing its existing `label` field — no new l10n key needed. `SlotScheduleEditor`'s remove-slot `IconButton`s (previously ~20×20 with no label) now carry a `tooltip` (new `scheduleRemoveSlotTooltip` key) and rely on `IconButton`'s default 48×48 tap target instead of the explicit zero-padding override; weekday-toggle buttons now carry a `Semantics(selected:, button:, label:)` node using the full localized weekday name (new `formatWeekdayName()` intl helper in `date_formatters.dart`, avoiding 7×4-locale key duplication) and meet the 48pt tap-target minimum via `ConstrainedBox`. Added/extended widget tests in `wizard_step_indicator_test.dart`, `option_tile_test.dart`, and `slot_schedule_editor_test.dart` (`matchesSemantics`, `meetsGuideline`, and scoped `tester.getRect` checks — the latter used instead of a tree-wide guideline check on `SlotScheduleEditor` since the untouched, out-of-scope `_TimeChipButton` sibling isn't yet guideline-compliant).
- [wip] HAB-187 WU9: Colour token adoption — replaced raw brand-colour-candidate literals with `HabitLoopColors` tokens, but only at **icon, decorative, and non-adaptive-to-begin-with** sites: `sync_status_handler.dart`'s `syncStatusIconColor()`, the remove-slot icon in `schedule_step_ios.dart`, the commitment-warning banner background in `habit_name_step_ios.dart`, `ShowupStatusColors.material()`'s `waitingForStart`, the auto-failed banner's background/border in `showup_detail_page_ios.dart`, `pact_timeline_page_ios.dart`'s concluded-pact status *dot* (not its outcome text), and the debug-only restart-banner color in both `remote_config_overrides_page_ios.dart`/`..._android.dart` plus Android's seed-done status text (was already a flat `Colors.green`, so no adaptivity to lose). Left every **text-color** site that depended on `CupertinoColors.*.resolveFrom(context)` (or Apple's default value) unchanged on `CupertinoColors` — an audit caught that swapping those to flat `HabitLoopColors.danger`/`success` drops dark-mode contrast to ~3.7-4.1:1 against iOS's black `systemBackground`, below the 4.5:1 text minimum (`PactStatusColors.cupertino()`, `pact_timeline_page_ios.dart`'s outcome text, `pact_edit_page_ios.dart`/`pact_detail_page_ios.dart`'s error/stop text, `showup_detail_page_ios.dart`'s mark-failed/auto-failed text, and the iOS debug seed-status text — the latter two additionally upgraded from a latent non-adaptive literal to a genuine `.resolveFrom(context)` call while reverting, since the pre-WU9 code had never actually resolved them). `ShowupStatusColors.cupertino()`'s `done`/`failed`/`waitingForStart` were excluded for the same reason and stay on `CupertinoColors`, proven by its own light/dark differential test. Also untouched: every `CupertinoColors.systemGrey` site (WU6's contrast-fix scope) and adaptive system semantics (`secondaryLabel`, `separator`, `systemBackground`, `tertiarySystemFill`, …).
- [wip] HAB-187 WU10: Typography token adoption — expanded `AppTypography` (`lib/theme/typography.dart`) with 9 new tokens (`sectionTitle`, `body`, `bodyRelaxed`, `caption`, `captionItalic`, `dateCaption`, `overline`, `emphasis`, `valueEmphasis`) covering `TextStyle`/`fontSize` literal shapes that were duplicated 2+ times across iOS, Android, and generic widgets (found by pattern-matching all 90 `TextStyle(` call sites app-wide, ignoring colour). Migrated ~30 call sites onto them across `about_info_header.dart`, the habit-name-step trio, `commitment_dialog_content.dart`, `wizard_page_scaffold.dart`, `showup_detail_content.dart`, `pact_detail_page_ios/_android.dart`, `pact_edit_page_ios/_android.dart`, `summary_row.dart`, `showup_detail_page_ios/_android.dart`, `pact_timeline_page_ios/_android.dart` (the largest single group — section-header/date/label/outcome text), the onboarding-carousel language-picker text, and `slot_schedule_editor.dart`'s time-chip button. None of the new tokens carry a colour — sites needing one apply `.copyWith(color: ...)` so every rendered colour is unchanged (colour/contrast correctness stays WU6's job). `habit_name_step.dart`'s default `titleStyle` now points at the existing `wizardStepTitle` token instead of duplicating its literal. Left as-is: single-occurrence literals, sites already driven by `Theme.of(context).textTheme.*`/`CupertinoTheme` (Android's Material title styles, the weekday-toggle chip), widget-internal styles with no cross-call-site duplication (`StatusBadge`, `SectionHeader`, `OverrideBadge`, `RestartRequiredBanner`, `DateRowTile`), and the debug Remote Config screens' internal/monospace styles.

## [0.50.39] — 2026-07-19 (PR #287 merged)

### Changed

- [ci] HAB-183 WU2: Added granular `workflow_dispatch`-only CI pipelines (`test.yml`, `build.yml`, `scenarios.yml`, `publish_changelogs.yml`) for isolated testing, building, scenario running, and changelog publishing — reusing the 7 composite actions extracted in WU1. Renamed `full_release_cycle.yml` → `release.yml` for clarity. Extracted `generate-release-notes` composite action, fixing a bug where backfilling TestFlight notes for an already-tagged build would silently produce empty notes. Temporarily skipped 2 known-failing scenarios (HAB-179) to unblock live CI validation. Net LoC: +1228.

## [0.50.38] — 2026-07-19 (PR #286 merged)

### Changed

- [wip] HAB-183 WU1: Extract 7 reusable GitHub Actions composite actions (setup-flutter, restore-firebase-config, resolve-version, build-android-app, build-ios-app, run-tests, run-scenarios) and refactor `ci.yml` → `full_release_cycle.yml` to wire every job onto them. All `needs:`, `if:` gates, and outputs are preserved byte-for-byte — this is pure step-relocation. Sets up WU2 (granular `workflow_dispatch`-only files reusing the same composites). Net LoC: -335 (360 insertions / 695 deletions).

## [0.50.37] — 2026-07-19 (PR #285 merged)

### Added

- [ci] HAB-182: Added an isolated `set-testflight-notes` CI job that auto-populates TestFlight's "What's New" text via the App Store Connect REST API (JWT auth, polling for build-processing completion, PATCH/POST `betaBuildLocalizations`) — reuses the release notes `resolve-version` already generates for Firebase. Soft-fails and is excluded from `version-tag`'s `needs:`, so a notes-update failure never blocks release tagging.

## [0.50.36] — 2026-07-18 (PR #284 merged)

### Changed

- [ci] HAB-180: Removed Firebase iOS distribution entirely; TestFlight is now the sole automatic iOS distribution channel on every qualifying `main` merge (previously hardcoded off per HAB-167). `version-tag` now gates on either `distribute-android` or `distribute-testflight` succeeding, restoring the `both`/`android`/`ios` git-tag suffix logic (was frozen to `android` only since HAB-180's initial scope).

## [0.50.35] — 2026-07-18 (PR #283 merged)

### Added

- [meta] Add `/research` skill (Claude Code) — a dialectical research tool for surveying existing alternatives and producing cited, synthesized positions from thesis/antithesis branches (ADR-0004, HAB-178). Registers in `AGENTS.md` skill/slash-command table and integrates into `RESEARCH_WORKFLOW.md` step 2.

## [0.50.34] — 2026-07-18 (PR #281 merged)

### Changed

- [user] HAB-174 WU3 (final): Wire `PactTimelineViewModel` onto `PactDetailCache`; retire parallel `PactTimelineCache`/`PactTimelineService`. Timeline now reads from the shared cache (cache-hit on subsequent opens in same session). Implements write-through scenarios: status updates, showup notes, and pact notes now reflect immediately in Timeline without reload. Fixed a bug where background writes (dashboard's gap-fill auto-fail sweep) used implicit `DateTime.now()` instead of caller's clock, affecting tail-zone bucketing when app clock is overridden. Net LoC: -426 (cache/service deletion).

## [0.50.33] — 2026-07-18 (PR #280 merged)

### Changed

- [wip] HAB-174 WU2: Wire `PactStatsService`, `PactService`, and `PactDetailViewModel` onto `PactDetailCache`; delete the now-superseded `_statsCache` map and its coverage test. Stats and pact metadata now read from the shared cache on the Pact Details load path (was bypassing cache before; now cache-hit on second Pact Details open within the same session). No user-visible change.

## [0.50.32] — 2026-07-18 (PR #279 merged)

### Changed

- [wip] HAB-174 WU1.1: Fuse `PactTimelineGrouper.groupWithStats()` with `PactStats.fromCounts()` into a single forward pass over resolved showups (was two separate O(n) passes in WU1's documented fallback). Also fused `PactStats.compute()`'s own done/failed/pending counting into one pass. No consumer wired yet — no observable behaviour change.

## [0.50.31] — 2026-07-18 (PR #278 merged)

### Changed

- [app] HAB-177 WU2 (final): Delete the `ShowupGroupMilestone` sealed milestone type, its UI rendering (`_GroupLabel` widgets on both iOS and Android), and the `timelineGroup` localization string across all 4 locales. WU1 had already stopped constructing this milestone kind in every real build; this WU removes the now-fully-dead type. No user-visible change — closes out HAB-177.

## [0.50.30] — 2026-07-18 (PR #277 merged)

### Changed

- [wip] HAB-177 WU1: Rewrite `PactTimelineGrouper.group()` as a single forward pass fusing tail-zone bucketing with non-tail streak construction, removing the dead `groupingThreshold` grouping machinery (the Remote Config default has been 1 in every real build, so this is a no-op for users). Removes the `pact_timeline_milestone_grouping_threshold` Remote Config parameter. `ShowupGroupMilestone` stays defined for now — it is removed in WU2 along with its UI and localization strings.

## [0.50.29] — 2026-07-17 (unreleased)

### Added

- [wip] HAB-174 WU1: Add `PactDetailBundle` + `PactDetailCache` — a new shared cache for a pact's stats, timeline, and metadata, replacing two separate per-service caches. Not yet wired into the app; no observable behaviour change.

## [0.50.28] — 2026-07-16 (PR #273 merged)

### Fixed

- [user] The pact timeline screen now shows the pact's name in the title right away instead of briefly showing just "Timeline" while it loads.

## [0.50.27] — 2026-07-16 (unreleased)

### Added — Dev tooling

- [meta] HAB-171 WU2: Add the `/checkup` skill — a two-tier periodic code-quality checkup covering 8 non-mechanical dimensions (unused functionality, scenario quality, glossary drift, doc-reality drift, feature-flag lifecycle, readability, cross-screen UX consistency, accessibility). Auto-detects due tiers via WU1's `due.py`, fixes findings inline (Boy Scout Rule) or defers them to the `docs/knowledge/checkups/` ledger with a Fowler-quadrant classification and deadline — no individual Linear ticket per finding. Ran the first light-tier checkup as part of validating this WU; findings and fixes are in `docs/knowledge/checkups/CHK-2026-07-16-light.md`.

## [0.50.26] — 2026-07-15 (PR #271 merged)

### Added — Dev tooling

- [wip] HAB-171 WU1: Add the checkup tracking-doc format (`docs/knowledge/checkups/`) and a due-date detector (`scripts/checkup/due.py`) for the upcoming periodic code-quality checkup skill. No skill wiring yet — WU2 adds the `/checkup` skill itself.

## [0.50.25] — 2026-07-15 (PR #267 merged)

### Changed — CI

- [ci] HAB-167 WU2: Wire TestFlight distribution into CI/CD pipeline. Dual IPA export (`ad-hoc` for Firebase, `app-store` for TestFlight), isolated `distribute-testflight` job, and App Store Connect API key integration. Manual `workflow_dispatch` runs with `ios=true` and `distribute_testflight=true` can now upload signed IPAs directly to TestFlight for internal testing.

## [0.50.24] — 2026-07-15 (unreleased)

### Changed — CI

- [ci] Temporarily disable automatic iOS Firebase App Distribution on push/PR CI runs. iOS still builds; a manual `workflow_dispatch` run with `ios=true` and `distribute_firebase=true` can still distribute. Revert once TestFlight distribution (HAB-167) is ready.

## [0.50.23] — 2026-07-14 (PR #266 merged)

### Changed — Meta

- [wip] HAB-167 WU1: TestFlight upload tooling and dispatch plan scaffolding. Dual IPA export and isolated distribute-testflight job in CI land in WU2.

## [0.50.22] — 2026-07-14 (PR #265 merged)

### Changed — Meta

- [meta] HAB-168: ship step 1 now checks if an issue is already In QA or Done before recomputing the target state from the PR's file list, preventing debrief-only PRs from clobbering accurate tester-confirmation states set by other means.

## [0.50.21] — 2026-07-14 (PR #264 merged)

### Changed — Meta

- [meta] HAB-166 debrief: onboarding first iOS tester to FAD went well; UDID/profile-refresh process documented for future tester additions. Structural limitations (per-tester profile overhead) tracked separately in HAB-167 (TestFlight).

## [0.50.20] — 2026-07-13 (PR #261 merged)

### Fixed

- [user] Reworded "too many active pacts" dialog in all locales to read as a recommendation instead of a hard limit (the dialog already allowed confirming past the limit).

## [0.50.19] — 2026-07-12 (PR #260 merged)

### Changed — Meta

- [meta] HAB-161 debrief: no workflow changes — mechanical fallback-alias fix went smoothly; real payoff (fewer uncapped-cost fallback runs) will show up empirically over time rather than at ship time.

## [0.50.18] — 2026-07-12 (PR #259 merged)

### Changed — Meta

- [meta] HAB-161: Command stubs that route to a local LM Studio model now fall back to a named, cheap Claude alias (`sonnet` for FOCUSED-tier skills, `haiku` for RAPID-tier skills) instead of silently running at whatever model the current session happens to be — closes an uncapped-cost gap that affected all 11 script-stub commands, including 6 that always hit the fallback path today without ever attempting LM Studio.

## [0.50.17] — 2026-07-12 (PR #258 merged)

### Changed — Meta

- [meta] HAB-160: Renamed `skills/shared/dialog-principles.md`/`decision-principles.md` to `dialog-guidelines.md`/`decision-guidelines.md` (and all ~13 cross-references) to be more honest that these are strong defaults with legitimate exceptions, not hard rules — "principle" implied something closer to inviolable. Added an RFC 2119 SHOULD-level framing statement to both files clarifying how strictly to follow them.

## [0.50.16] — 2026-07-12 (PR #257 merged)

### Changed — Meta

- [meta] HAB-162 debrief: real-machine smoke testability via the session-alert hook worked immediately; no workflow changes needed — process already in place.

## [0.50.15] — 2026-07-12 (PR #256 merged)

### Added — Meta

- [meta] HAB-162: Added a Claude Code session-alert hook — fires a macOS notification and/or spoken alert when a session needs input or finishes; both channels independently toggleable, on by default, and automatically suppressed while a terminal app is already frontmost.

## [0.50.14] — 2026-07-11 (PRs #254, #255 merged)

### Changed — Meta

- [meta] `summarize` now classifies each backlog ticket as product or process from its content and surfaces an "N product · M process" count, so process debt is visible at the point the release decision gets made rather than piling up silently (PR #254). Debrief follow-up written to `docs/knowledge/notes/HAB-154-adjust-1.md`: honest self-audit of session token/tool waste, and HAB-161 filed to give `skill_router`'s script stub an explicit cheap fallback alias instead of an uncontrolled one (PR #255).

## [0.50.13] — 2026-07-11 (PR #253 merged)

### Changed — Meta

- [meta] HAB-154 debrief: `ship` skill now checks for an uncommitted `docs/knowledge/notes/HAB-XX*.md` before committing (fixes a note that got orphaned this ticket); `dialog-principles.md`'s "Mirror, don't lead" now defaults to offering 2 short alternatives instead of one finished draft when originating language unprompted. HAB-160 opened to consider renaming "principles" to "guidelines" throughout.

## [0.50.12] — 2026-07-11 (PR #252 merged)

### Changed — Meta

- [meta] Recalibrated model tier mapping: THOROUGH+TACTICAL moves from a local model to `claude-opus-4-6` (`audit` needs exhaustive correctness beyond what a quantised local model reliably delivers), RAPID+TACTICAL moves from a local model to `claude-haiku-4-5` (`ship` mutates repo/version state, reliability over a free local run), and FOCUSED+TACTICAL moves to a stronger local coder model freed up by the first change. Generalized the calibrate skill's stub-routing rule to cover spawning to any named Claude alias, not just spawning up to `opus`.

## [0.50.11] — 2026-07-11 (PR #251 merged)

### Changed — Meta

- [meta] HAB-154: audited and tidied standing docs — deduped the CHANGELOG tag table (FEATURE_WORKFLOW.md now points to VERSIONING.md's copy), restructured FEATURE_WORKFLOW.md's step list (19 top-level steps → 14, gates and TDD cycle nested, Multi-WU moved to an appendix), tightened ARCHITECTURE.md's densest prose sections into bullets, neutralized PRODUCT_SPEC.md pronouns, added CODE_STYLE.md rationale notes, and split `skills/shared/dialog-principles.md` into conversation-mechanics principles plus a new `decision-principles.md` (Human UX first / No outside agenda), wired into `plan`/`implement`/`analyze`/`experiment`/`review-architecture`/`audit-code`/`brief`/`debrief` and all three workflow docs; promoted "staying on topic" from brief-specific to a shared dialog principle
- [meta] HAB-159: briefly split the directory tree into `docs/DIRECTORY_STRUCTURE.md`, then deleted it entirely — neither the user nor the assistant reads a hand-maintained tree in practice; live directory listing replaces it

## [0.50.10] — 2026-07-10 (PR #250 merged)

### Fixed

- [user] Fixed text overflowing off the edge of the language picker on some Android phones when switching to Russian
- HAB-158: `SimpleDialogOption`'s label `Text` had no `Expanded`/`Flexible` wrapper in `language_picker_dialog_android.dart`, so longer translated labels didn't wrap on narrow screens; caught by a new integration scenario from HAB-157 that was the first to reopen the picker while already in Russian

## [0.50.9] — 2026-07-09 (PR #249 merged)

### Changed — Meta

- [meta] HAB-157 debrief: draft-scenarios now registers new scenario files in `integration_test/test_runner.dart` at file-creation time; added a "Control flow" section to `docs/CODE_STYLE.md` preferring guard clauses/early returns over nested if-else

## [0.50.8] — 2026-07-09 (PR #248 merged)

### Fixed

- [user] Reminder notifications now match your phone's language, even if you never picked a language inside the app — and switching languages in the app now updates any reminders that were already scheduled
- HAB-157: root cause was `ReminderSchedulingService` hardcoding English as the fallback locale instead of reading the device locale; also added a reschedule pass on in-app language switch so pending notifications aren't left with stale-locale text

## [0.50.7] — 2026-07-09

### Fixed

- [test] HAB-155: fixed intermittent iOS flake in `create_pact_flow_test.dart`'s `full_wizard_creates_pact` — the first wizard swipe could read a PageView rect still mid-resize from the keyboard-show animation triggered by the preceding `enterText`; a bounded 300ms pump lets it settle first

## [0.50.6] — 2026-07-09 (PR #246 merged)

### Changed — Meta

- [meta] HAB-153 debrief: WU scope summaries written to the ticket's knowledge note at plan-approval time; ship skill skips the PRODUCT_SPEC/GLOSSARY diff-fetch step for `[wip]`-tagged entries; background test-run monitors emit on both success and failure/error; HAB-156 opened to investigate 3 test files flagged as orphaned by `/dead-code-check`

## [0.50.5] — 2026-07-09

### Changed — WIP

- [wip] HAB-153 WU4: harmonized `testWidgets` scenario names across 14 integration test files to the `snake_case_name: english description` convention already used in `archive_pact_flow_test.dart`/`pact_timeline_flow_test.dart`/`redeem_showup_flow_test.dart`; naming only, no logic or assertion changes; full suite (2052 unit/widget + 59 integration) green on both iOS Simulator and Android emulator

## [0.50.4] — 2026-07-09

### Changed — WIP

- [wip] HAB-153 WU3: added `buildPact`/`buildShowup` fixture builders to `harness.dart` (with a `createdAt` defaulting to `startDate`, matching every existing fixture) and migrated all 22 `Pact(...)`/17 `Showup(...)` literals across 11 integration test files to use them; net -67 lines, no coverage or assertion changes; full suite green on both iOS Simulator and Android emulator

## [0.50.3] — 2026-07-08 (PR #242 merged)

### Changed — WIP

- [wip] HAB-153 WU2: extracted duplicated navigation helpers (openPactsPanel, openPactDetail, openTimeline) and a duplicated onboarding auto-advance override into shared harness.dart helpers, replacing 4 previously duplicated definitions across 8 integration test files; net -62 lines, no coverage or assertion changes; full suite green on both iOS Simulator and Android emulator

## [0.50.2] — 2026-07-08 (PR #241 merged)

### Fixed — WIP

- [wip] HAB-153 WU0: fixed iOS-only onboarding carousel scenario flake — missing `pumpAndSettle()` before the return-swipe assertion in `onboarding_carousel_flow_test.dart`; full suite now green on both iOS Simulator and Android emulator

## [0.50.1] — 2026-07-08

### Fixed

- [app] Regenerated `ios/Podfile.lock` to drop stale `device_info_plus` entries left over after the plugin was replaced with a platform channel

## [0.50.0] — 2026-07-08 (PR #236 merged)

### Added

- [ci] HAB-151: run-scenarios CI job — runs full integration test suite on Android emulator (API 29) after every build-android on main; dorny/test-reporter publishes per-test pass/fail check; shields.io Gist badge; workflow_dispatch run_scenarios input for on-demand runs on any branch
- [ci] Gradle build cache shared between build-android and run-scenarios jobs to reduce emulator session build time
- [meta] Remove mandatory local run-scenarios from ship workflow — CI now runs scenarios automatically post-merge
- [app] [non-user] Extracted feedback URL launch into an injectable `launchUrlProvider` so integration tests can stub it and avoid opening a real browser during CI runs

## [0.49.6] — 2026-07-06

### Fixed

- [user] Fixes in Russian translation of text with plurals

## [0.49.5] — 2026-07-05

### Changed

- [app] [non-user] Removed device_info_plus dependency; replaced with a minimal platform channel (com.habitloop.device_info) in AppDelegate.swift and MainActivity.kt — returns utsname.machine + systemVersion on iOS, Build.MODEL + VERSION.RELEASE on Android; fixes build-ios failure caused by device_info_plus 13.x requiring iOS 26 SDK headers absent on Xcode 16.x

## [0.49.4] — 2026-07-05

### Fixed

- [ci] Pin build-ios and test-ios-integration to macos-15 to avoid flaky Xcode SDK version on macos-latest (isiOSAppOnVision not available in older SDKs)
- [app] Commit missing Podfile.lock entries for device_info_plus and url_launcher_ios pods (added by HAB-149/150)

## [0.49.3] — 2026-07-05 (PR #233 merged)

### Added

- [user] Secondary dashboard actions (Language, About) are now grouped under a ⋯ menu button on both iOS and Android, keeping the navigation bar uncluttered
- [app] HAB-150 WU3: Android PopupMenuButton kebab, single-item shortcut; integration scenario driver code added; dashboard_screen_test updated

## [0.49.2] — 2026-07-05 (PR #232 merged)

### Added — WIP

- [wip] HAB-150 WU2: iOS kebab menu — CupertinoActionSheet presenter, ⋯ nav-bar button, single-item shortcut, analytics wiring; about + language picker accessible via kebab; widget tests updated

---

## [0.49.1] — 2026-07-05 (PR #231 merged)

### Added — WIP

- [wip] HAB-150 WU1: kebabMenuItems/standaloneNavBarItems partition helpers, KebabMenuOpenedEvent, dashboardDebugMenuItem l10n (en/fr/de/ru); unit tests

---

## [0.49.0] — 2026-07-05 (PR #228 merged)

### Added

- [user] Tap the info icon on the dashboard to open the About screen — see the app version and send us feedback directly from the app
- [app] HAB-149: feedback_service opens Google Form URL with device model, OS version, and build number pre-filled; device_info_plus + url_launcher added; SC-03 green

---

## [0.48.12] — 2026-07-05 (PR #227 merged)

### Added — WIP

- [wip] HAB-149 WU1: About screen scaffold (app icon, version, build number, copyright notice) + dashboard entry point icon button; RC kill-switch `about_screen_enabled`; scenarios SC-01, SC-02, SC-05 green

---

## [0.48.11] — 2026-07-04 (PR #225 merged)

### Internal
- [meta] HAB-148: document that ticket state must always be queried from Linear, never from agent memory

---

## [0.48.10] — 2026-07-04 (PR #222 merged)

### Internal
- [meta] HAB-109: apply MIT licence — LICENSE file, README badge and section, licensing research moved to knowledge notes

---

## [0.48.9] — 2026-07-04

### Internal
- [app] Remove 8 orphaned l10n keys, 3 unused analytics event classes, and their corresponding tests; update ANALYTICS_EVENTS.md

---

## [0.48.8] — 2026-07-03 (PR #219 merged)

### Internal
- [meta] HAB-143 WU4: handler orphan detector, `/dead-code-check` skill, debrief integration

---

## [0.48.7] — 2026-07-03 (PR #218 merged)

### Internal
- [wip] HAB-143 WU3: test file orphan detector (`scripts/dead_code/check.py`)

---

## [0.48.6] — 2026-07-03 (PR #216 merged)

### Internal
- [wip] HAB-143 WU2: analytics event orphan detector (`scripts/dead_code/check.py`)

---

## [0.48.5] — 2026-07-03 (PR #217 merged)

### Fixed
- [app] HAB-145: onboarding carousel slide overflows on tight viewports (iPhone 17 Pro simulator); SVG image now shrinks below 160 pt when available height is limited

---

## [0.48.4] — 2026-07-02 (PR #215 merged)

### Internal

- [wip] HAB-143 WU1: script skeleton + l10n orphan detector (`scripts/dead_code/check.py`); updates `docs/ARCHITECTURE.md`

## [0.48.3] — 2026-07-02 (PR #214 merged)

### Meta

- [meta] HAB-141 debrief: notes template + adjust-N convention for reopened tickets; debrief skill reads existing notes; HAB-143 created for dead code automation

## [0.48.2] — 2026-07-01 (PR #213 merged)

### Fixed

- [user] Dashboard now reliably shows the updated showup status after you mark a showup done or failed by tapping a notification — the previous release fixed this partially but the fix didn't take effect in all cases
- [app] HAB-141: fixed root cause (dashboard signal was written to a detached ProviderContainer instead of the widget tree's ProviderScope); removed "Mark done" notification quick action and associated foreground/background handlers; removed _container singleton

## [0.48.1] — 2026-07-01 (PR #212 merged)

### Meta

- [meta] HAB-142 debrief: no workflow changes — audit correctly caught color system issues during review; overall process held up well

## [0.48.0] — 2026-07-01 (PR #211 merged)

### Fixed

- [user] Scrolling content on the showup detail, pact detail, and pact timeline screens now moves cleanly under the navigation bar instead of clipping into it
- [user] The gap at the bottom of the showup and pact detail screens on iPhone is gone — content now scrolls all the way to the home indicator edge

## [0.47.1] — 2026-06-30 (PR #209 merged)

### Fixed

- [user] Opening a showup from a notification and marking it done or failed now correctly updates the dashboard when you navigate back

## [0.47.0] — 2026-06-30 (PR #207 merged)

### Added

- [user] Redeem an auto-failed showup by adding a note and tapping "Mark as Done (redeem)" — available within the last 7 days, disabled until a note is saved

## [0.46.8] — 2026-06-30 (PR #206 merged)

### Added — WIP

- [wip] HAB-139 WU1: add `redeemable` provenance field to Showup; SQLite v3→v4 migration; Firestore sync; manual-fail wires redeemable=false

## [0.46.7] — 2026-06-29 (PR #205 merged)

### Added — Test

- [test] HAB-139 WU0: integration scenario stubs for showup redemption flow

## [0.46.6] — 2026-06-29 (PR #204 merged)

### Changed — Meta

- [meta] HAB-126 debrief: plan skill asks about architectural intent before reading codebase; gates on unworkable intent with explicit proceed/abandon choice

## [0.46.5] — 2026-06-27 (PR #201 merged)

### Changed — Meta

- [meta] HAB-120: port brief, draft-scenarios, debrief, note skills + shared harness to yuriys-agentic-boyz; track .claude/hooks/ in git; fix block-main-writes.sh for cross-repo commits

## [0.46.4] — 2026-06-27 (PR #200 merged)

### Changed — Meta

- [meta] HAB-137 debrief: boundary question for generalise tickets in brief skill; scope confirmation prompt in implement skill

---

## [0.46.3] — 2026-06-27 (PR #199 merged)

### Changed — Meta

- [meta] HAB-137: generalise skill harness — extract project config and PM tool mapping into shared files

---

## [0.46.2] — 2026-06-27

### Changed — Meta

- [meta] HAB-116 debrief: knowledge base entry from Linear comments

---

## [0.46.1] — 2026-06-27

### Changed — Meta

- [meta] HAB-128 debrief: per-language canonical terms table filled in GLOSSARY.md; What's New style guardrails with examples added to ship skill

---

## [0.46.0] — 2026-06-27

### Changed — Localisation

- [user] HAB-128: improved translation consistency in French, German, and Russian
- [app] HAB-128: showup → séance (FR), явка (RU), Showup (DE); Zeitleiste → Verlauf (DE); Fait → Réalisé (FR); beenden → stoppen (DE)

---

## [0.45.15] — 2026-06-27 (PR #195 merged)

### Changed — Meta

- [meta] HAB-130 debrief: knowledge base entry + `/debrief` always creates branch+PR

---

## [0.45.14] — 2026-06-27

### Changed — Meta

- [meta] HAB-130 WU2: `/debrief` writes retrospective to `docs/knowledge/notes/HAB-XX.md`; fix stale `docs/WORKFLOW.md` reference

---

## [0.45.13] — 2026-06-27 (PR #193 merged)

### Added — Meta

- [wip] HAB-130 WU1: knowledge vault (`docs/knowledge/`), `/note` skill, and slash command stub

---

## [0.45.12] — 2026-06-27 (PR #191 merged)

### Changed — CI

- [ci] HAB-134: configurable workflow_dispatch inputs (android/ios/environment/deploy); dispatch_plan.py wired into check-skip; build and distribute jobs gated on per-platform flags; group_alias driven by environment input

---

## [0.45.11] — 2026-06-27 (PR #190 merged)

### Changed — CI

- [wip] HAB-134 WU1: dispatch_plan.py decision helper + unit tests (build/distribute flag computation for configurable workflow_dispatch runs)

---

## [0.45.10] — 2026-06-27 (PR #189 merged)

### Changed — Skills

- [meta] Added "Mirror, don't lead" and "The user's responsibility" principles to shared dialog guidelines (HAB-136)

---

## [0.45.9] — 2026-06-27 (PR #188 merged)

### Changed — CI

- [ci] Build and distribution are now skipped entirely when the newest CHANGELOG entry contains no `[user]` or `[app]` bullets; `version-*-none` tag eliminated

---

## [0.45.8] — 2026-06-27 (PR #185 merged)

### Changed — Pact Timeline

- [user] Recent showups are now shown individually for the past 7 days, so you always see each day clearly no matter how consistent your streak has been
- [app] Section header updated from "The most recent showups" to "Showups from the last N days" in all four locales

---

## [0.45.7] — 2026-06-26 (PR #184)

### Changed — Workflow

- [meta] Split docs/WORKFLOW.md into FEATURE_WORKFLOW.md (feature development) and TROUBLESHOOT_WORKFLOW.md (bugs, CI failures, infrastructure issues); each file cross-references the other
- [meta] TROUBLESHOOT_WORKFLOW captures lessons from HAB-132: open a ticket before the second fix attempt; include OSS health checks in trade-off analysis

---

## [0.45.6] — 2026-06-26 (PR #183)

### Changed — CI

- [ci] Replace firebase-tools `appdistribution:distribute` with direct Firebase App Distribution REST API calls (gcloud auth + curl) — eliminates the firebase-tools auth problem entirely; root cause was an explicit `@13` pin that predated v14's ADC fix
- [ci] Switch download-artifact to v8.0.1 (Node 24 native)
- [ci] Enable `workflow_dispatch` builds from feature branches for Android-only test runs without merging to main

---

## [0.45.5] — 2026-06-26 (PR #182)

### Changed — CI

- [ci] Use google-github-actions/auth@v2 to set up Application Default Credentials — replaces manual GOOGLE_APPLICATION_CREDENTIALS wiring which firebase-tools 13.x does not pick up reliably

---

## [0.45.4] — 2026-06-26 (PR #181)

### Changed — CI

- [ci] Activate service account via gcloud before firebase distribute — workaround for firebase-tools not picking up GOOGLE_APPLICATION_CREDENTIALS on GitHub Actions runners

---

## [0.45.3] — 2026-06-25 (PR #180)

### Changed — CI

- [ci] Revert Firebase App Distribution auth back to service account JSON (GOOGLE_APPLICATION_CREDENTIALS); add JSON validation step to catch malformed secret values early; FIREBASE_TOKEN approach deprecated by firebase-tools

---

## [0.45.2] — 2026-06-25 (PR #179)

### Changed — CI

- [ci] Switch Firebase App Distribution auth from service account JSON (GOOGLE_APPLICATION_CREDENTIALS) to FIREBASE_TOKEN — the previous approach broke on June 25

---

## [0.45.1] — 2026-06-25 (HAB-116 debrief)

### Changed — Workflow and skill improvements

- [meta] brief skill: add visual alignment step (ASCII mockup) for UI-heavy features before ticket creation
- [meta] plan skill: clarify scenario-timing language — "filled in WUN" for scenarios blocked on later-WU UI
- [meta] workflow: add algorithm + pagination compatibility check to plan phase; add [wip] CHANGELOG tag guidance for intermediate WU merges
- [ci] changelog lint: register [wip] as a valid classification tag (skips build and distribution; preserves release-notes aggregation)
- [meta] versioning: document [wip] tag behaviour and its interaction with release-notes accumulation

---

## [0.45.0] — 2026-06-25 (HAB-129, PR #177)

### Fixed — Timeline QA fixes

- [user] Isolated showups in the history section are now tappable and editable — previously a single showup rendered as a non-interactive streak label
- [app] Date formatter now respects the OS Region setting when the app language has no country code (e.g. plain "English") — dates now show in the correct regional order (dd/MM/yyyy for European regions)

---

## [0.44.14] — 2026-06-25 (HAB-116 WU7, PR #176)

### Added — Pact timeline screen (Android)

- [user] Pact timeline screen is now available on Android — tap "View Timeline" on the pact detail screen to see the full history of a pact
- [user] Timeline shows all milestone types: pact creation, showup streaks, groups, individually-noted showups, tail-zone single showups, and the current state or conclusion
- [user] Tapping a noted showup or a single tail-zone showup opens the showup detail screen
- [app] `PactTimelinePageAndroid` — Material spine layout with golden-ratio columns, section-header divider, and locale-aware dates; mirrors the iOS design
- [app] `PactDetailPageAndroid` now accepts `pactTimelineEnabled` + `onOpenTimeline`; entry-point button gated behind `pact_timeline_enabled` Remote Config flag

---

## [0.44.13] — 2026-06-24 (HAB-116 WU6.2, PR #175)

### Changed — Pact timeline fixes (iOS)

- [user] Timeline dates now match the regional date format of the device (e.g. European devices show day-first ordering)
- [user] Each timeline row now shows the date on the left and the milestone label on the right, making them easier to tell apart at a glance — applies to all milestone types
- [app] `CurrentStateMilestone.showupsRemaining` now reflects the total schedule remaining (`ShowupGenerator.countTotal − done − failed`) rather than the count of already-generated pending showups
- [app] `pact_timeline_milestone_grouping_threshold` default reduced from 10 to 1; RC int-range min reduced from 10 to 1; `pact_timeline_enabled`, `pact_timeline_milestone_grouping_threshold`, and `pact_timeline_no_grouping_tail_size` added to Firebase Remote Config
- [app] All milestone date strings are now italic, including anchor milestones (Pact Created, Current State, Pact Concluded)

---

## [0.44.12] — 2026-06-24 (HAB-116 WU6.1, PR #174)

### Changed — Pact timeline visual redesign (iOS)

- [user] Timeline milestones now display on a continuous vertical spine with a gradient line connecting colored dots — green for done, red for failed, grey for mixed/pending, teal for anchor milestones
- [user] Each milestone shows its date or date range above the status label, making the chronological structure easier to scan
- [user] A "The most recent showups" section header separates the individually-shown tail-zone showups from grouped milestones above
- [user] Returning from a showup detail screen now immediately refreshes the timeline, reflecting any status change without re-opening
- [app] `PactTimelinePageIos` rebuilt with `IntrinsicHeight` + `Row(crossAxisAlignment: stretch)` spine layout and a `CustomPainter` gradient spine line
- [test] Fixed four pre-existing integration test failures in `archive_pact_flow_test.dart` and `pact_note_flow_test.dart` caused by the View Timeline button (added in WU6) pushing archive/save buttons below the ListView viewport

---

## [0.44.11] — 2026-06-23 (HAB-116 WU6, PR #173)

### Application — Pact timeline iOS UI

- [user] Pact detail screen now shows a "View Timeline" button (gated on `pact_timeline_enabled` Remote Config flag); tapping opens the new pact timeline screen
- [user] iOS pact timeline screen: displays all pact milestones in chronological order — pact-created anchor, showup streaks, showup groups, noted showups, single tail-zone showups, and a current-state or pact-concluded anchor
- [user] Noted showups and single tail-zone showups are tappable and open the existing showup detail screen
- [app] `PactTimelineScreen`: new `ConsumerStatefulWidget` orchestrator; fires `pact_timeline` screen-view analytics in `initState`; delegates to `PactTimelinePageIos` on iOS
- [app] `PactTimelinePageIos` + `pact_timeline_formatters.dart`: iOS page widget and pure label/date-range builders for each milestone type
- [app] `PactTimelineOpenedEvent`: new companion analytics event (`pact_timeline_opened`) fired from `PactTimelineViewModel.load()` after successful load; carries `pact_id`, `pact_status`, `milestone_count`

---

## [0.44.10] — 2026-06-23 (HAB-116 WU5, PR #172)

### Application — PactTimelineViewModel

- [app] `PactTimelineState`: new state class; holds `anchorStart`, `anchorEnd`, `milestones` (full grouped list), `isLoading`, `loadError`
- [app] `PactTimelineViewModel`: new `FamilyNotifier` with `load()` (evicts cache, fetches and exposes the full milestone list — no display windowing; grouper compaction is sufficient) and `onMilestoneTapped()` (fires `PactTimelineMilestoneTappedEvent`)
- [app] `pactTimelineViewModelProvider`: new `NotifierProviderFamily<PactTimelineViewModel, PactTimelineState, String>` keyed by `pactId`
- [app] `pactTimelineNowProvider`: new overridable `Provider<DateTime>` for deterministic `CurrentStateMilestone.sortAt` in tests

---

## [0.44.9] — 2026-06-22 (HAB-116 WU4, PR #171)

### Application — PactTimelineCache

- [app] `PactTimelineCache`: new session-scoped in-memory showup cache in `slices/pact/application/`; `Map<String, List<Showup>>` keyed by `pactId`; `get`, `populate`, `evict` API
- [app] `pactTimelineCacheProvider`: new standalone Riverpod provider in `app_providers.dart`; injected into `pactTimelineServiceProvider`; eviction wired from the ViewModel (WU5)
- [app] `PactTimelineService`: now injects `PactTimelineCache`; `loadAll` checks the cache before hitting the DB and populates it on miss

---

## [0.44.8] — 2026-06-22 (HAB-116 WU3, PR #170)

### Application — PactTimelineService assembler

- [app] `PactTimelinePage`: new value object in `slices/pact/application/` holding `anchorStart` (`PactCreatedMilestone`), `anchorEnd` (`CurrentStateMilestone` or `PactConcludedMilestone`), and `milestones` (all grouped showup milestones, oldest-first)
- [app] `PactTimelineService`: new service in `slices/pact/application/`; `loadAll(pactId)` loads all showups, sorts them, groups via injected `PactTimelineGrouper`, and assembles a complete `PactTimelinePage`; no caching (WU4); display windowing is a VM concern (WU5)
- [app] `PactTimelineConfig`: removed `firstPageSize` / `nthPageSize` — pagination is not a service-layer concern; removed the corresponding RC defaults
- [app] `pactTimelineServiceProvider`: new Riverpod provider in `app_providers.dart`; constructs `PactTimelineGrouper` from RC config (sentinel `noGroupingTailSize=0` → defaults to `groupingThreshold`) and injects it

---

## [0.44.7] — 2026-06-22 (HAB-116 WU2, PR #169)

### Domain — PactTimelineMilestone sealed union + PactTimelineGrouper

- [app] `PactTimelineMilestone`: new sealed class in `slices/pact/application/` with seven variants — `PactCreatedMilestone`, `ShowupStreakMilestone`, `SingleShowupMilestone`, `ShowupGroupMilestone`, `NotedShowupMilestone`, `CurrentStateMilestone`, `PactConcludedMilestone`; each carries a `sortAt` key for oldest-first ordering
- [app] `PactTimelineGrouper`: pure, dependency-free class in `slices/pact/application/`; constructor params `groupingThreshold` and `noGroupingTailSize` (defaults to `groupingThreshold` via initializer list); `group(showups)` produces showup-derived milestones — streak items (≥ threshold), group items (mixed/short, < threshold), individual `SingleShowupMilestone` per tail-zone showup, `NotedShowupMilestone` for any noted showup; pending showups are filtered before processing

---

## [0.44.6] — 2026-06-22 (HAB-116 WU1, PR #168)

### Config — pact timeline RC params, FeatureFlags, PactTimelineConfig, analytics event classes

- [app] `RemoteConfigDefaults`: add `pact_timeline_enabled` (default `true`), `pact_timeline_milestone_grouping_threshold` (default `10`), `pact_timeline_no_grouping_tail_size` (default `10`), `pact_timeline_first_page_size` (default `20`), `pact_timeline_nth_page_size` (default `10`); add bounded `intRanges` for all four params and for `max_active_pacts`; change `allowedValues` and `intRanges` to non-nullable-value maps (absent key = no constraint)
- [app] `FeatureFlags`: add `pactTimelineEnabled` getter
- [app] `PactTimelineConfig`: new class in `slices/pact/application/`; reads five RC params directly (no sentinel resolution)
- [app] `pact_timeline_analytics_events.dart`: add `PactTimelineAnalyticsScreen`, `PactTimelineLoadMoreEvent`, `PactTimelineMilestoneTappedEvent`
- [app] `docs/FEATURE_TOGGLES.md`: add `pact_timeline_enabled` row

---

## [0.44.5] — 2026-06-21 (HAB-116, PR #167)

### Tests — HAB-116 WU0: pact timeline screen integration scenarios

- [test] `integration_test/pact_timeline_flow_test.dart`: 9 scenario stubs covering timeline navigation, anchor events, grouping algorithm (group item, streak item, noted showup, tail zone), pagination with load-more analytics, tappable single-showup, and kill-switch flag-off
- [meta] `docs/ANALYTICS_EVENTS.md`: add `PactTimelineAnalyticsScreen`, `pact_timeline_load_more`, and `pact_timeline_milestone_tapped` entries (approved analytics plan for HAB-116)
- [meta] `docs/ARCHITECTURE.md`: document `PactTimelineConfig`, `PactTimelineGrouper`, `PactTimelineMilestone`, `PactTimelineCache`, `PactTimelineService`, `PactTimelinePage`; note `pact_timeline_enabled` kill-switch

---

## [0.44.4] — 2026-06-21 (HAB-125, PR #165)

### Meta — HAB-125 debrief: scenario stubs, feature toggle gate, rework checkpoint

- [meta] `skills/verify/draft-scenarios/SKILL.md`: step 5 now writes `// TODO:` comment stubs instead of full test code; `implement` fills in driver calls per WU
- [meta] `skills/build/implement/SKILL.md`: step 4 note to replace stubs before writing production code; added rework cycle checkpoint — at cycles 4, 7, 10, … ask Continue / Simplify / Drop and invoke `plan` if scope is reduced
- [meta] `docs/WORKFLOW.md`: brief-first rule for tickets lacking a UX spec; RC kill-switch consideration for new user-facing features; mandatory full review loop in multi-WU WU cycle
- [meta] `skills/design/plan/SKILL.md`: plan must include RC kill-switch flag for new user-facing features

---

## [0.44.3] — 2026-06-21 (PR #164)

### Fixed

- [user] Archived pacts now animate out smoothly when collapsed — previously items disappeared instantly before the size animation ran

---

## [0.44.2] — 2026-06-21 (PR #163)

### Meta — HAB-114 debrief: multi-WU workflow improvements

- [meta] `docs/WORKFLOW.md`: extracted multi-WU rules into dedicated `### 4.1 Multi-WU tickets` subsection (WU0 PR, one-WU-one-branch, WU cycle)
- [meta] `skills/design/plan/resources/plan-template.md`: added `Branch` column to WU table so branch names are pre-named in the plan comment
- [meta] `skills/build/implement/SKILL.md`: step 3 now explicitly enforces one-WU-one-branch and always creates fresh from `origin/main`
- [meta] `skills/manage/debrief/SKILL.md`: added step 5.1 — approved changes are committed and PRed on `feature/HAB-XX-debrief` before posting the Linear comment

---

## [0.44.1] — 2026-06-21 (PR #161)

### Meta — debrief skill, brief rename, shared dialog principles

- [meta] New `/debrief HAB-XX` skill — post-ticket retrospective: structured dialog, proposes workflow/skill/docs improvements, posts summary as a Linear comment
- [meta] Renamed `/describe-feature` → `/brief`; symmetric pair: `/brief` before a ticket, `/debrief` after
- [meta] Extracted `skills/shared/dialog-principles.md` — non-judgmental framing rules shared by both `brief` and `debrief`
- [meta] `/ship` now proposes `/debrief` after reporting the merge

---

## [0.44.0] — 2026-06-21 (HAB-114, PR #160)

### Added — archive pacts

- [user] You can now archive finished or cancelled pacts you no longer want to see. An Archive / Unarchive button on the pact detail screen lets you hide pacts away without deleting them. Archived pacts are listed separately and shown only when you tap the Archived chip or the "Archived pacts (N)" row at the bottom of the list.
- [non-user] HAB-114: `Pact.archived` bool field; `PactMapper` reads/writes column; migration v8 adds `archived` column. `PactListViewModel.toggleArchived()` + sort order: active → unarchived-completed → unarchived-stopped → archived-completed → archived-stopped. Archive chip row animated via `AnimatedSize` + `FadeTransition`; fires `pact_archived` / `pact_unarchived` analytics events with `source: detail_screen`.

---

## [0.43.1] — 2026-06-19 (HAB-122, PR #156)

### Meta — PR comprehensibility improvements

- [meta] HAB-122: WU0 scenarios-only PR convention — plan skill always generates a scenarios-first work unit; each subsequent WU lists which scenarios it makes green
- [meta] HAB-122: TDD micro-cycle commits — red→green→refactor→commit per logical unit; PRs are reviewable commit-by-commit
- [meta] HAB-122: `[test]` CHANGELOG tag for test-only PRs (no production code); enforced by `lint.py`, excluded from Firebase distribution
- [meta] HAB-122: new `run-scenarios` skill and `/run-scenarios` command — pre-ship integration test gate with optional HAB-XX filter
- [meta] HAB-122: `ios`/`android` skills now execute all setup steps; `flutter run` handed off to user via `!` prefix

## [0.43.0] — 2026-06-18 (HAB-115, PR #155)

### Added — editable notes on finished and cancelled pacts

- [user] You can now write or edit a free-form note on any finished or cancelled pact. The note appears in a dedicated Notes section on the pact detail screen, pre-filled with the cancellation reason if one was given. The Save button activates only when you have unsaved changes.
- [non-user] HAB-115: `PactNoteSection` shared StatefulWidget with platform-split slots; saves to existing `stop_reason` column — no schema change. Fires `pact_note_saved` analytics event.
- [meta] Review loop added to `docs/WORKFLOW.md` (step 15): wait for both review skills + Codecov patch-coverage report + human comments, fix or explain each, re-review on non-trivial changes, loop until explicit approval.
- [meta] `draft-scenarios` skill step 4 now requires presenting name, description, and numbered steps per scenario before writing to disk.

---

## [0.42.35] — 2026-06-17 (HAB-119, PR #154)

### Changed — ship skill: automatic PRODUCT_SPEC + GLOSSARY update

- [meta] HAB-119: `ship` skill now includes a step 5 that reads the merged PR diff and ticket, proposes edits to `docs/PRODUCT_SPEC.md` and `docs/GLOSSARY.md` for user approval, and includes approved changes in the release commit. Step is skipped for `[meta]`/`[ci]`/`[app]`-only CHANGELOG entries.

---

## [0.42.34] — 2026-06-17 (HAB-118, PR #153)

### Added — draft-scenarios skill + auto-review invocation

- [meta] HAB-118: new `draft-scenarios` skill — drafts scenarios (integration tests) from the ticket spec before implementation begins; scenarios start red and give `implement` a clear red-green target. Slash command `/draft-scenarios HAB-XX: <title>`.
- [meta] `implement` skill now auto-invokes `review-architecture` and `audit-code` simultaneously after opening a PR, removing the need for the orchestrator to trigger them manually.
- [meta] `docs/WORKFLOW.md` step 4 updated to invoke `draft-scenarios`; pre-list callout added alongside `analyze` and `plan`.

---

## [0.42.33] — 2026-06-17 (HAB-124)

### Changed — Firebase App Distribution: selective publishing + on-demand cleanup

- [ci] Selective distribution gate: CI now skips Firebase App Distribution when the CHANGELOG entry has no `[user]` or `[app]` bullet; builds still compile and the build number is still bumped (tagged `version-*-none`).
- [ci] New `cleanup-firebase-builds` workflow (manual `workflow_dispatch`): deletes all Firebase builds except the most recent N (default 10, configurable) on both platforms.
- [ci] `scripts/changelog/distribute.py`: new script that determines the `should_distribute` output used by `resolve-version`.
- [ci] `scripts/changelog/lint.py`: extended with `[app]`, `[meta]`, `[ci]` classification tags; fails on unknown `[xxx]` tags.
- [meta] `docs/VERSIONING.md` and `docs/WORKFLOW.md` updated with the new four-tag taxonomy and pipeline diagram.

---

## [0.42.32] — 2026-06-17 (HAB-117, PR #151)

### Added — describe-feature skill

- [user-none]
- [non-user] HAB-117: new `describe-feature` skill — iterative product dialog that validates a rough idea against the spec and glossary, then creates a scoped Linear ticket. Slash command `/describe-feature`. `summarize` updated to offer "describe something new" at session start.

---

## [0.42.31] — 2026-06-17 (HAB-121, PR #150)

### Changed — Developer workflow docs

- [user-none]
- [non-user] HAB-121: extracted Workflow section from AGENTS.md into docs/WORKFLOW.md; imported via @docs/WORKFLOW.md reference.

---

## [0.42.30] — 2026-06-16 (HAB-113, PR #149)

### Fixed — Dashboard bottom sheet drag behaviour

- [user] Flicking the pact panel upward now reliably opens it fully instead of stopping halfway.
- [non-user] HAB-113: store `_computedMaxSize` alongside `_computedMinSize`; extract `pactsPickSnapTarget` so fast-up velocity targets `maxSize` (fully expanded) rather than the hardcoded 0.55 semi-expanded constant.

---

## [0.42.29] — 2026-06-16

### Improved — Dashboard bottom sheet UX

- [user] Your pact counts (active, done, cancelled) now stay visible as you scroll through the list.
- [non-user] Panel max height computed dynamically so the top edge contacts the calendar/content separator; shadow falls on the calendar.
- [non-user] Sticky header separated from list by a divider that lands at the collapsed sheet bottom edge; header has a subtle drop-shadow for visual hierarchy.
- [non-user] Pact list is independently scrollable below the fixed header; dragging from the handle area works correctly on both platforms.
- [non-user] `NotificationListener` blocks `ScrollNotification` from reaching the `Scaffold` to prevent AppBar elevation-tint changes on Android.

---

## [0.42.28] — 2026-06-14 (HAB-110)

### Added — README badges and Codecov coverage

- [user-none]
- [non-user] CI: `flutter test --coverage` + `codecov/codecov-action@v4` upload in the test job
- [non-user] README.md: CI status, coverage, platform, Flutter, and version badges
- [non-user] `docs/VERSIONING.md`: `CODECOV_TOKEN` secret documented

---

## [0.42.27] — 2026-06-14 (HAB-108)

### Added — Licensing research

- [user-none]
- [non-user] `docs/LICENSING.md`: WU1–WU3 research — licence type primer, MIT recommendation, full dependency compatibility audit (all deps are MIT/BSD/Apache-2.0); WU4 pending licence selection

---

## [0.42.26] — 2026-06-14 (PR #141 merged)

### Added — Firebase Remote Config feature toggles (HAB-107)

- [user-none]
- [non-user] `FeatureFlags` value object + `featureFlagsProvider`; reads `language_selection_enabled` and `network_sync_enabled` from RC
- [non-user] `language_selection_enabled` (default `true`): hides language-picker on dashboard and onboarding carousel when `false`
- [non-user] `network_sync_enabled` (default `true`): all `FirestoreSyncService` methods no-op when `false`; sync status button and Sign in with Google hidden; dirty writes preserved for replay
- [non-user] Debug RC overrides screen split into "FEATURE TOGGLES" and "A/B TESTS" sections; overrides take effect immediately without navigation
- [non-user] `docs/FEATURE_TOGGLES.md` added as flag catalogue; `docs/ARCHITECTURE.md` and `docs/PRODUCT_SPEC.md` updated

---

## [0.42.25] — 2026-06-11 (HAB-101)

### Changed — skill_router domain-driven refactor

- [user-none]
- [non-user] Reorganised `scripts/` into `skill_router/` (core, llm, agentic, providers subpackages) and `changelog/`
- [non-user] Introduced `ToolProvider`/`PMToolProvider`/`VCSToolProvider`/`FilesToolProvider` protocols; replaced string-prefix dispatch with `ProviderRegistry`
- [non-user] Moved `LINEAR_PROJECT_ID` and other constants from hardcoded `constants.py` into domain submodules; `skill_router.toml` now holds project-specific config
- [non-user] Split `__main__.py` into thin shim + testable `app.py`; entry point is now `python3 scripts/skill_router` (no `.py`)
- [non-user] Co-located tests under each module's `tests/` subdir; added GitHub/Files provider coverage (79 tests total, up from 62)
- [non-user] Updated CI test discovery command, all skill stubs, and docs references

---

## [0.42.24] — 2026-06-09 (PR #138 merged)

### Changed — tests audit: tearDown fixes, ShowupDateUtils coverage, stop-pact flow (HAB-99)

- [user-none]
- [non-user] Added `addTearDown(container.dispose)` at each call site in 5 test files that leaked `ProviderContainer`
- [non-user] Added `showup_date_utils_test.dart` covering `startOfDay`/`endOfDay` including month-end, year-end, and leap-year boundaries
- [non-user] Added `stop_pact_flow_test.dart`: integration test that stops a pact via pact detail and asserts status + notification cancellation (HAB-100 regression guard)

---

## [0.42.23] — 2026-06-09 (PR #137 merged)

### Changed — debug menu consolidated, section order established (HAB-104)

- [user-none]
- [non-user] Removed bell icon from dashboard nav bar (debug/profile builds); test notification moved to debug menu top
- [non-user] Debug menu section order: Fire test notification → Seed data → RC overrides
- [non-user] Added nullable `buildTopSection` function slot to `RemoteConfigOverridesScrollView`; scroll view reordered (seed before RC entries)

---

## [0.42.22] — 2026-06-09 (PR #136 merged)

### Changed — Flutter UI audit WU6: debug RC overrides extraction (HAB-98)

- [user-none]
- [non-user] Added `RcEntryEditState` sealed class (`AllowedValues` / `IntRange` / `FreeText`) with `computeSaveValue()`; eliminates duplicated `initState`/`dispose` logic from iOS and Android edit dialogs
- [non-user] Added `SeedSection` with `SeedSectionSlots` for platform-agnostic seed-data rendering; owns `seed-local-button`, `seed-remote-button`, `seed-status-text` keys
- [non-user] Added `RemoteConfigOverridesScrollView` with `RemoteConfigOverridesSlots`; both platform pages now contain only Scaffold chrome and slot definitions
- [non-user] 37 new tests across 3 generic test files; 1708 total tests green

---

## [0.42.21] — 2026-06-09 (PR #135 merged)

### Fixed — stale skill names in implement report-back (follow-up to PR #134)

- [user-none]
- [non-user] `implement/SKILL.md` step 15 now references `review-architecture` and `audit-code` (was `review`/`audit`)

---

## [0.42.20] — 2026-06-08 (PR #134 merged)

### Changed — skill-creator skill + skill refactor to lean SKILL.md + resources (HAB-103)

- [user-none]
- [non-user] Added `/skill-creator` slash command (guided new-skill creation and existing-skill refactor)
- [non-user] Renamed `/review` → `/review-architecture`, `/audit` → `/audit-code`; both default to latest merged PR when called with no argument
- [non-user] Extracted reference material from 8 skills into `resources/` sibling files; SKILL.md files now reference them via `@path`

---

## [0.42.19] — 2026-06-08 (PR #133 merged)

### Changed — Flutter UI audit WU5: dashboard + onboarding extraction (HAB-98)

- [user-none]
- [non-user] Added `DashboardBody` with `buildShowupTile` + `buildNoPactsCta` slots; collapsed `_DashboardContent`, `_CalendarStrip`, `_ShowupList` duplication across both platform pages
- [non-user] Added `DashboardActionDescriptor` / `buildDashboardActions` consolidating `kDebugMode` guards; `onDashboardRcOverridesClosed` deduplicates the reload callback
- [non-user] Added `OnboardingSignInController.signIn` extracting the byte-identical `_onSignIn` async block; platform carousels collapsed from `ConsumerStatefulWidget` to `ConsumerWidget` shells
- [non-user] Added `OnboardingCarouselScaffold` owning `PageController` lifecycle and `ref.listen` animation hook
- [non-user] Fixed fire-and-forget `unawaited()` on sign-in button; now properly awaited
- [non-user] 27 new tests across 4 generic test files; 1671 total tests green

---

## [0.42.18] — 2026-06-08 (PR #132 merged)

### Changed — Flutter UI audit WU4: showup detail extraction (HAB-98)

- [user-none]
- [non-user] Added `ShowupDetailContent` StatefulWidget owning `TextEditingController` lifecycle; accepts `ShowupDetailSlots` record (`buildActionButtons`, `buildNoteField`, `buildSaveButton`, `buildErrorContainer`)
- [non-user] Collapsed `showup_detail_page_ios/android` to `StatelessWidget` Scaffold shells; `ShowupDetailContent` renders common layout using `StatusBadge`, `SectionHeader`, `DateRowTile` from WU1
- [non-user] iOS page now uses `ShowupStatusColors.cupertino` replacing the private `_statusColor` switch
- [non-user] 14 new tests in `showup_detail_content_test.dart`; 1644 total tests green

---

## [0.42.17] — 2026-06-07 (PR #131 merged)

### Changed — Flutter UI audit WU3: schedule step extraction (HAB-98)

- [user-none]
- [non-user] Added `ScheduleDetailsState` mixin — owns `dailyTime`, `weekdayEntries`, `monthlyWeekdayEntries`, `monthlyDateEntries`; provides `initScheduleDetails()` bootstrapper and `buildScheduleDetails()` dispatch
- [non-user] `ScheduleDetailsIosState` and `ScheduleDetailsAndroidState` now mix in `ScheduleDetailsState`; platform state reduces to 5 abstract `buildXxxDetails()` overrides + picker chrome
- [non-user] Mode-picker tile rows in both schedule steps replaced with `OptionTile` (WU1 generic)
- [non-user] 11 new tests in `schedule_details_state_test.dart`

---

## [0.42.16] — 2026-06-07 (PR #130 merged)

### Changed — Flutter UI audit WU2: wizard scaffolding generics (HAB-98)

- [user-none]
- [non-user] Added 5 generic widgets: `WizardStyle`, `WizardStepIndicator`, `WizardPageScaffold`, `HabitNameStep`, `TappableSummaryRow`
- [non-user] Collapsed `pact_creation_page` and `pact_edit_page` (iOS + Android) to navbar/AppBar shell — `PageController`, `FocusNode`, animation guard now in `WizardPageScaffold`
- [non-user] `HabitNameStep` owns controller lifecycle; platform wrappers provide field + warning via callbacks
- [non-user] `TappableSummaryRow` replaces 4 private `_TappableSummaryRow` duplicates; `useInkWell` flag restores Material ripple on Android
- [non-user] 5 new test files; 286 pact UI tests green

---

## [0.42.15] — 2026-06-07 (PR #129 merged)

### Changed — Flutter UI audit WU1: shared UI primitives (HAB-98)

- [user-none]
- [non-user] Added 7 generic widgets/helpers: `PactStatusColors`, `SectionHeader`, `StatusBadge`, `DateRowTile`, `OptionTile`, `OverrideBadge`, `RestartRequiredBanner`
- [non-user] Adopted in `pact_detail_page`, `pact_duration_step`, `reminder_step`, `remote_config_overrides_page` — ~200 LOC of byte-identical private classes removed
- [non-user] 7 new widget/unit tests in `test/slices/{pact,debug}/ui/generic/`

---

## [0.42.14] — 2026-06-07

### Changed — Flutter codebase audit WU6: cross-slice inversion (HAB-97)

- [user-none]
- [non-user] Added `dashboardRefreshSignalProvider` (`StateProvider<int>`) in `slices/dashboard/ui/generic/dashboard_refresh_signal.dart`
- [non-user] `DashboardViewModel.build()` listens to the signal and calls `load()` + invalidates `hasActivePactsProvider`
- [non-user] `pact_creation_screen.dart` and `pacts_summary_bar.dart` now post to the signal instead of importing `dashboardViewModelProvider` directly — cross-slice dependency removed
- [non-user] Cross-slice signals pattern documented in `docs/ARCHITECTURE.md`
- [non-user] 3 new unit tests covering `dashboardRefreshSignalProvider` and signal → VM reload integration

---

## [0.42.13] — 2026-06-07

### Changed — Flutter codebase audit WU5: strict layer rule enforcement (HAB-97)

- [user-none]
- [non-user] Introduced `ShowupService`, `DashboardQueryService`, `PactListQueryService` so UI view models never import repositories directly
- [non-user] `hasActivePactsProvider` now delegates to `PactListQueryService`
- [non-user] 18 new unit tests covering all three services
- [non-user] Strict layer rule documented in `docs/ARCHITECTURE.md`

---

## [0.42.12] — 2026-06-07

### Changed — Flutter codebase audit WU4: comment hygiene — UI + theme + navigation + l10n (HAB-97)

- [user-none]
- [non-user] 1062 net lines removed across 25 files in `lib/slices/*/ui/`, `lib/theme/`, `lib/navigation/`, `lib/l10n/date_formatters.dart`
- [non-user] Removed narration comments, boilerplate field/class docs, divider lines; kept invariants, PII rules, platform quirks, and non-obvious WHY notes
- [non-user] Added `docs/CODE_STYLE.md` (formatting, linting, comment hygiene rules); updated `AGENTS.md` and `skills/build/implement/SKILL.md` to reference it
- [non-user] Added comment hygiene check to `skills/verify/review/SKILL.md`

---

## [0.42.11] — 2026-06-07 (PR #125 merged)

### Changed — Flutter codebase audit WU3: comment hygiene — domain + application (HAB-97)

- [user-none]
- [non-user] ~50% reduction in `//` lines, ~30% reduction in `///` lines across `lib/domain/` and `lib/slices/*/application/`
- [non-user] Removed narration comments and boilerplate field docs; kept invariants, contracts, and non-obvious WHY notes

---

## [0.42.10] — 2026-06-07 (PR #124 merged)

### Changed — Flutter codebase audit WU2: comment hygiene — infrastructure + main.dart (HAB-97)

- [user-none]
- [non-user] ~50% reduction in `//` lines, ~30% reduction in `///` lines across `lib/main.dart` and `lib/infrastructure/`
- [non-user] Removed narration comments and boilerplate provider docs; kept invariants, no-throw contracts, and non-obvious WHY notes

---

## [0.42.9] — 2026-06-07 (PR #123 merged)

### Changed — Flutter codebase audit WU1: housekeeping (HAB-97)

- [user-none]
- [non-user] Delete stale `lib/features/pact/` directory
- [non-user] Resolve `TODO(HAB-11)` in in-memory repos — convert to "why" note referencing HAB-99
- [non-user] Confirm `first_launch_auth_fix.dart` still needed

---

## [0.42.8] — 2026-06-05 (PR #122 merged)

### Changed — skill_router refactor (HAB-94)

- [user-none]
- [non-user] Split monolithic `scripts/skill_router.py` (~860 lines) into a focused package: `constants`, `frontmatter`, `streaming`, `tool_loop`, `linear_client`, `github_client`, `files_client`, `__main__`
- [non-user] Mirrored test split in `scripts/test_skill_router/`; all 74 tests pass
- [non-user] Stopped auto-loading all doc files into session context (AGENTS.md)

---

## [0.42.7] — 2026-06-04 (PR #121 merged)

### Fixed — Notifications not cancelled after pact stop (HAB-100)

- [user] Stopping a pact now reliably cancels all its pending reminder notifications, even after a cold app restart
- [non-user] `NotificationConstants`: replaced `String.hashCode` (Dart randomises the hash seed per VM process) with FNV-1a 32-bit hash so notification IDs are stable across cold restarts; modulo corrected to `0x40000000` so reminder `[0x0, 0x3FFFFFFF]` and deadline `[0x40000000, 0x7FFFFFFE]` ranges are truly disjoint
- [non-user] `cancelAllRemindersForPact` caller in `PactDetailViewModel.stopPact()` now passes showup IDs so cancellation uses the deterministic hash path instead of the unreliable in-memory registry fallback
- [non-user] All notification ID range bounds written as hex literals for consistency; stability test with hardcoded FNV-1a expected values added
- [non-user] Layer violation fix: `PactDetailViewModel` now reads showups via `pactServiceProvider.getShowupsForPact()` instead of `showupRepositoryProvider` directly
- [non-user] `OnboardingSlideWidget`: spacer wrapped in `Flexible` to prevent column overflow on height-constrained screens (iPhone 17 Pro)

---

## [0.42.6] — 2026-06-02 (PR #120 merged)

### Changed — Documentation audit: GLOSSARY.md, stale-doc removal, skill/experiment fixes (HAB-96)

- [user-none]
- [non-user] Deleted `docs/INJECTIONS.md` (stale since 0.18.1) and `docs/AGENTS.md` (old `.claude/agents/` architecture, superseded by `skills/` in 0.23.2)
- [non-user] New `docs/GLOSSARY.md`: DDD ubiquitous language — canonical domain terms and a term-drift table (session→showup, made→done, cancelled→stopped, weekday→weekly, etc.); registered in AGENTS.md, README.md, and ARCHITECTURE.md
- [non-user] `docs/ARCHITECTURE.md`: fixed stale `reminder/` slice entry and `FirebaseFirestoreClientAdapter` "planned" note; trimmed paragraph-length directory-tree entries to terse one-liners
- [non-user] `README.md`: replaced machine-specific Flutter path with pointer to `CLAUDE.local.md`; fixed stale CI description
- [non-user] `AGENTS.md`: tightened `CLAUDE.local.md` table note (gitignored, contains API keys, never commit)
- [non-user] Skills: `experiment` registry-row format (7 cols, status `pending`); `calibrate` "used by" table added `experiment`+`style`; `audit` `runUpgradeMigrations` method name
- [non-user] Experiments: EXP-002 dates filled; EXP-001/003 + registry start dates harmonised to version strings; EXP-003 stale analytics note removed
- [non-user] `docs/BACKLOG.md`: regenerated with the HAB-95 audit epic and children

---

## [0.42.5] — 2026-05-31 (PR #119 merged)

### Added — FakeFirestoreClient, FaultInjectingFirestoreClient, debug_backend flag, seed data UI, empty state CTA (HAB-90 WU2–WU5)

- [user-none]
- [non-user] `FakeFirestoreClient` + `FakeFirestoreSeedData` (debug/profile only): in-memory `FirestoreClient`; `seed()` (additive), `clear()`, `snapshot()`; defensive copies; lets QA exercise pull/merge path without a live Firestore project
- [non-user] `FaultInjectingFirestoreClient` (debug/profile only): decorator wrapping any `FirestoreClient`; reads `debug_connectivity_state` (perfect/absent/unstable) and `debug_connectivity_stability_percent` from `RemoteConfigService` on every call; injected `Random` for deterministic tests; change via RC overrides screen takes effect immediately without app restart
- [non-user] `debug_backend` RC key (`'real'` / `'local'`): `'local'` wires `LocalAuthService` (auto-signed-in as `localUserId`) + `FaultInjectingFirestoreClient(inner: FakeFirestoreClient)` so QA can test the full sync + connectivity-fault flow without a Firebase project; `'real'` is the default and uses the live Firebase stack unchanged
- [non-user] `LocalAuthService` (debug/profile only): stateful fake `AuthService`; `initialize()` auto-signs-in as `localUserId` (`'local_user_id'`) — no OAuth, no anonymous phase; `signOut()` reverts to anonymous; `linkWithGoogle()` signs back in; no Firebase dependency
- [non-user] `fakeFirestoreClientProvider`: typed `Provider<Object?>` in `app_providers.dart`; avoids importing debug-only `FakeFirestoreClient` in production code; cast to `FakeFirestoreClient?` at debug-only call sites
- [non-user] `RemoteConfigDefaults`: added `debugConnectivityState = 'perfect'`, `debugConnectivityStabilityPercent = 100`, `debugBackend = 'real'`; `allowedValues` for all three keys; new `intRanges` map declaring bounded numeric keys (`debug_connectivity_stability_percent` 0–100, `sync_max_consecutive_failures` 1–20, `onboarding_auto_advance_seconds` 0–60)
- [non-user] `main.dart`: debug/profile builds wire `FaultInjectingFirestoreClient` + `LocalAuthService`/`FakeFirestoreClient` based on `debug_backend` RC key so QA can toggle backend and connectivity faults from the in-app RC overrides screen
- [non-user] `RemoteConfigEntry` gains `intRange: ({int min, int max})?` field + `hasIntRange` getter; populated from `RemoteConfigDefaults.intRanges`
- [non-user] Debug RC overrides UI: bounded numeric keys show a `CupertinoSlider` (iOS) / `Slider` (Android) in the edit dialog instead of a free-text field; saves as integer string; priority order: `allowedValues` → slider → free text; RC debug button added to onboarding carousel nav bar
- [non-user] `DebugSeedDataViewModel` (`AutoDisposeNotifier`, debug/profile only): `seedLocalPacts()` clears SQLite and creates N pacts (N from `max_active_pacts` RC key, clamped ≥ 1) with deterministic IDs and Mon–Fri 08:00 weekly schedule; `seedRemotePacts()` seeds `FakeFirestoreClient` under `localUserId`; `hasFakeBackend` getter gates remote-seed visibility
- [non-user] RC overrides pages (iOS + Android) gain a "SEED DATA" section with "Regenerate local pacts" and "Regenerate remote pacts" buttons; remote button visible only when `debug_backend = local`; busy/done/error status text shown below buttons
- [non-user] Dashboard empty state: when user has no pacts, shows `_NoPactsCta` widget with `l10n.noPactsDescription` text and a primary "Create a pact" button instead of a blank area; FAB (Android) and + button (iOS) are now always visible regardless of pact count
- [non-user] `AppHarness.create()` gains `firestoreClient` param: when provided, `firestoreClientProvider` is overridden instead of `syncServiceProvider`, letting the real `FirestoreSyncService` run end-to-end against `FakeFirestoreClient` or `FaultInjectingFirestoreClient`
- [non-user] 2 new integration tests (`fake_firestore_sync_flow_test.dart`): (1) `pullRemoteChanges` merges `FakeFirestoreClient` data onto dashboard after sign-in; (2) `FaultInjectingFirestoreClient` absent mode prevents remote data from appearing
- [non-user] 13 new `DebugSeedDataViewModel` unit tests; 12 new `LocalAuthService` unit tests; 5 new `RemoteConfigOverridesViewModel` tests; 4 new slider/picker widget tests each on iOS and Android; 2 new `app_container_test.dart` unit tests; 1515 total passing, analyzer clean

## [0.42.4] — 2026-05-29 (PR #118 merged)

### Changed — RC-configurable circuit breaker failure threshold (HAB-90 WU1)

- [user-none]
- [non-user] `RemoteConfigDefaults`: added `syncMaxConsecutiveFailures = 5` constant + `'sync_max_consecutive_failures'` key in `all` map and `allowedValues` map (null = free-value integer, shows text field in debug RC overrides UI)
- [non-user] `SyncCircuitBreaker`: replaced hardcoded `static const _maxConsecutiveFailures = 5` with constructor parameter `{int maxConsecutiveFailures = 5}` — default preserved, all existing call sites unchanged
- [non-user] `syncCircuitBreakerProvider`: reads threshold from `remoteConfigServiceProvider` via `ref.read` at construction time; `> 0` guard falls back to `RemoteConfigDefaults.syncMaxConsecutiveFailures` when RC key is absent/unset (returns 0)
- [non-user] 9 new tests: custom threshold constructor, opens/stays halfOpen at custom threshold, default-5 validation, provider reads RC threshold, provider default, provider fallback-guard (RC returns 0); 1427 total passing, analyzer clean

## [0.42.3] — 2026-05-29 (PR #117 merged)

### Changed — LM Studio tool-calling loop + Linear context pre-injection (HAB-93)

- [user-none]
- [non-user] `skill_router.py`: multi-turn OpenAI tool-calling loop (`chat_completion_with_tools`) — sends `tools` parameter, executes returned `tool_calls`, appends `role: "tool"` results, repeats until final answer or `MAX_TOOL_TURNS = 20`; replaces `needs_session_tools` guard for skills that declare `tools:` in frontmatter
- [non-user] Tool groups supported: `linear` (4 tools: `linear_get_issue`, `linear_list_states`, `linear_update_issue_state`, `linear_create_comment`), `github` (5 tools: `github_get_pr`, `github_list_pr_files`, `github_post_pr_comment`, `github_post_pr_inline_comment`, `github_merge_pr`), `files` (3 tools: `read_file`, `write_file`, `run_bash`)
- [non-user] `read_frontmatter` extended to 6-tuple `(effort, reasoning, needs_session_tools, context, tools, body)` — new `tools` field is a list parsed from `tools: linear,github,files` frontmatter
- [non-user] `_build_tools(groups)` assembles the OpenAI tool-definitions list; `_execute_tool()` dispatches by name to Linear GraphQL, `gh` CLI subprocess, or filesystem/Bash executors
- [non-user] `context: linear` frontmatter handler: pre-fetches open issues and active milestone from Linear GraphQL (`LINEAR_API_KEY` env var) and prepends formatted markdown block before sending to LM Studio — for read-only summarize use-case
- [non-user] `skills/manage/ship/SKILL.md`, `skills/verify/audit/SKILL.md`, `skills/build/implement/SKILL.md`: `needs_session_tools: true` → `tools: linear,github,files` / `tools: github,files` so these skills route to the tool-calling loop on lm-studio-tier models
- [non-user] `skills/manage/summarize/SKILL.md`: `needs_session_tools: true` → `context: linear`; body updated with dual-path instructions (LM Studio: copy pre-fetched block; Claude Code fallback: call `mcp__linear__*`)
- [non-user] 72 unit tests (up from 33); covers `_build_tools`, `_execute_tool` dispatch, multi-turn loop (final answer, tool call+dispatch, max-turns, network error), and all new `main()` paths

## [0.42.2] — 2026-05-28 (PR #116 merged)

### Changed — LM Studio routing script + session-tool guard (HAB-91 WU2)

- [user-none]
- [non-user] `scripts/skill_router.py` — new script routing lm-studio-tier skills to LM Studio's local OpenAI-compatible API; exits non-zero so the stub falls back to Claude Code on failure
- [non-user] `scripts/test_skill_router.py` — 33 unit tests covering all exit-code paths; run via `python3 scripts/test_skill_router.py`; hooked into CI `test` job
- [non-user] `needs_session_tools: true` frontmatter flag added to 7 skill files (summarize, ship, implement, audit, style, ios, android); script exits 2 immediately so these skills always fall back to Claude Code where MCP and Bash tools are available
- [non-user] 7 lm-studio command stubs updated from TODO passthrough to script-routing format with fallback instructions; all stubs changed from `python` to `python3`
- [non-user] `skills/manage/ship/SKILL.md` step 1 gains a multi-WU precondition: if the issue has pending ⏳/🔄 WU items, ship moves to In Progress and adds a comment instead of closing
- [non-user] `skills/configure/calibrate/SKILL.md` step 5a fully defines the lm-studio stub format and documents `needs_session_tools` behaviour
- [non-user] HAB-93 created: research ticket for enabling proper tool-calling in LM Studio-routed skills

## [0.42.1] — 2026-05-28 (PR #115 merged)

### Changed — Skill tier routing: Claude-tier skills dispatched to correct model (HAB-91 WU1)

- [user-none]
- [non-user] `plan` and `calibrate` command stubs updated to spawn an `Agent(model: "opus")` subagent — these are THOROUGH+ARCHITECTURAL skills that benefit from the most capable model
- [non-user] `analyze`, `experiment`, and `review` stubs remain local execution (FOCUSED+ARCHITECTURAL = sonnet = default session model; spawning adds overhead with no benefit)
- [non-user] `docs/MODEL_TIERS.md` active mapping gains a `Claude Code alias` column (`opus`/`sonnet`/`lm-studio`) and lists models in a table with access method (Anthropic API vs LM Studio local)
- [non-user] `qwen/qwen3-8b (MLX, 4-bit)` added to available models; replaces `claude-haiku-4-5` for RAPID+TACTICAL and RAPID+MECHANICAL tiers
- [non-user] `calibrate` SKILL.md step 5a added: routing rule (spawn up / run locally / route to lm-studio) and stub maintenance instructions for future recalibrations
- [non-user] TODO markers added to 7 lm-studio-tier stubs pending WU2 (LM Studio routing script)

---

## [0.42.0] — 2026-05-27 (PR #114 merged)

### Added — Debug Remote Config overrides UI (HAB-89 WU2)

- [user-none]
- [non-user] `RemoteConfigOverridesPageIos` and `RemoteConfigOverridesPageAndroid` — debug/profile-only screens listing all RC keys with effective values and OVERRIDE/DEFAULT badges; entry point gated on `kDebugMode || kProfileMode` via a wrench/tune icon in the dashboard nav bar
- `RemoteConfigOverridesViewModel` (`AutoDisposeNotifier`) — builds `RemoteConfigEntry` list from `RemoteConfigOverrideStore` + `RemoteConfigService`; exposes `setOverride`, `clearOverride`, `clearAllOverrides`
- `RemoteConfigDefaults.allowedValues` map — declares constrained keys (`notification_text_variant`, `post_deadline_notification_behavior`, `exp_003_commitment_confirmation`) so the UI shows a segmented/radio picker instead of a free-text field for those keys
- 32 new tests (11 unit + 11 iOS widget + 10 Android widget); analyzer clean

---

## [0.41.0] — 2026-05-27 (PR #113 merged)

### Added — Debug Remote Config override layer: service layer (HAB-89 WU1)

- [user-none]
- [non-user] `RemoteConfigOverrideStore` abstract interface (`lib/infrastructure/remote_config/contracts/`) — sync reads, async writes; `getOverride(key)` returns `null` when no override is set; `setOverride`/`clearOverride`/`getAllOverrides` round out the API
- [non-user] `NoopRemoteConfigOverrideStore` — const no-op default; wired as `remoteConfigOverrideStoreProvider` in tests and release builds
- [non-user] `SharedPreferencesRemoteConfigOverrideStore` — persists overrides under `rc_override_<key>` prefix; synchronous reads via SharedPreferences in-memory cache; async writes via `prefs.setString`/`prefs.remove`
- [non-user] `OverridableRemoteConfigService` — wraps any inner `RemoteConfigService` + an `RemoteConfigOverrideStore`; checks the store first on every `getInt`/`getBool`/`getString`/`getDouble` call; falls back to the inner service when no override is set or the stored string can't be parsed to the target type
- [non-user] `remoteConfigOverrideStoreProvider` added to `app_providers.dart`; defaults to `NoopRemoteConfigOverrideStore`; overridden in debug/profile builds via `AppContainer.overrides`
- [non-user] `AppContainer.overrides` gains optional `remoteConfigOverrideStore` parameter
- [non-user] `main.dart` debug/profile path: creates `SharedPreferencesRemoteConfigOverrideStore(prefs)` and `OverridableRemoteConfigService(inner: NoopRemoteConfigService(), store: store)`; wires both via `AppContainer.overrides`; release path unchanged (Firebase Remote Config directly)
- [non-user] `docs/ARCHITECTURE.md` updated: `remote_config/` directory tree expanded with the four new files; Remote Config infrastructure paragraph updated to describe the debug override layer
- [non-user] 63 new tests: `noop_remote_config_override_store_test.dart` (5), `shared_preferences_remote_config_override_store_test.dart` (10), `overridable_remote_config_service_test.dart` (15), `app_container_test.dart` +2; `integration_test/remote_config_overrides_flow_test.dart` (6); 1385 tests passing, analyzer clean

---

## [0.40.6] — 2026-05-26 (PR #111 merged)

### Fixed — iOS nav bar turns white on scroll in detail and wizard screens (HAB-88)

- `CupertinoNavigationBar` now keeps the mint surface colour when content scrolls underneath it on pact detail, showup detail, pact creation, and pact edit screens
- Root cause: all four screens set `backgroundColor` on `CupertinoPageScaffold` but not on `CupertinoNavigationBar`; Cupertino fell back to `CupertinoColors.systemBackground` (white) on scroll
- Fix: added `backgroundColor: Theme.of(context).colorScheme.surface` to the `CupertinoNavigationBar` in all four affected files
- 7 new widget tests verify the nav bar and scaffold background colors match the theme surface color

---

## [0.40.5] — 2026-05-25 (PR #110 merged)

### Fixed — Calendar strip selected day resets to today on navigation return (HAB-87)

- Selecting a day other than today in the dashboard calendar strip and then navigating to a showup detail and back no longer resets the selection to today
- `DashboardViewModel._loadInner()` now preserves `selectedDayIndex` when reloading on the same calendar date; it only resets to today on the first load or when the date crosses midnight and `todayIndex` shifts

---

## [0.40.4] — 2026-05-25 (PR #109 merged)

### Fixed — CI builds broken by builtInKotlin migration

- Android: pin `org.jetbrains.kotlin.android version 2.2.20 apply false` in `settings.gradle.kts` — Flutter 3.44's built-in Kotlin defaults to 2.0.0 but Firebase 12.4.1 requires Kotlin 2.2.0; the version declaration overrides the default without re-applying the plugin
- iOS: add `pod repo update` step before `flutter build ios` in CI — macOS runner's CocoaPods specs index was stale, could not resolve `flutter_timezone` 5.0.2

---

## [0.40.3] — 2026-05-25 (PR #108 merged)

### Fixed — Migrate Android build to Flutter built-in Kotlin (HAB-86)

- Set `android.builtInKotlin=true` in `gradle.properties` to opt in to Flutter 3.44's built-in KGP management; removes the duplicate-registration warning that will become a build error in a future Flutter release
- Removed explicit `id("kotlin-android")` from `android/app/build.gradle.kts` and the KGP version declaration from `android/settings.gradle.kts`
- Bumped `flutter_timezone ^3.0.0 → ^5.0.0`; adapted the one call site: `getLocalTimezone()` now returns `TimezoneInfo` — IANA string accessed via `.identifier`
- Package upgrades: firebase_analytics 12.4.1, firebase_remote_config 6.5.1, firebase_auth 6.5.1, firebase_core 4.9.0, google_sign_in_android 7.2.11, cloud_firestore 6.4.1
- iOS Firebase kept on CocoaPods (SPM migration deferred to a separate ticket)

---

## [0.40.2] — 2026-05-25 (PR #107 merged)

### Changed — Stabilise integration tests and migrate to iOS simulator (HAB-76)

- [user-none] Integration test suite made platform-agnostic: `_swipeWizardForward` in `create_pact_flow_test.dart` now tries the iOS PageView key first, falling back to Android — tests run on both platforms without modification; `(Android)` suffix removed from all integration test group names
- [user-none] `waitFor` default timeout increased from 5 s to 10 s; two fixed-time `pump(500 ms)` waits in `showup_to_pact_navigation_flow_test.dart` replaced with `pumpAndSettle()` for deterministic animation settling
- [user-none] CI integration test job switched from Android emulator on `ubuntu-latest` to iOS simulator on `macos-latest` (Android emulator consistently hit a disk-space FATAL at AVD creation); job kept but disabled (`if: false`) — integration tests run locally as the pre-merge gate
- [user-none] Workflow updated (AGENTS.md): integration tests authored after plan approval and before implementation; opportunistic changes during implementation require an integration test first; local integration test run required before invoking ship

---

## [0.40.1] — 2026-05-24 (PR #106 merged)

### Fixed — Past showups not generated when app is opened after a long absence (HAB-85)

- [user] When a user reopens the app after an extended absence all showups that fell in the gap between the last generated showup and today are now generated and immediately auto-failed, so pact history and stats accurately reflect the missed period
- `getLatestScheduledAtForPact(pactId)` added to `ShowupRepository` interface and both implementations (`InMemoryShowupRepository`, `SqliteShowupRepository`) — returns the max `scheduledAt` for a pact, or `null` if no showups have been persisted
- Gap-fill pass added to `DashboardViewModel._loadInner()`, running before the existing forward generation: for each active pact it checks the latest persisted showup date, and if there is a gap up to yesterday it generates the missing showups via `ShowupGenerationService` and marks each one failed immediately; `ShowupAutoFailedEvent` fires per gap showup; reminders are cancelled; per-showup errors are isolated so one bad row cannot block the rest
- The pass is idempotent: once the gap is filled `getLatestScheduledAtForPact` returns a date ≥ today and no additional work is done on subsequent loads
- 4 new SQLite tests and 5 new `DashboardViewModel` gap-fill tests; 1342 tests passing, analyzer clean

---

## [0.40.0] — 2026-05-24 (PR #105 merged)

### Added — Card-based schedule editor in pact creation and editing (HAB-80)

- [user] The schedule step in the pact creation and editing wizards now uses a clean card-based layout — add weekly or monthly time slots as individual cards, with a time picker per card and a toggle for each weekday.
- [user] New pacts default to a Monday–Friday 08:00 weekly slot so most users can tap straight through the schedule step without any changes.
- `SlotSchedule` sealed class (`WeeklySlot`, `MonthlySlot`) added to the domain; `PactBuilder.fromPact()` migrates legacy `DailySchedule`/`WeeklySchedule`/`MonthlyByWeekdaySchedule`/`MonthlyByDateSchedule` to `SlotSchedule` transparently on edit
- `SlotScheduleEditor` shared widget (`generic/`) handles slot add/remove, weekday toggling, and time-picker callbacks; injected `showTimePicker` keeps iOS/Android pickers platform-native
- `ScheduleCodec` extended to encode and decode `SlotSchedule` round-trips
- `ShowupGenerator` extended to generate showups from `SlotSchedule`
- `scheduleCardWeekly` / `scheduleCardMonthly` l10n keys added in EN/FR/DE/RU
- 7 integration tests, 15 `SlotScheduleEditor` widget tests, and 223 `ShowupGenerator` slot tests added; 1333 tests passing, analyzer clean

---

## [0.39.1] — 2026-05-23 (PR #104 merged)

### Fixed — First showup appears already failed when wizard takes too long (HAB-84)

- [user] Creating a pact now correctly skips the first showup's slot when you finish the wizard after the slot's window has already closed — no more instant auto-fail on the first showup.
- `pactCreationSubmitNowProvider` introduced alongside `pactCreationTodayProvider`; `submit()` now reads the clock fresh at submit time instead of reusing the stale wizard-open timestamp, preventing a showup from being generated after its window has already closed.
- Filter predicate upgraded from `scheduledAt >= now` to `scheduledAt + duration > now` across `PactService.createPactFromBuilder`, `ShowupGenerator.countTotal`, and `ShowupGenerationService.ensureShowupsExist`; the window-end comparison correctly keeps a slot that is still open at submit time (e.g. submitted at 9:05 inside a 9:00–9:30 window).

## [0.39.0] — 2026-05-23 (PR #103 merged)

### Changed — Wizard UX: auto-keyboard on habit-name step; tappable step indicator (HAB-82)

- [user] The keyboard now opens automatically when the creation or edit wizard starts on the habit-name step, and closes when swiping to any other page
- [user] Tapping a segment in the step indicator bar now jumps directly to that step in all four wizards (creation iOS/Android, edit iOS/Android)
- `HabitNameStep{Ios,Android}` gain an optional `FocusNode` param and `autofocus: true`; page containers manage focus via `_handlePageChanged` (request on page 0, unfocus otherwise)
- `GestureDetector(behavior: HitTestBehavior.opaque)` wraps each step indicator segment, wired to `onJumpToStep`; missing widget keys added to Android creation segments for test parity
- `_isProgrammaticAnimation` flag suppresses intermediate `onPageChanged` callbacks during `animateToPage` jumps, preventing the step indicator from flashing through intermediate pages
- Guard in `didUpdateWidget`: skip `animateToPage` when `isScrollingNotifier.value` is true to avoid fighting a user swipe mid-scroll (fixed Flow 1 integration test regression on Android CI)
- 10 new widget tests; fixed no-op cascade in summary-row test and added missing assertion; 1257 tests passing, analyzer clean

---

## [0.38.0] — 2026-05-23 (PR #101 merged)

### Added — Edit pact: update habit name and reminder after creation

- [user] Active pacts now have an edit button — tap it to rename the habit or change the reminder
- `PactEditScreen` (ConsumerStatefulWidget) — orchestrates the edit wizard; calls `vm.load()` on mount, logs `PactEditAnalyticsScreen` screen view, fires `PactWizardAbandonedEvent(mode: 'editing')` via `PopScope` when dismissed without saving, and pops with `true` on successful save so `PactDetailScreen` can refresh
- `PactEditViewModel` (Riverpod `NotifierProviderFamily<_, String>`) — loads the pact into a pre-populated `PactCreationState` via `PactBuilder.fromPact()`; exposes `setHabitName`, `setReminderOffset`, `clearReminderOffset`, `goToPage`, `markSummaryJumped`, and `save()`; `save()` uses `originalPact.copyWith(...)` to preserve all immutable pact fields (schedule, dates, duration, status), reschedules reminders after a successful write, and fires `PactEditSavedEvent`
- `PactEditPageIos` / `PactEditPageAndroid` — 3-page swipeable wizard (habit name → reminder → summary); reuses `HabitNameStep{Ios/Android}` with `showCommitmentWarning: false` and `ReminderStep{Ios/Android}` unchanged; new `_EditSummaryStep{Ios/Android}` shows only habit + reminder rows as tappable jump-back rows; `_EditStepIndicator` with 3 segments using `kEditWizardPageCount`; `_TappableSummaryRow` fires `PactWizardStepJumpedEvent(mode: 'editing')` via `_onJumpToStep` in the screen
- `kEditSteps` / `kEditWizardPageCount` constants exported from `pact_edit_view_model.dart`; `_editPageIndex()` helper maps `PactWizardStep` enum values to the edit PageView's 0-based index
- `PactDetailPageIos` / `PactDetailPageAndroid` updated: pencil / edit icon button in the nav bar / AppBar shown only when pact is active; showup duration and reminder rows added to the Timeline section as `_LabelValueRow` widgets
- `PactDetailScreen` wires `_onEditPact()` — pushes `PactEditScreen`, reloads detail VM on `pop(true)`
- `PactBuilder.fromPact(Pact)` factory populates all wizard fields from an existing pact
- Analytics: `PactEditSavedEvent` (properties: `has_reminder: bool`) and `PactEditAnalyticsScreen` (screen_name: `pact_edit`) added; `PactWizardAbandonedEvent` and `PactWizardStepJumpedEvent` reused with `mode: 'editing'`
- l10n: `pactEditTitle`, `saveChanges`, `pactEditSaveError` added across EN/FR/DE/RU
- 30 new `PactEditViewModel` unit tests covering all state transitions, save paths, analytics calls, and reminder scheduling; 1239 tests passing, analyzer clean

---

## [0.37.1] — 2026-05-22 (PR #102 merged)

### Fixed — Release notes no longer leak implementation details (HAB-83)

- [user-none]
- `skills/manage/ship/SKILL.md` step 2 now requires every CHANGELOG entry to carry `[user] <plain English description>` or `[user-none]`; entries missing both markers are flagged as a commit error
- `AGENTS.md` step 11 adds a release note tagging reminder pointing to the ship skill convention
- Retroactively tagged five CHANGELOG entries (0.34.3–0.37.0) that were missing markers and leaking implementation details into Firebase App Distribution release notes

---

## [0.37.0] — 2026-05-21 (PR #100 merged)

### Added — Swipeable PageView wizard UI with EXP-003 commitment dialog (HAB-82 WU2)

- [user] Pact creation wizard is now swipe-based — swipe left to advance between steps, right to go back
- [user] A step indicator shows your progress through the wizard at a glance
- [user] The final summary page lets you tap any section to jump back and edit it
- Six-page `PageView` wizard on both iOS and Android replacing the old Next/Back button flow; users swipe horizontally between steps
- Step indicator bar: current step = full primary colour, past steps = primary at 30% alpha, upcoming = surface-container grey
- `SummaryStepIos` / `SummaryStepAndroid`: tappable rows jump back to the relevant step via `PactWizardStepJumpedEvent` + `PageController.animateToPage`; Create Pact button pinned inside the summary page so it slides in with the page
- `CommitmentDialogContent` implements all three EXP-003 variants: `button` (single accept), `checkbox` (must tick before enabling accept), `retype` (must type habit name exactly, case-insensitive)
- `HabitNameStepIos` / `HabitNameStepAndroid`: dedicated first step widgets with `TextEditingController` managed in `StatefulWidget` (create in `initState`, sync in `didUpdateWidget`, dispose in `dispose`) — eliminates controller leak from all-pages-mounted `PageView`
- `PopScope` on `PactCreationScreen` fires `PactWizardAbandonedEvent` on back-navigation, guarded by `_pactCreated` flag so it never fires after a successful submission
- `if (!mounted) return` guard added to `_onSubmit` after `await showDialog` to prevent `ref` access on a disposed widget
- Swipe hint "Swipe to move between steps" shown on every wizard page including summary; Create Pact button appears above the hint on the summary page
- Create Pact button disabled until `PactBuilder.isComplete` (non-empty habit name, valid date range, showup duration set, schedule set)
- `wizardSwipeHint`, `wizardSummaryTitle`, `createPactConfirm`, `commitmentAccept` l10n keys added across EN/FR/DE/RU
- Integration test uses `flingFrom(pageView.top + 40px)` to avoid the `Slider` on the showup-duration page intercepting horizontal gestures
- 1209 tests passing, analyzer clean

---

## [0.36.0] — 2026-05-21 (PR #99 merged)

### Added — Application layer for swipeable modular wizard (HAB-82 WU1)

- [user-none]
- `PactWizardStep` enum replaces `PactCreationStep` with 6 values (`habitName`, `duration`, `showupDuration`, `schedule`, `reminder`, `summary`); each value's `int` matches the future `PageView` page index for zero-cost int↔enum conversion
- `canAdvanceFromStep` removed — no per-step gating in the swipeable wizard; the Summary page Create button gates submission
- `PactCreationViewModel.nextStep()`/`previousStep()` replaced by `goToPage(int page)` (clamped, logs breadcrumb, preserves the 10-min `showupDuration` default on first visit)
- `markSummaryJumped()` added to VM — idempotent, sets `usedSummaryJump: true` for analytics
- `submit()` gains `required commitmentVariant: String` forwarded to `PactCreatedEvent` (EXP-003)
- `PactCreatedEvent` gains `usedSummaryJump: bool` and `commitmentVariant: String`; 4 new analytics classes: `PactCommitmentDialogDismissedEvent`, `PactWizardStepJumpedEvent`, `PactWizardAbandonedEvent`, `PactWizardSummaryAnalyticsScreen`
- EXP-003 experiment file registered (`exp_003_commitment_confirmation`: `button` / `checkbox` / `retype`)
- Experiment registry gains `pending` status, Start date and End date columns; all 3 experiments set to `pending`
- Platform pages updated with minimal compile fixes and `TODO(WU2)` markers; full UI replacement in WU2
- 1163 tests passing, analyzer clean

---

## [0.35.0] — 2026-05-20 (PR #98 merged)

### Added — Navigate to pact detail from showup detail screen (HAB-81)

- [user] Showup detail screen now has a "View pact details" link that opens the parent pact's detail screen
- Showup detail screen now shows a small **"View pact details ›"** row beneath the habit name that navigates to the parent `PactDetailScreen`; uses `CupertinoPageRoute` on iOS and `MaterialPageRoute` on Android
- When the parent pact has been deleted the link is absent and the habit name shows the localised "(habit deleted)" fallback as plain non-tappable text
- New l10n key `showupViewPactDetails` added across EN/FR/DE/RU
- Full end-to-end integration test covering the complete navigation chain (dashboard → showup detail → pact detail → back → showup detail → back → dashboard) and the deleted-pact guard case
- Integration test platform-agnostic fixes: `create_pact_flow_test`, `language_change_flow_test`, and `sync_on_login_flow_test` replaced Material-only widget finders (`TextField`, `CheckboxListTile`, `SimpleDialog`, `AlertDialog`) with finders that work on both iOS and Android

---

## [0.34.4] — 2026-05-18 (PR #96 merged)

### Fixed — Cold-start blink and dark-mode black background on iOS (HAB-77)

- [user] App opens without a brief blank screen on cold start
- [user] Screens no longer show a black background when dark mode is enabled on iOS
- Write-once SharedPreferences flag (`habit_loop_onboarding_passed`) replaces the async DB pre-fetch approach: read synchronously before the first frame so the carousel/dashboard routing decision is available with no I/O and no `AsyncLoading` state
- `isCarouselPending` spinner removed from `DashboardPageIos` and `DashboardPageAndroid` — no more blank+spinner intermediate frame on cold start
- `OnboardingPreferenceService` interface + `SharedPreferencesOnboardingService` (production) + `NoopOnboardingService` (default) added under `lib/infrastructure/onboarding/`
- `showCarousel` formula simplified: `!onboardingPassed && (isNewUser || isSigningIn)` — flag short-circuits for returning users; `isNewUser` names the concept clearly
- `markOnboardingPassed()` deferred to `addPostFrameCallback` to keep `build()` a pure function of state
- All `CupertinoPageScaffold` widgets (onboarding carousel, pact creation, pact detail, showup detail) now set `backgroundColor: Theme.of(context).colorScheme.surface` — fixes black background in dark mode and white (non-mint) background in light mode on iOS
- 1140 tests passing, analyzer clean

---

## [0.34.3] — 2026-05-18 (PR #95 merged)

### Fixed — iOS nav bar turns white when pacts panel is dragged up (HAB-78)

- [user] Navigation bar no longer turns white when scrolling the pacts panel
- `CupertinoNavigationBar` had no explicit `backgroundColor`; it fell back to the translucent `barBackgroundColor` from `CupertinoThemeData` (system background). When the pacts `DraggableScrollableSheet` is dragged up, its white list-tile content entered the blur zone and the bar appeared white
- Fix: `backgroundColor: Theme.of(context).colorScheme.surface` added to the nav bar — makes it opaque and keeps it mint regardless of what scrolls behind it

---

## [0.34.2] — 2026-05-18 (PR #94 merged)

### Fixed — Dashboard loading blink and 24-hour time picker on iOS

- [user] Dashboard no longer shows a brief nav-bar/spinner flash between the splash screen and the home screen on cold launch
- [user] Time picker in pact creation now shows 24-hour format (e.g. 14:30) on devices set to European locales instead of always showing AM/PM
- `isCarouselPending` flag propagated from `DashboardScreen` to both platform pages; a centered loading spinner is shown while `hasActivePactsProvider` resolves (~10–50 ms), eliminating the blink for both new and returning users
- Removed the incorrect `!state.isLoading` guard from the carousel condition — it was the wrong proxy and caused the scaffold to flash
- `CupertinoDatePicker` in `schedule_step_ios.dart` now passes `use24hFormat: MediaQuery.alwaysUse24HourFormatOf(ctx)`; display labels already used `TimeOfDay.format(context)` which was already locale-aware

---

## [0.34.1] — 2026-05-17 (PR #93 merged)

### Fixed — Onboarding carousel sign-in and dashboard flash (HAB-75)

- [user] Sign-in button stays visible and shows a loading spinner while Google login is in progress
- [user] Dashboard no longer flashes an empty state on first launch while data is loading
- [user] Onboarding illustration accent dots softened for a cleaner look
- `if (isAnonymous || isSigningIn)` guard prevents the sign-in section from vanishing the moment auth state flips, before the loading flag resets
- `hasActivePactsProvider` polling loop (50 ms interval, 10 s deadline) waits for the dashboard to fully settle before the carousel unmounts
- `valueOrNull ?? false` in `DashboardScreen` replaces the loading-state branch so the carousel renders immediately on cold start without a spinner flash
- 6 new widget tests covering the polling lifecycle on iOS and Android (settles to data, settles to error, still loading at timeout)

### Added — Automated "What's New" release notes in CI

- [user] Release notes in Firebase App Distribution now show human-readable change summaries instead of a raw build number
- `scripts/generate_release_notes.py`: parses `docs/CHANGELOG.md`, extracts entries newer than the last published build, strips HAB-XX/PR/WU references, and truncates to 4 000 chars for Firebase and App Store compatibility
- `[user]` prefix on CHANGELOG bullets selects exactly which lines appear in release notes; lines without the tag are developer-only and skipped
- `resolve-version` CI job generates notes and uploads a `release-notes` artifact (90-day retention) for manual App Store / Play Store submissions
- Both distribute jobs now use `--release-notes-file` instead of a hardcoded build-number string

---

## [0.34.0] — 2026-05-17 (PR #92 merged)

### Added / Fixed — UI polish: SVGs, sign-in spinner, stopped-pact dates, flaky test (HAB-74)

- [user] Onboarding slide 0: milestone dots moved to r≈60 (between outer arc and inner circle); slides 2 and 3 gain matching milestone dots
- [user] Onboarding slide 1: SVG content scaled 1.5× so all four slides use the same r=90 background circle
- [user] Sign-in loading state: tapping "Sign in with Google" replaces the button with a spinner + "Fetching pacts…" and keeps the carousel visible until `linkWithGoogle` + `pullRemoteChanges` + dashboard reload completes; `onboardingSignInLoadingProvider` (`StateProvider<bool>`) drives the state
- [user] `Pact` domain model gains `stoppedAt: DateTime?` mapped from the existing `actual_end_date` column; pact detail timeline now shows both "Stopped [date]" and "Target [date]" for stopped pacts; pacts-panel tile subtitle shows the same pair
- Flaky carousel swipe-right integration test fixed: replaced `pumpAndSettle` with `waitFor` retry
- Integration tests: all carousel/language/create-pact flow tests now pass `initiallyAnonymous: true` to `AppHarness.create()` so they see the carousel after the auth-gated `showCarousel` change
- 1117 tests passing, analyzer clean

---

## [0.33.0] — 2026-05-17 (PR #91 merged)

### Added — Onboarding carousel for zero-pact empty state (HAB-73)

- [user] Four-slide onboarding carousel replaces the plain empty state shown to users with no pacts: "Build Real Habits" → "Make a Pact" → "Never Miss a Showup" → "Watch Yourself Grow"
- [user] Each slide shows an SVG illustration (`assets/onboarding/`), a bold title, and a body paragraph; all copy available in EN/FR/DE/RU
- [user] Auto-advances every N seconds (controlled by Remote Config `onboarding_auto_advance_seconds`, default 10); values < 5 treated as 0 (disabled); manual swipe resets the timer
- `OnboardingViewModel` (`AutoDisposeNotifier<int>`) owns the slide index, timer lifecycle (`Timer.periodic` + `ref.onDispose`), and analytics
- Analytics: `onboarding` screen view on first render; `onboarding_slide_viewed` on every transition (auto/swipe); `onboarding_completed` on first reach of slide 3; `onboarding_create_pact_tapped` and `onboarding_sign_in_tapped` on button taps
- Layout: PageView → page indicator dots → "Create a Pact" primary button (always) → "Sign in with Google" secondary button (anonymous users only) → subtle language-picker button at bottom
- iOS: `CupertinoPageScaffold(navigationBar: null)`; Android: `Scaffold(appBar: null)` — no top bar at all
- [user] Carousel is shown only when the user has zero pacts (`!hasPacts && !state.isLoading`); once pacts exist the carousel is never shown again
- `flutter_svg: ^2.0.0` added as a production dependency
- 1072 tests passing, analyzer clean

---

## [0.32.3] — 2026-05-16 (PR #90 merged)

### Fixed — Local pacts/showups not uploaded to Firestore after Google sign-in (HAB-73)

- [user] Pacts and showups created before signing in with Google are now correctly uploaded when you link your account
- `main.dart` was not passing `pactSyncRepository` and `showupSyncRepository` to `AppContainer.overrides()`, so both providers fell back to their noop defaults whose `getDirtyPacts()` / `getDirtyShowups()` always return empty lists
- `flushDirtyRecords()` and `forceSyncAll()` therefore found zero dirty records in production and uploaded nothing — the bug was masked before HAB-72 because uploads went via direct `uploadPact/uploadShowup` calls; after HAB-72 blocked anonymous uploads, `forceSyncAll()` became the only post-login upload path, exposing the broken wiring
- Fix: pass `pactSyncRepository: pactRepo` and `showupSyncRepository: showupRepo` (both backed by `SqlitePactRepository` / `SqliteShowupRepository`) to `AppContainer.overrides()` so the sync service can read and mark real dirty records
- Two new `app_container_test.dart` unit tests guard against regression: `pactSyncRepositoryProvider` and `showupSyncRepositoryProvider` override is included when provided
- New integration test in `sync_on_login_flow_test.dart` (spy sync repos + `_DirtyCapturingSyncService`) verifies that `forceSyncAll()` reads dirty records after sign-in — would fail if the providers reverted to noop defaults
- 1072 unit tests passing, analyzer clean

---

## [0.32.2] — 2026-05-16 (PR #89 merged)

### Fixed — Google sign-in: user-not-found error, grey icon after first login, and anonymous sync (HAB-72)

- [user] `user-not-found` no longer crashes sign-in: `linkWithGoogleCredential()` now handles `user-not-found` the same as `credential-already-in-use` — falls back to `signInWithCredential()` so the app recovers when a previously-linked Firebase user was deleted from the console
- [user] Sync icon now updates immediately after first-time Google login: `FirebaseAuthClientAdapter.authStateChanges` uses `userChanges()` instead of `authStateChanges()` so the stream re-emits when `linkWithCredential` flips `isAnonymous` to false (same UID, profile-only change)
- Anonymous user data is no longer synced to Firestore: `FirestoreSyncService` guards `uploadPact`, `uploadShowup`, `flushDirtyRecords`, `pullRemoteChanges`, `triggerManualSync`, and `forceSyncAll` against anonymous users; dirty records accumulate in SQLite and are flushed after the user links their Google account
- 1070 tests passing, analyzer clean

---

## [0.32.1] — 2026-05-16 (PR #88 merged)

### Fixed — Fresh install shows user as already logged in on iOS (HAB-71)

- [user] Fresh installs on iOS no longer incorrectly show a previously signed-in state after reinstalling the app
- On iOS, Firebase Auth credentials survive app uninstall/reinstall in the Keychain; a fresh install would find a non-null `currentUser` and skip anonymous sign-in, leaving the dashboard in a synced/Google-linked state with no local data
- `clearStaleKeychainIfFirstLaunch()` added to `lib/infrastructure/auth/data/first_launch_auth_fix.dart`; called from `main.dart` before `authService.initialize()`: writes a dedicated `habit_loop_launched` SharedPreferences key on the very first launch and calls `signOut()` if a stale Firebase user is found
- 6 unit tests in `test/infrastructure/auth/data/first_launch_auth_fix_test.dart`; 2 new integration flow tests in `integration_test/fresh_install_flow_test.dart` (fresh-install signs out stale user → `cloud_off` shown; returning user is unaffected)
- `AppHarness` harness fixed to emit current auth state after `beforePump` callbacks rather than constructor-time values, so flow tests that mutate auth state in `beforePump` are not silently overwritten
- 1062 tests passing, analyzer clean

---

## [0.32.0] — 2026-05-16 (PR #87 merged)

### Added — Full-stack app harness and UI flow tests (HAB-70)

- [user-none]
- `AppHarness` in `integration_test/harness.dart` boots `HabitLoopApp` with in-memory repositories and fake Firebase services (auth, analytics, sync, notifications, remote config); supports `initiallyAnonymous`, `syncServiceFactory`, `beforePump`, and `extraOverrides` parameters for flexible scenario setup
- 5 integration test flows: create-pact wizard (analytics assert), mark-showup-done (analytics assert), language-change to Russian, sync-on-login with empty start (remote pact appears on dashboard), sync-on-login merge (local + remote pacts both visible after sign-in)
- `SyncStatusViewModel.linkWithGoogle()`: `pullRemoteChanges()` is now awaited before reloading the dashboard, closing a race where the dashboard could read empty repos before Firestore data arrived; `forceSyncAll()` remains unawaited (independent of the reload)
- CI `test-android-integration` job runs integration tests on `android-emulator-runner@v2` (API 31, x86_64); integration tests removed from the host-only `test` job
- `integration_test` SDK dev dependency added to `pubspec.yaml`

---

## [0.31.0] — 2026-05-15 (PR #86 merged)

### Added — Full-sync button in sync status dialog (HAB-69)

- [user] "Full sync" action added to the sync status dialog; visible in `synced`, `degraded`, and `suspended` states (user is online and logged in); hidden in `notLinked`, `noInternet`, and `connecting`
- [user] Tapping Full sync marks all local records dirty, flushes them to Firestore, and shows a snackbar on completion: "Sync complete" on full success, or "Sync failed: N records could not be uploaded" on partial failure (plural-aware, all 4 locales)
- `forceSyncAll()` return type changed from `Future<void>` to `Future<ForceSyncResult>` — a new data class with `attempted`, `pactsFailed`, `showupsFailed`, `failed`, and `succeeded` fields
- `SyncStatusViewModel.fullSync()` fires analytics and returns the total failure count for the snackbar callback
- `ScaffoldMessengerState` captured before dialog opens and threaded through `openSyncStatusDialog` so the snackbar fires correctly after the dialog dismisses on both iOS and Android
- Three new analytics events: `full_sync_triggered` (`from_state`), `full_sync_completed` (`from_state`), `full_sync_failed` (`from_state`, `pacts_failed`, `showups_failed`)
- 1056 tests passing, analyzer clean

---

## [0.30.3] — 2026-05-15 (PR #85 merged)

### Fixed — Anonymous pacts not synced after Google login (HAB-68)

- [user] Pacts created before signing in with Google are now correctly synced to your account after login
- Pacts and showups created while anonymous and online were not re-uploaded to Firestore after linking a Google account when the Firebase UID changed (the `credential-already-in-use` recovery path). They had `dirty=0` after the initial anonymous sync, so `flushDirtyRecords()` silently skipped them
- New `SyncService.forceSyncAll()` method marks every local record as dirty (`dirty=1, synced_at=NULL`) then calls `flushDirtyRecords()`, guaranteeing all records are uploaded under the current UID regardless of prior sync state
- `SyncStatusViewModel.linkWithGoogle()` now calls `forceSyncAll()` instead of `flushDirtyRecords()` after a successful sign-in — safe for both the `linkWithCredential` path (UID unchanged, records re-uploaded harmlessly) and the `signInWithCredential` path (UID changed, records now uploaded correctly)
- `PactSyncRepository.markAllPactsDirty()` and `ShowupSyncRepository.markAllShowupsDirty()` added to domain interfaces; implemented by `SqlitePactRepository` / `SqliteShowupRepository` (single `UPDATE … SET dirty=1, synced_at=NULL`) and no-op'd in the noop/fake implementations
- 10 new tests: 3 `SqlitePactRepository.markAllPactsDirty`, 3 `SqliteShowupRepository.markAllShowupsDirty`, 2 `FirestoreSyncService.forceSyncAll`, 1 `NoopSyncService.forceSyncAll`, 1 `SyncStatusViewModel.linkWithGoogle` sync assertion updated; 1049 tests passing, analyzer clean

---

## [0.30.2] — 2026-05-15 (PR #84 merged)

### Fixed — Google sign-in: re-login after sign-out and missing historical data (HAB-67)

- [user] Re-login after sign-out no longer fails with `_TypeError`: `FirebaseAuthClientAdapter.linkWithGoogleCredential()` now checks for a null `currentUser` and falls back to `signInWithCredential` directly (the same recovery path already used for `credential-already-in-use`)
- [user] Historical pacts and showups now appear after signing in with Google: `SyncStatusViewModel.linkWithGoogle()` fires `pullRemoteChanges()` and `flushDirtyRecords()` after a successful sign-in so the user's Firestore data is hydrated immediately; provider refs captured before the `await` to comply with Riverpod's post-dependency-change ref guard

---

## [0.30.1] — 2026-05-15 (PR #83 merged)

### Changed — CI: cache CocoaPods to fix slow iOS build

- [user-none]
- `actions/cache@v4` added for `ios/Pods` keyed on `ios/Podfile.lock` hash in the `build-ios` job; eliminates 25-30 min cold-compile of gRPC-C++ and Abseil (transitive `cloud_firestore` pods) on every macOS runner — cache-hit builds drop to ~5-10 min
- `AGENTS.md` workflow updated: require a pre-merge `git fetch origin && git rebase origin/main` before merging any feature branch

---

## [0.30.0] — 2026-05-14 (PR #82 merged)

### Added — End-to-end Firestore sync (HAB-66, WU7 of HAB-53)

- `FirebaseFirestoreClientAdapter` implemented in `lib/infrastructure/firestore/data/` — wraps `FirebaseFirestore.instance`; no-throw contract on all 6 methods (`getPacts`, `getShowups`, `upsertPact`, `upsertShowup`, `deletePact`, `deleteShowup`); flat `/users/{uid}/pacts/{id}` and `/users/{uid}/showups/{id}` document paths; no SDK types leak through the `FirestoreClient` interface
- Wired in `main.dart` via `AppContainer.overrides(firestoreClient: ...)` — active in all build modes
- `cloud_firestore: ^6.0.0` added as a production dependency
- [user] Pacts and showups now actually sync to Firestore on every local write; `pullRemoteChanges()` on app start hydrates a fresh install from the remote
- 1039 tests passing, analyzer clean

---

## [0.29.3] — 2026-05-14 (PR #81 merged)

### Fixed — Android signing and Google Sign-In OAuth (HAB-65)

- New Android upload keystore generated and registered; CI `build-android` and `distribute-android` jobs restored
- Debug and release SHA-1 fingerprints registered in Firebase Console → Android app
- `google-services.json` re-downloaded with `oauth_client` entries after Google Sign-In was enabled
- [user] `serverClientId` (web OAuth client ID) now passed to `GoogleSignIn.instance.initialize()` — required on Android for `google_sign_in` v7 to include an `idToken` in the authentication response; without it Android sign-in silently produced a null token and failed

---

## [0.29.2] — 2026-05-14 (PR #80 merged)

### Fixed — Google Sign-In error handling on iOS

- [user] `credential-already-in-use`: Google account was already linked to a prior anonymous Firebase UID (e.g. after reinstall). Now falls back to `signInWithCredential` so the user recovers their existing Google-linked account instead of seeing "Could not sign in"
- [user] `_TypeError`: `idToken` was null in some cases, causing a Dart cast failure before reaching Firebase. Added an explicit null guard with a descriptive exception
- [user] `provider-already-linked`: current user already had Google linked — now treated as a success (no-op) instead of an error

---

## [0.29.1] — 2026-05-14 (PR #79 merged)

### Fixed — Google Sign-In URL scheme on iOS

- `$(REVERSED_CLIENT_ID)` in `ios/Runner/Info.plist` had no Xcode build setting or build phase to resolve it — the URL scheme was passed through unexpanded, so the Google OAuth redirect back to the app never fired and sign-in always failed
- [user] Fixed by hardcoding the actual reversed client ID: `com.googleusercontent.apps.935013168355-3jecs4lf3l2rr4g7dktth2as259i0tve`

---

## [0.29.0] — 2026-05-14 (PR #78 merged)

### Added — Sync status UI (HAB-64, WU6 of HAB-53)

- `SyncUiState` enum (6 states, priority order): `noInternet` > `connecting` > `notLinked` > `suspended` > `degraded` > `synced`
- `SyncStatusViewModel` (`AutoDisposeNotifier<SyncUiState>`) in `lib/slices/dashboard/ui/generic/` watches `connectivityProvider`, `authStateChangesProvider`, and `syncCircuitBreakerProvider` to derive the current sync health state; exposes `triggerManualSync()`, `linkWithGoogle()`, `signOut()` actions
- `connectivityProvider` (`StreamProvider<bool>`) declared in `app_providers.dart` using `connectivity_plus`; emits `true` when any non-none interface is active; defaults to `true` while loading (optimistic) so the UI never flashes "no internet" on startup; `ConnectivityResult` is fully encapsulated inside the provider body
- `sync_status_handler.dart` (shared): `syncStatusIconData(SyncUiState)`, `syncStatusIconColor(SyncUiState, BuildContext)`, `openSyncStatusDialog({context, ref, showFn})` — shared orchestration that fires `SyncStatusOpenedEvent` and builds state-appropriate message + action list; `SyncDialogAction` data class; icon colors use `CupertinoColors.systemGreen/Orange/Red/Grey.resolveFrom(context)` for correct dark-mode adaptation on both platforms
- [user] iOS dashboard nav bar gains a `sync-status-button` `CupertinoButton` with color-coded Material icon; tap shows `CupertinoAlertDialog` with state message and platform-native actions
- [user] Android dashboard AppBar gains a `sync-status-button` `IconButton`; tap shows `AlertDialog` with same state message and actions
- [user] Dialog actions by state: `notLinked` → Sign in with Google + Not now; `suspended`/`degraded` → Sync now + Not now; `synced` → Sign out + Not now; `noInternet`/`connecting` → Not now only
- [user] Sign-in failure surfaces a second dialog with a localised error message (`signInWithGoogleFailed`) instead of silently dismissing; `linkWithGoogle()` rethrows `AuthLinkException` after logging analytics so callers can react
- 6 new analytics event classes (`final class`) in `lib/slices/dashboard/analytics/sync_analytics_events.dart`: `SyncStatusOpenedEvent`, `ManualSyncTriggeredEvent`, `SignInWithGoogleTappedEvent`, `SignInWithGoogleSucceededEvent`, `SignInWithGoogleFailedEvent`, `SignOutTappedEvent`
- 12 l10n keys added across EN/FR/DE/RU: `syncStatusTitle`, `syncStatusSynced`, `syncStatusDegraded`, `syncStatusSuspended`, `syncStatusNoInternet`, `syncStatusConnecting`, `syncStatusNotLinked`, `syncNow`, `signInWithGoogle`, `signOut`, `notNow`, `signInWithGoogleFailed`
- `REVERSED_CLIENT_ID` URL scheme registered in `ios/Runner/Info.plist` so the Google OAuth callback correctly returns to the app on iOS release builds
- `connectivity_plus: ^6.1.4` added as production dependency
- 1039 tests passing, analyzer clean

---

## [0.28.0] — 2026-05-14 (PR #77 merged)

### Added — Pull-on-start sync (HAB-63, WU5 of HAB-53)

- [user] Your pacts and showups now sync automatically from the cloud each time you open the app
- `SyncService.pullRemoteChanges()` abstract method added with full no-throw contract and last-writer-wins merge rules documented
- `NoopSyncService.pullRemoteChanges()` no-op implementation
- `FirestoreSyncService.pullRemoteChanges()`: fetches all remote pacts and showups for the current user; merges into local SQLite using last-writer-wins — not-in-local → insert + mark synced; local dirty → keep local; remote `updated_at` > local `synced_at` → overwrite + mark synced; otherwise keep local; gated on CB being fully `closed`; calls `recordFailure()` on any network error; individual record errors isolated (one bad doc never blocks the rest)
- `PactSyncRepository.getPactSyncedAt(String pactId) → Future<DateTime?>` added to interface and implementations: returns `null` when dirty (unsync'd local changes) or record not found, `synced_at` otherwise
- `ShowupSyncRepository.getShowupSyncedAt(String showupId) → Future<DateTime?>` — mirrors `getPactSyncedAt`
- `SqlitePactRepository` and `SqliteShowupRepository` implement both new methods via a single `SELECT dirty, synced_at` query
- `NoopPactSyncRepository` and `NoopShowupSyncRepository` return `null`
- `SyncMapper` extended with `pactFromDocument()`, `showupFromDocument()`, `updatedAtFromDocument()` decoders; `pactToDocument()` and `showupToDocument()` gain optional `updatedAt` param (defaults to `DateTime.now()`)
- `FirestoreSyncService` constructor gains `pactRepository` and `showupRepository` required params; `syncServiceProvider` in `app_providers.dart` wires them in from existing providers
- `pullRemoteChanges()` called fire-and-forget from `main.dart` after `authService.initialize()`
- `FakeSyncService` gains `pullRemoteChangesCount` counter and `pullRemoteChanges()` increment method
- 20 new tests: 4 `getPactSyncedAt` SQLite tests, 4 `getShowupSyncedAt` SQLite tests, 1 `pullRemoteChanges` noop test, 11 `FirestoreSyncService.pullRemoteChanges` tests; 1005 tests passing, analyzer clean (3 pre-existing errors from gitignored `firebase_options.dart`)

---

## [0.27.0] — 2026-05-14 (PR #76 merged)

### Added — Write-through sync service (HAB-62, WU4 of HAB-53)

- [user-none]
- `SyncService` abstract interface (`lib/infrastructure/sync/sync_service.dart`) with no-throw contract: `uploadPact(Pact)`, `uploadShowup(Showup)`, `flushDirtyRecords()`, `triggerManualSync()`; every implementation must swallow exceptions so sync failures can never block the local write path
- `NoopSyncService` — `const` no-op default wired as `syncServiceProvider`
- `SyncMapper` — `abstract final` class with `static pactToDocument()` and `showupToDocument()` helpers; maps domain models to Firestore-ready `Map<String, dynamic>`; excludes SQLite-only columns (`dirty`, `synced_at`, `total_showups`); encodes `PactStatus` and `ShowupStatus` to strings
- `FirestoreSyncService` — production `SyncService` implementation; checks `canRequest` before each Firestore call; calls `markPactSynced`/`markShowupSynced` on success; calls `recordSuccess`/`recordFailure` on the circuit breaker; fires `unawaited(flushDirtyRecords())` when the CB transitions halfOpen→closed to drain records accumulated during the outage; skips all uploads when `userId` is null (signed-out); `flushDirtyRecords()` caps a single pass at 400 items and stops early if the CB goes open mid-flush
- `syncServiceProvider` (`Provider<SyncService>`) declared in `app_providers.dart`; self-composing from existing providers (`firestoreClientProvider`, `authServiceProvider`, `syncCircuitBreakerProvider`, `pactSyncRepositoryProvider`, `showupSyncRepositoryProvider`); no `AppContainer.overrides` change required
- `SyncCircuitBreaker` gains a public `currentState` getter so external callers can read state without subclassing `StateNotifier`
- `PactService.createPact` and `updatePact` fire `unawaited(_syncService.uploadPact/uploadShowup)` after every successful local write
- `PactStatsService.persistStats`, `persistShowupStatus`, and `stopPact` fire `unawaited(_syncService.uploadPact/uploadShowup)` after every successful local write
- `FakeSyncService` test double in `test/infrastructure/sync/` records `uploadedPactIds`, `uploadedShowupIds`, `flushCount`, and `triggerManualSyncCount`
- 33 new tests: 9 `sync_mapper_test`, 4 `noop_sync_service_test`, 14 `firestore_sync_service_test`, 2 `pact_service_test` sync-hook tests, 3 `pact_stats_service_test` sync-hook tests, 1 `app_container_test` smoke test; 970 tests passing, analyzer clean

---

## [0.26.0] — 2026-05-13 (PR #75 merged)

### Added — Circuit breaker sync service (HAB-61, WU3 of HAB-53)

- [user-none]
- `SyncCircuitBreakerState` enum (`closed`, `halfOpen`, `open`) and `SyncCircuitBreaker` (`StateNotifier<SyncCircuitBreakerState>`) in `lib/infrastructure/sync/sync_circuit_breaker.dart`
- State machine: `closed` → `halfOpen` on any Firestore failure; `halfOpen` → `closed` on success or → `open` after 5 consecutive failures; `open` → `halfOpen` only via `triggerManualSync()` (called from WU6 sync-status UI)
- `canRequest` bool gates all WU4/WU5 sync operations — `false` only in `open` state; both `closed` and `halfOpen` allow requests so the app can probe its way back to `closed` after a transient outage
- CB state is in-memory only — always resets to `closed` on app restart, giving the app a clean probe opportunity on each launch without requiring user action after e.g. an airplane-mode session
- `syncCircuitBreakerProvider` (`StateNotifierProvider<SyncCircuitBreaker, SyncCircuitBreakerState>`) declared in `app_providers.dart`; no override needed
- 19 new tests covering the full state machine, failure counter reset, `triggerManualSync`, and provider smoke tests; 937 tests passing, analyzer clean

---

## [0.25.0] — 2026-05-13 (PR #74 merged)

### Added — Firestore schema + client infrastructure (HAB-60, WU2 of HAB-53)

- [user-none]
- SQLite schema bumped to **v2**: `runMigrations` (fresh installs) adds `dirty INTEGER NOT NULL DEFAULT 1` and `synced_at INTEGER` to both `pacts` and `showups` tables; `runUpgradeMigrations(db, 1, 2)` is an `ALTER TABLE` path for existing installations so existing rows are automatically queued for the first sync (default `dirty = 1`); sync state is internal to the repository layer — domain models (`Pact`, `Showup`) remain clean with no sync fields
- `PactSyncRepository` / `ShowupSyncRepository` interfaces added to `lib/domain/` exposing `getDirtyPacts()` / `getDirtyShowups()` and `markPactSynced()` / `markShowupSynced()`; consumed solely by the upcoming WU4 sync service — view models and application services never depend on these interfaces
- `SqlitePactRepository` and `SqliteShowupRepository` now implement both their respective CRUD repository interface and the corresponding sync repository interface; `NoopPactSyncRepository` / `NoopShowupSyncRepository` no-op defaults wired as `pactSyncRepositoryProvider` / `showupSyncRepositoryProvider`
- `FirestoreClient` abstract interface (`lib/infrastructure/firestore/contracts/`) with a strict no-throw contract; flat `/users/{userId}/pacts/{pactId}` and `/users/{userId}/showups/{showupId}` document paths; all data passed as `Map<String, dynamic>` so the interface has no `cloud_firestore` SDK dependency
- `NoopFirestoreClient` — silent no-op used as the default provider in tests and offline scenarios
- `firestoreClientProvider` wired via `AppContainer.overrides()` following the same optional-override pattern as other infrastructure providers
- `PactMapper` and `ShowupMapper` updated: `toRow()` always writes `dirty = 1` and `synced_at = null` so every local write is queued for the next sync pass; `fromRow()` ignores both columns; `toUpdateRow()` always resets `dirty = 1`
- 918 tests passing, analyzer clean

---

## [0.24.0] — 2026-05-13 (PR #69 merged)

### Added — Auth foundation: anonymous sign-in, device ID, Google account linking (HAB-59)

- [user] You can now sign in with Google to back up and restore your pacts across devices
- `firebase_auth ^6.0.0` and `google_sign_in ^7.0.0` added as dependencies; all existing Firebase packages bumped to latest major (`firebase_core ^4`, `firebase_analytics ^12`, `firebase_crashlytics ^5`, `firebase_remote_config ^6`)
- Every install silently signs in anonymously on first launch via `FirebaseAuthService.initialize()` (fire-and-forget after `runApp`); a stable Firebase UID is available from day one without any user action
- `DeviceIdService` / `SharedPreferencesDeviceIdService`: UUID v4 generated once, persisted under `habit_loop_device_id`, prefixes new pact IDs (`{deviceId}-{uuid}`) for global uniqueness across devices
- `AuthService` interface with no-throw contract on `initialize()` / `signOut()`; `linkWithGoogle()` upgrades the anonymous account to a Google-linked account while preserving the UID
- `FirebaseAuthClient` adapter interface isolates all Firebase + Google SDK types; test fakes implement it without importing any Firebase package
- `AuthState` value type (`userId`, `isAnonymous`, `isSignedIn`) with `==`/`hashCode` and constructor assert guarding the impossible `userId==null && !isAnonymous` combination
- Three new Riverpod providers: `authServiceProvider`, `deviceIdServiceProvider`, `authStateChangesProvider` (`StreamProvider<AuthState>`)
- 880 tests passing

---

## [0.23.4] — 2026-05-12 (PR #68 merged)

### Fixed — App no longer hangs on splash screen when offline (HAB-56)

- [user] The app no longer freezes on the launch screen when you have no internet connection
- `FirebaseRemoteConfigService.initialize()` was `await`ing `fetchAndActivate()` with a 1-minute release timeout, blocking `main()` and keeping the splash screen frozen when the device had no internet connection
- Fix: `setDefaults()` (in-code defaults) is still awaited before `initialize()` returns, so feature flags are available on the first frame; `fetchAndActivate()` is now fire-and-forget and completes in the background whenever the network is reachable
- Release `fetchTimeout` reduced from 1 minute to 15 seconds to limit how long an inflight fetch lingers on a poor connection
- 4 new tests verify the offline-first behaviour; 858 tests passing

### Changed — Remove manual In Progress tracking from BACKLOG.md

- `## In Progress` section removed from `docs/BACKLOG.md`; Linear is the single source of truth for what is in progress
- `AGENTS.md` and `skills/manage/ship/SKILL.md` updated to drop references to that section

---

## [0.23.3] — 2026-05-12 (PR #67 merged)

### Fixed — Showup duration label uses locale-specific unit (HAB-57)

- [user] Showup duration now displays in the correct unit for your language (min, Min., мин)
- `_ShowupTile` in both iOS and Android dashboard pages was rendering the showup duration as a hardcoded English `min` suffix regardless of the active locale
- Fix: replaced `'${showup.duration.inMinutes} min'` with `l10n.showupDurationMinutes(showup.duration.inMinutes)`, which already had correct translations for all four locales (`min` en/fr, `Min.` de, `мин` ru)
- 2 new widget tests (iOS + Android) verify the Russian locale renders `мин`

---

## [0.23.2] — 2026-05-12 (PR #66 merged)

### Changed — Migrate to skills-based Claude agent stack (HAB-58)

- [user-none]
- `.claude/agents/*.md` subagent files replaced with `skills/**/SKILL.md` structure; each skill is a self-contained directory with its own frontmatter, instructions, and output style
- `MODEL_TIERS.md` added at the repo root with a tier mapping (Opus / Sonnet / Haiku) so agent files reference a tier name rather than a hard-coded model ID
- `styles/` directory added with communication presets; each style file documents tone, verbosity, and formatting conventions
- `output_style` field added to all skill frontmatters referencing the appropriate style preset
- "When-to-use" guidance added inside each style file so orchestrators can select the correct preset automatically
- No app code, tests, or l10n strings were changed; purely tooling and documentation

---

## [0.23.1] — 2026-05-09 (PR #63 merged)

### Fixed — iOS notification tap navigation (UNUserNotificationCenter delegate)

- [user] Tapping a reminder notification now correctly opens the showup detail screen on iOS
- Root cause: Flutter 3.x removed the automatic `UNUserNotificationCenter.current().delegate = self` assignment from `FlutterAppDelegate`; without it iOS has no delegate to call on notification tap, so `didReceiveNotificationResponse` was never invoked and the app opened on the dashboard instead of the showup detail screen
- Fix: added `UNUserNotificationCenter.current().delegate = self` to `AppDelegate.application:didFinishLaunchingWithOptions:`; `FlutterAppDelegate` implements `UNUserNotificationCenterDelegate` and forwards via `FlutterPluginAppLifeCycleDelegate` to all registered plugin delegates including `FlutterLocalNotificationsPlugin`
- Cold-start tap guard: retry loop polls until the navigator is mounted before pushing the route, with a `_notificationNavigationHandled` guard flag to prevent double-push
- Notification service enabled in all build modes (removed `kReleaseMode` gate) so notification navigation can be tested on debug builds
- Debug bell button added to the dashboard nav bar (debug builds only) to schedule a test notification for immediate manual verification

---

## [0.23.0] — 2026-05-08 (PR #64 merged)

### Added — Time-derived UI states: Planned and Waiting for start (HAB-54)

- New `ShowupUiState` enum (`planned`, `waitingForStart`, `active`, `done`, `failed`) lives in the UI layer only — no domain model changes
- `deriveShowupUiState()` pure function computes the UI state from `now`, `showup.scheduledAt`, `showup.duration`, `showup.status`, and the pact's `reminderOffset`; `reminderFiresAt = scheduledAt - reminderOffset` (null/zero offset collapses "Waiting for start" into "Planned")
- [user] Dashboard calendar strip: "planned" showups keep the existing empty gray circle; "waitingForStart" and "active" showups show a filled amber circle signalling "something is about to happen / happening now"
- [user] Showup detail status chip now shows all 5 derived state labels ("Planned", "Waiting for start", "Pending", "Done", "Failed") using the injectable `showupDetailNowProvider` clock
- `ShowupStatusColors` extended with `waitingForStart` field, `forUiState()` and `overflowForUiState()` factory methods for consistent colour resolution across iOS and Android
- `showupUiStateText()` formatter added to `showup_formatters.dart`
- `deriveUiStates()` helper extracted to `generic/` eliminating iOS/Android duplication in the dashboard calendar strip
- ARB keys added: `showupPlanned`, `showupWaitingForStart` in EN/FR/DE/RU; 852 tests passing, analyzer clean

---

## [0.22.2] — 2026-05-08 (PR #62 merged)

### Fixed — iOS cold-start notification tap navigation

- [user] Tapping a notification when the app is closed now correctly opens the showup detail screen on iOS
- On iOS, `flutter_local_notifications` v9+ calls `onDidReceiveNotificationResponse` during `initialize()` — before `runApp()` has mounted the widget tree — so `_navigatorKey.currentState` was `null` and the navigation was silently dropped, leaving the user on the dashboard instead of the showup detail screen
- Fix: warm-start taps (navigator already mounted) navigate immediately; cold-start taps (navigator is `null`) defer the push via `addPostFrameCallback` so it fires after the first frame when the navigator is guaranteed to be ready
- `_notificationNavigationHandled` flag prevents the `getAppLaunchDetails()` `addPostFrameCallback` path from also pushing a route on the same cold-start (double-navigation guard); the flag resets after the cold-start frame so subsequent warm-start taps are never blocked

---

## [0.22.1] — 2026-05-08 (PR #61 merged)

### Fixed — WAL pragma crash on Android upgrade from v0.19.0

- [user] The app no longer crashes on startup when upgrading from older versions on Android
- `db.execute('PRAGMA journal_mode=WAL')` changed to `db.rawQuery('PRAGMA journal_mode=WAL')` in `HabitLoopDatabase.onConfigure`; on Android, `execSQL()` (which backs sqflite's `execute()`) throws for result-returning statements, causing "Unable to open the app database" for users upgrading from v0.19.0 (the first release without WAL); `rawQuery` does not assert on result rows and the call is wrapped in try/catch so WAL failure is non-fatal
- `earlycrashlytics.recordError(e, st)` added to the broad catch block in `main()` so future database-init failures appear in Crashlytics rather than being silently swallowed
- Misleading `'Failed to open database'` log message corrected

### Added — App version displayed in dashboard nav bar

- `package_info_plus` added as a dependency
- `appVersionProvider` (`FutureProvider<String>`) returns `"vX.Y.Z (buildNumber)"` from the platform package info
- [user] Both iOS (`CupertinoNavigationBar`) and Android (`AppBar`) dashboard nav bars show a small version subtitle under the "Habit Loop" title; 833 tests passing, analyzer clean

---


## [0.22.0] — 2026-05-08 (PR #60 merged)

### Added — Auto-refresh dashboard when date changes at midnight (HAB-22)

- [user] The dashboard now automatically refreshes when the date changes at midnight, so today's showups are always current
- `WidgetsBindingObserver` added to `_DashboardScreenState`; on `AppLifecycleState.resumed`, if the calendar date has changed since the last load, invalidates `todayProvider` and `hasActivePactsProvider` and re-triggers `load()` on both `DashboardViewModel` and `PactListViewModel`, then logs an analytics screen view
- `_lastLoadDate` assigned synchronously before `addObserver` to close a null-window race where a resume event could fire before the field was set
- `_loadInProgress` guard added to `PactListViewModel` to prevent concurrent load executions on rapid resume cycles
- 4 new widget tests using in-place `StateProvider` date mutation to assert the dashboard refreshes only when the date actually changes; 838 tests passing, analyzer clean

---

## [0.21.0] — 2026-05-08 (PR #59 merged)

### Added — Auto-fail past-due pending showups on dashboard load (HAB-21)

- [user] Showups that passed their scheduled time are now automatically marked as failed
- `DashboardViewModel.load()` runs an auto-fail sweep between the lazy showup generation loop and calendar strip construction; the sweep is guarded by a `_autoFailRunning` flag so rapid reloads never run two sweeps concurrently
- Eligibility filter: showups in the visible past window (today-3 through today) that are still `pending`, belong to an active pact, and whose scheduled window has elapsed (`now > scheduledAt + duration`)
- Per qualifying showup: persists `ShowupStatus.failed` via `PactStatsService.persistShowupStatus` (also refreshes the in-memory stats cache), fires `ShowupAutoFailedEvent` (fire-and-forget, analytics failure never blocks the sweep), and cancels the scheduled reminder via `ReminderSchedulingService.cancelRemindersForShowup`
- Per-showup error isolation: a failure on any single showup is caught, logged, and reported to Crashlytics non-fatally; the sweep continues to the next showup so one bad row cannot block others
- `ShowupAutoFailedEvent` doc comment and `docs/ANALYTICS_EVENTS.md` updated to document that the event covers both triggers: dashboard sweep and showup detail screen auto-open
- 7 new auto-fail sweep tests in `test/slices/dashboard/domain/dashboard_view_model_test.dart`: single auto-fail, multi-pact auto-fail, no-op (future window), no-op (done showup), no-op (stopped pact), analytics event fired, reminder cancelled; 831 tests passing, analyzer clean

---

## [0.20.0] — 2026-05-08 (PR #58 merged)

### Added — Notifications and reminders (HAB-13)

- `flutter_local_notifications`, `timezone`, `flutter_timezone` added as dependencies
- `NotificationService` abstract interface (`lib/infrastructure/notifications/contracts/`) with no-throw contract; `FlutterLocalNotificationService` (production) and `NoopNotificationService` (debug/tests)
- `NotificationConstants` shared class for action IDs and notification ID computation (deterministic, collision-free, two disjoint ID ranges for reminder vs deadline notifications)
- `ReminderSchedulingService` orchestrates scheduling: reads EXP-001 (`notification_text_variant`) and EXP-002 (`post_deadline_notification_behavior`) from Remote Config; resolves locale internally via `LocalePreferenceService`; caps iOS to 32 showups per pass (64-slot limit divided by 2 notifications per showup)
- `NotificationTextBuilder` — pure static class building notification text for three EXP-001 variants (`control`, `deadline`, `time_limit`) plus the missed-deadline replacement text
- [user] Reminder notifications scheduled at pact creation, during dashboard lazy-window generation, cancelled on showup done/failed and on pact stop
- [user] "Missed deadline" replacement notification: on iOS always scheduled (auto-dismiss not available); on Android controlled by EXP-002 (`dismiss` = `timeoutAfter` auto-dismiss, `encourage` = replacement notification)
- Notification tap routing: `lib/navigation/notification_navigator.dart` (platform-correct `CupertinoPageRoute` on iOS, `MaterialPageRoute` on Android); cold-start via `addPostFrameCallback` + `getAppLaunchDetails()`; warm-start via `onDidReceiveNotificationResponse`
- [user] "Mark done" actionable notification button (stretch goal): background isolate handler on Android; foreground handler uses Riverpod container for correct cache invalidation; `PactStatsService` updated on foreground mark-done
- WAL journal mode enabled on SQLite database for safe concurrent access from main + background isolates
- Analytics events: `notifications_scheduled`, `notification_opened`, `app_opened_from_notification` (with `cold_start` bool), `showup_marked_done_from_notification`
- EXP-001 (notification text urgency) and EXP-002 (post-deadline Android behavior) registered in `docs/experiments/`
- [user] Stale notification tap shows localised "This showup is no longer available." message instead of a raw error
- 824 tests passing, analyzer clean

---

## [0.19.0] — 2026-05-06 (PR #53 merged)

### Added — In-app language picker UI, analytics, and Russian locale (HAB-40 WU3)

- [user] iOS language picker: `CupertinoActionSheet` launched from the dashboard nav bar globe icon; displays English, French, German, Russian, and "System default" options; selecting a locale writes via `localePreferenceServiceProvider` and updates `localeOverrideProvider` so the UI re-renders immediately
- [user] Android language picker: `AlertDialog` with a `RadioListTile` per locale, launched from a dashboard overflow menu item; same persistence and hot-swap behaviour
- `LanguagePickerViewModel` (`autoDispose` notifier in `slices/settings/application/`) encapsulates the current locale read from `localeOverrideProvider` and a `selectLocale(Locale?)` action that writes to both the preference service and the provider
- `LanguageSelectedEvent` analytics event (snake_case: `language_selected`, property `locale_code: String`) added to `slices/settings/analytics/` and logged on every user selection
- `openLanguagePicker()` shared helper extracted to `slices/settings/ui/generic/` to eliminate duplication between the iOS and Android call sites
- `docs/ANALYTICS_EVENTS.md` updated with `language_selected` event entry
- `docs/ARCHITECTURE.md` updated with `slices/settings/` directory entries and locale infrastructure paragraph
- Tests: `LanguagePickerViewModel` unit tests (selectLocale persists locale and updates provider, selectLocale with null reverts to system), iOS and Android widget tests asserting picker options appear and locale changes propagate
- 720 tests passing, analyzer clean

---

## [0.18.4] — 2026-05-06 (PR #52 merged)

### Added — Locale persistence infrastructure and AppContainer async overrides (HAB-40 WU2)

- [user-none]
- `shared_preferences: ^2.3.0` added as a production dependency for storing locale preference across sessions
- `LocalePreferenceService` abstract interface introduced in `lib/infrastructure/locale/contracts/` with a no-throw contract: `getSavedLocale()`, `saveLocale(Locale)`, `clearLocale()`
- `SharedPreferencesLocaleService` implements the interface — stores locale as a language code string; validates against `AppLocalizations.supportedLocales` on read so stale or invalid codes return `null` gracefully
- `NoopLocalePreferenceService` returns `null` and no-ops on writes; used as the safe default in tests
- `localePreferenceServiceProvider` and `localeOverrideProvider` (`StateProvider<Locale?>`, `null` = follow system) added to `app_providers.dart`
- `AppContainer.overrides()` extended with optional `localePreferenceService` and `initialLocale` parameters; locale loading moved inside `AppContainer.overrides` so `main.dart` passes the `SharedPreferences` instance and the container resolves the saved locale itself
- `HabitLoopApp` converted to `ConsumerWidget` watching `localeOverrideProvider` and forwarding it to `MaterialApp.locale`
- `main.dart` loads `SharedPreferences` before `runApp` and passes it to `AppContainer.overrides`
- `test/infrastructure/locale/data/shared_preferences_locale_service_test.dart` — 8 tests: save/read round-trip for en/fr/de/ru, clearLocale returns null, invalid stored value returns null, overwrite reflects on next read
- `test/infrastructure/locale/data/noop_locale_preference_service_test.dart` — 4 tests: getSavedLocale returns null, saveLocale/clearLocale are no-ops, no state leak
- `test/infrastructure/locale/fake_locale_preference_service.dart` — shared fake for WU3 UI tests
- `test/infrastructure/injections/app_container_test.dart` extended — 4 new tests: localePreferenceServiceProvider resolves to noop default, localeOverrideProvider is null when not provided, both override correctly when provided, overrides list grows by 2
- 692 tests passing, analyzer clean

---

## [0.18.3] — 2026-05-06 (PR #51 merged)

### Added — Russian locale and language picker l10n keys (HAB-40 WU1)

- [user] `lib/l10n/app_ru.arb` added with Russian translations for all 55 existing l10n keys
- 6 new language picker keys (`languagePickerTitle`, `languageEnglish`, `languageFrench`, `languageGerman`, `languageRussian`, `languageSystem`) added to all four ARB files (en, fr, de, ru) and regenerated via `flutter gen-l10n`
- `ru` declared in `ios/Runner/Info.plist` `CFBundleLocalizations` array (iOS per-app language picker support)
- `<locale android:name="ru"/>` added to `android/app/src/main/res/xml/locales_config.xml` (Android 13+ locale config)
- Russian plural categories (`few`/`many`) added; `statsShowups` pluralised correctly across all four locales
- `test/l10n/russian_locale_test.dart` — 8 new tests: `AppLocalizations` resolves for `Locale('ru')` and all 6 new language picker keys are non-empty in en/fr/de/ru
- 674 tests passing, analyzer clean

---

## [0.18.2] — 2026-05-06 (PR #50 merged)

### Changed — In-memory stats cache in PactStatsService (HAB-51)

- [user-none]
- `PactStatsService` gained a private `Map<String, PactStats> _statsCache` keyed by pact ID; constructor is no longer `const`
- `currentStats()` made async with lazy cache-on-miss: when called with empty showups, checks cache first; on miss loads from `ShowupRepository`, writes to cache, and returns; on hit returns immediately without a DB round-trip; when called with non-empty showups, computes fresh stats without touching cache
- `persistShowupStatus()` evicts the stale cache entry before `_syncStatsBestEffort`, which then repopulates it via `syncStats → persistStats`
- `stopPact()` evicts-only after the stop transaction (showups are deleted so there is no valid state to cache)
- `onPactCompleted(String pactId)` added — evicts the cache entry; called internally by `PactService.updatePact()` when pact status transitions to `completed`, keeping `PactDetailViewModel` fully unaware of cache management
- `PactService` now holds a required (non-nullable) `PactStatsService`; `pactServiceProvider` in `app_providers.dart` wires it in
- `docs/ARCHITECTURE.md` updated with accurate cache lifecycle description and circular-dependency warning
- 668 tests passing, analyzer clean

---

## [0.18.1] — 2026-05-06 (PR #49 merged)

### Changed — Centralise dependency injection into lib/infrastructure/injections/ (HAB-52)

- [user-none]
- `lib/infrastructure/injections/app_providers.dart` — single canonical file declaring all 9 app-wide Riverpod providers (analytics, crashlytics, logging, remote config, pact/showup repositories, pact transaction service, pact service, pact stats service); replaces 5 deleted `providers/` files and removes provider declarations from 3 application-service files
- `lib/infrastructure/injections/app_container.dart` — `AppContainer` static class exposing `AppContainer.overrides(...)` that accepts constructed service instances and returns the full `List<Override>` for `ProviderScope`; `main.dart` calls only this method
- `main.dart` slimmed to call `AppContainer.overrides(...)`; no provider declarations or override lists remain inline
- 5 old `providers/` files deleted (analytics, crashlytics, logging, remote config, persistence/repository_providers.dart); 4 empty directories removed
- 4 duplicate slice-local repository provider aliases removed; `PactListViewModel` and `ShowupDetailViewModel` now read canonical providers from `injections/`
- `ShowupDetailViewModel` refactored to use `ref.read(pactStatsServiceProvider)` instead of inline `PactStatsService(...)` construction — `PactStatsService` is now a singleton provider
- `docs/INJECTIONS.md` added — full dependency graph, provider table, and instructions for adding new providers
- `docs/ARCHITECTURE.md` updated with `injections/` directory entries
- `test/infrastructure/injections/app_container_test.dart` — smoke tests for `AppContainer`
- 644 tests passing, analyzer clean

---

## [0.18.0] — 2026-05-05 (PR #48 merged)

### Added — PactService façade and full SQLite wiring (HAB-11 Work Unit 4)

- `lib/slices/pact/application/pact_service.dart` — `PactService` application-layer façade that composes `PactRepository`, `ShowupRepository`, and `PactTransactionService`; `createPactFromBuilder()` delegates to the atomic `PactTransactionService.savePactWithShowups()` path (SQLite) or falls back to sequential saves with manual rollback (in-memory test path); view models no longer import repository or transaction providers directly
- `PactTransactionService` interface made non-nullable in `PactService`; `SqlitePactTransactionService` is the production implementation wired via `main.dart`; `InMemoryPactTransactionService` is provided for tests
- `lib/infrastructure/persistence/repository_providers.dart` — centralised Riverpod provider declarations for `SqlitePactRepository`, `SqliteShowupRepository`, and `PactTransactionService` so all infrastructure providers are declared in one place
- `main.dart` opens `HabitLoopDatabase`, constructs `SqlitePactRepository`, `SqliteShowupRepository`, and `PactTransactionService`, and wires them as the single app-wide repository sources via `ProviderScope` overrides; `InMemoryPactRepository` and `InMemoryShowupRepository` are no longer used at runtime
- [user] `_DatabaseErrorApp` widget displayed when the database fails to open, giving the user a visible error rather than a silent crash
- `PactCreationViewModel` and `PactDetailViewModel` refactored to delegate all persistence to `PactService` and `PactStatsService` respectively
- `PactStatsService` extended with `loadShowupsForPact()` helper so `PactDetailViewModel` can load showups without reaching into `showupRepositoryProvider`
- `pactServiceProvider` composed from the three lower-level providers; existing `ProviderContainer` overrides in tests continue to work
- 637 tests passing, analyzer clean

---

## [0.17.0] — 2026-05-05 (PR #47 merged)

### Added — Atomic pact creation and stop-pact transaction (HAB-11 Work Unit 3)

- [user-none]
- `lib/slices/pact/application/pact_transaction_service.dart` — `PactTransactionService` encapsulates two atomic operations: `savePactWithShowups(pact, showups)` wraps pact insert and showup batch-save in a single sqflite transaction so a showup-write failure can never leave an orphan pact row; `stopPactTransaction(pactId, stoppedAt, reason)` atomically deletes pending showups and updates the pact status to stopped in one transaction
- `PactCreationViewModel` wired to call `PactTransactionService.savePactWithShowups()` instead of the previous two-step insert + saveShowups path, resolving the HAB-16 rollback tech debt atomically
- `PactDetailViewModel` wired to call `PactTransactionService.stopPactTransaction()` for the stop-pact flow, replacing the previous separate delete + update calls
- HAB-16 (rollback exception masks original error in pact creation) resolved: the orphan-pact risk is eliminated because the transaction rolls back atomically on any failure
- 626 tests passing, analyzer clean

---

## [0.16.0] — 2026-05-05 (PR #46 merged)

### Added — SQLite database and repository implementations (HAB-11 Work Unit 2)

- [user-none]
- `lib/infrastructure/persistence/habit_loop_database.dart` — `HabitLoopDatabase` owns the sqflite `Database` singleton lifecycle and schema v1 DDL via `runMigrations` (public static for test injection); canonical DDL for `pacts` and `showups` tables consolidated here
- `lib/slices/pact/data/sqlite_pact_repository.dart` — `SqlitePactRepository` — production `PactRepository` implementation backed by sqflite; uses `PactMapper` for row conversion; `updatePact` issues a targeted `UPDATE` on the primary key
- `lib/slices/showup/data/sqlite_showup_repository.dart` — `SqliteShowupRepository` — production `ShowupRepository` implementation; `getShowupsForDate` and `getShowupsInRange` use epoch-ms boundaries derived from local-time midnight via `ShowupDateUtils`; `saveShowups` uses `INSERT OR REPLACE` for idempotent batch upserts
- `sqflite_common_ffi` added as dev dependency to enable in-memory SQLite for unit tests on macOS
- Schema DDL comment blocks removed from `PactMapper`/`ShowupMapper` (canonical DDL now lives in `HabitLoopDatabase.runMigrations`)
- `docs/ARCHITECTURE.md` updated with new file entries, updated Data layer description, and updated Persistence infrastructure paragraph
- `AGENTS.md` workflow updated: simulator smoke test step removed from the standard delivery workflow
- 614 tests passing (561 pre-existing + 53 new), analyzer clean

---

## [0.15.0] — 2026-05-03 (PR #45 merged)

### Added — SQLite mappers and codec (HAB-11 Work Unit 1)

- [user-none]
- `lib/infrastructure/persistence/schedule_codec.dart` — JSON codec for `ShowupSchedule` supporting all three schedule types (`daily`, `weekly`, `monthly`); encodes to a plain `Map<String, dynamic>` suitable for SQLite text columns
- `lib/infrastructure/persistence/pact_mapper.dart` — bidirectional mapper between `Pact` domain model and SQLite row (`Map<String, dynamic>`); handles all nullable fields and delegates schedule serialisation to `ScheduleCodec`
- `lib/infrastructure/persistence/showup_mapper.dart` — bidirectional mapper between `Showup` domain model and SQLite row; handles `ShowupStatus` and `Duration` round-trips
- `docs/ARCHITECTURE.md` updated with `persistence/` directory tree entry and Persistence paragraph describing the mapper/codec layer
- `AGENTS.md` step 3 updated: branch must be created from `origin/main`
- 561 tests passing, analyzer clean

---

## [0.14.0] — 2026-05-03 (PR #44)

### Changed — Single-ticket workflow, pre-merge housekeeping, CI version-tag fix

- [user-none]
- `AGENTS.md`: only one ticket may be in progress at a time; `docs/BACKLOG.md` `## In Progress` section signals the active ticket; step 3 marks the ticket there when the branch is created; step 16 revised — product-owner commits CHANGELOG + BACKLOG + pubspec bump onto the feature branch *before* merge so all housekeeping lands in one squash commit; version bump no longer requires user approval
- `docs/BACKLOG.md`: `## In Progress` section added at the top; HAB-47 and HAB-49 removed from Unscheduled (merged)
- `.github/workflows/ci.yml` `version-tag` job: `git pull --rebase` moved to *before* the `sed`/commit instead of after — eliminates the rebase conflict when a prior build-number bump landed on main while the job was waiting for distribute steps to finish

---

## [0.13.0] — 2026-05-03 (PR #42 + PR #43)

### Added — Experiment registry and experimentation stack documentation (HAB-49)

- [user-none]
- `docs/experiments/README.md` added: index table of all experiments (empty to start), status definitions (`running`, `won`, `lost`, `abandoned`), and a step-by-step "Starting an experiment" protocol with ID numbering convention
- `docs/experiments/TEMPLATE.md` added: per-experiment file template covering hypothesis, setup, primary and guardrail metrics, audience, ramp plan, stop rule, decision, and learnings; status field defaults to `running`
- `docs/ARCHITECTURE.md` updated with a brief mention of `docs/experiments/` as the experiment registry location
- `AGENTS.md` updated: documentation table entry for the registry; new Experiments section describing how agents should update the registry when an experiment concludes; clarification that Firebase A/B Testing is console-only (no extra SDK needed)
- Default experimentation stack defined: Firebase Remote Config + Firebase A/B Testing for the near term, with explicit criteria for when to evaluate dedicated tools (Statsig, LaunchDarkly, or PostHog)

### Changed — Logging infrastructure and deepened Crashlytics instrumentation (HAB-47)

- `talker_flutter`-based `LogService` abstraction introduced in `lib/infrastructure/logging/`: `TalkerLogService` (in-app overlay in debug mode), `NoopLogService` (for tests), and a Riverpod `logServiceProvider`
- `CrashlyticsService` extended with `setCustomKey(String key, Object value)` — implemented in `FirebaseCrashlyticsService`, `NoopCrashlyticsService`, and `FirebaseCrashlyticsClientAdapter`
- `main.dart` wired to instantiate Talker, override `logServiceProvider` in debug builds, and set `locale` and `app_session_start_time` custom Crashlytics keys on startup
- Breadcrumb `crashlyticsService.log()` calls added in `DashboardViewModel`, `PactCreationViewModel`, `PactDetailViewModel`, and `ShowupDetailViewModel` on load and user actions; `recordError` added in catch blocks for non-fatal exception capture
- PII rules enforced: user-entered text (habit names, notes, stop reasons) logged only as `field.length=N`; IDs, timestamps, counts, and enum values logged freely
- 497 tests pass, analyzer clean

---

## [0.12.0] — 2026-05-01 (PR #41 merged)

### Changed — DDD-style layered architecture refactor (HAB-45)

- [user-none]
- `lib/features/` renamed to `lib/slices/`; all import sites updated to canonical paths
- `lib/domain/` introduced as a top-level directory for pure domain models and repository interfaces shared across slices (`pact/`, `showup/`)
- `lib/infrastructure/` groups all cross-cutting services (`analytics/`, `crashlytics/`, `remote_config/`); each service's `domain/` subdirectory renamed to `contracts/` to avoid shadowing the top-level `lib/domain/`
- `PactBuilder`, `PactCreationState`, and `PactStatsService` moved from `slices/pact/domain/` to `slices/pact/application/`
- `ShowupGenerationService` moved from `slices/showup/domain/` to `slices/showup/application/`
- `ScheduleType` enum extracted from `PactBuilder` to `lib/domain/pact/schedule_type.dart`
- UI state classes (`DashboardState`, `PactDetailState`, `PactListState`, `ShowupDetailState`) moved from slice `domain/` to their respective `ui/generic/` directories
- All re-export stubs removed; every import site updated to the canonical file path
- Zero logic changes; 469 tests pass, analyzer clean

---

## [0.11.11] — 2026-04-30 (PR #40 merged)

### Fixed — iOS cold-start white screen (HAB-44)

- [user] The app launch screen no longer shows a white flash on iOS
- `LaunchScreen.storyboard` background changed from white to brand teal (`#00637B`); transparent foreground icon (from Android adaptive icon layer) replaces the flat opaque icon — logo now floats seamlessly on the teal background, matching Android's splash screen
- `Main.storyboard` root view background changed from white to teal (`#00637B`) — eliminates the white flash during Firebase init between launch screen dismissal and first Flutter frame
- `SceneDelegate.swift` sets `UIWindow.backgroundColor` to teal (`#00637B`) — closes the last remaining white gap caused by the UIKit window default white showing through the transparent `FlutterViewController` view during engine init
- `dashboard_page_ios.dart`: removed `ColoredBox(systemBackground)` that forced white on the calendar strip and showup list while the nav bar and `PactsPanel` used `colorScheme.surface` (mint); set `CupertinoListTile.backgroundColor` to transparent for full visual consistency
- `ios/Podfile.lock`: `firebase_remote_config` and `FirebaseABTesting` pods added (were missing despite being declared in `pubspec.yaml` since v0.10.3)
- 469 tests pass, analyzer clean

---

## [0.11.10] — 2026-04-29 (HAB-17)

### Refactored — Extract PactBuilder from PactCreationState (HAB-17)

- [user-none]
- `PactBuilder` introduced in `lib/features/pact/domain/pact_builder.dart`: owns the 7 pact-data fields (`habitName`, `startDate`, `endDate`, `showupDuration`, `scheduleType`, `schedule`, `reminderOffset`), the `_addMonths` month-clamping helper, and the `ScheduleType` enum; exposes validity predicates (`isDateRangeValid`, `isShowupDurationValid`, `isScheduleSet`, `isHabitNameValid`, `isComplete`) and a `build({id, createdAt})` factory that throws `StateError` if incomplete
- `PactCreationState` slimmed to wizard-navigation concerns only: holds `builder: PactBuilder`, `currentStep`, `commitmentAccepted`, `isSubmitting`, `submitError`; data-field params removed from `copyWith`; proxy getters (`habitName`, `startDate`, etc.) delegate to `builder` so zero widget changes were needed; `canAdvanceFromStep` is now a pure dispatch table routing each step to the corresponding builder predicate
- `PactCreationViewModel` gains private `_updateBuilder()` helper; all data-field setters route through it; `submit()` guard replaced with `if (!state.builder.isComplete) return;` and manual `Pact(...)` constructor replaced with `state.builder.build(id: ..., createdAt: now)`
- `ScheduleType` re-exported from `pact_creation_state.dart` so all existing import sites remain unchanged
- 43 new `PactBuilder` tests; `PactCreationState` tests rewritten to cover dispatch-table delegation and proxy-getter correctness; 468 tests pass, analyzer clean

---

## [0.11.9] — 2026-04-27 (PR #36 merged)

### Added — iOS builds wired to Firebase App Distribution (HAB-28)

- [user-none]
- `build-ios` job added to `.github/workflows/ci.yml` running on `macos-latest`; builds a release IPA using the Apple distribution certificate and ad-hoc provisioning profile stored as GitHub Actions secrets (`IOS_CERTIFICATE_P12`, `IOS_CERTIFICATE_PASSWORD`, `IOS_PROVISIONING_PROFILE`, `IOS_TEAM_ID`)
- `distribute-ios` job added; uploads the signed IPA to Firebase App Distribution using the `FIREBASE_IOS_APP_ID` and `FIREBASE_SERVICE_ACCOUNT_IOS` secrets, running on every merge to `main` only
- `version-tag` job updated to emit `both`, `android`, or `ios` suffix depending on which platform builds succeeded, and pinned to the triggering commit SHA to close a race window where a concurrent build-number bump could cause the tag to target the wrong commit
- `docs/VERSIONING.md` updated with the `FIREBASE_IOS_APP_ID` and `FIREBASE_SERVICE_ACCOUNT_IOS` secrets, the revised CI pipeline diagram, and the race-window fix explanation

---

## [0.11.8] — 2026-04-27 (PR #38 merged)

### Fixed — CupertinoDynamicColor dark-mode resolution in ShowupStatusColors (HAB-41)

- [user] Calendar strip dots and showup status icons now correctly adapt to dark mode on iOS
- `ShowupStatusColors.cupertino` const factory removed; both iOS dashboard call sites now resolve `CupertinoColors.activeGreen`, `CupertinoColors.destructiveRed`, and `CupertinoColors.systemGrey` via `resolveFrom(context)` before passing them to the `ShowupStatusColors` constructor, restoring correct light/dark adaptation for calendar-strip dots and showup tile icons in iOS dark mode
- 404 tests pass, analyzer clean

---

## [0.11.7] — 2026-04-27 (PR #37 merged)

### Changed — Extract shared formatLocaleDate helper to eliminate six-site duplication (HAB-42)

- [user-none]
- `formatLocaleDate(BuildContext context, DateTime date)` helper added to `lib/l10n/date_formatters.dart` as the single canonical definition of the `DateFormat.yMd(locale).format(date)` pattern
- All six previous call sites unified: inline usages in `pact_duration_step_ios.dart`, `pact_duration_step_android.dart`, `pact_detail_page_ios.dart`, and `pact_detail_page_android.dart` replaced; `formatPactDate` in `pact_creation_formatters.dart` and `formatShowupDate` in `showup_formatters.dart` delegated to the shared helper
- `docs/ARCHITECTURE.md` updated to document `lib/l10n/date_formatters.dart`
- 402 tests pass, analyzer clean

---

## [0.11.6] — 2026-04-26 (PR #35 merged)

### Fixed — Align pubspec.yaml version name with changelog (HAB-43)

- [user-none]
- `pubspec.yaml` version name bumped from `0.1.0` to `0.11.5` so Firebase App Distribution labels builds with the correct version instead of the initial scaffold value
- `AGENTS.md` workflow updated: step 10 now requires verifying that `pubspec.yaml` version name matches the latest `CHANGELOG.md` entry before committing, and updating it (with user approval) when a new changelog entry is added
- 399 tests pass, analyzer clean

---

## [0.11.5] — 2026-04-25 (PR #34 merged)

### Changed — Reduce duplicated iOS/Android dashboard widget logic (HAB-15)

- [user-none]
- Extracted shared formatter helpers — `pact_creation_formatters.dart`, `pact_formatters.dart`, `showup_formatters.dart` — replacing duplicated date, schedule, reminder, and status formatting logic across commitment steps, schedule steps, pact detail pages, showup detail pages, and the pacts summary bar
- Extracted `ShowupStatusColors` — a platform-agnostic colour-role resolver with Cupertino and Material factory constructors, replacing inline status-colour switches in both dashboard pages and showup tile implementations
- Extracted `ShowupStatusDots` — a platform-agnostic calendar-strip dot widget encapsulating the 1/2/3/4+ overflow layout and key naming, replacing `_buildDots()` in both dashboard pages
- Extracted `SummaryRow` — a platform-agnostic two-column label/value row for the commitment step summary card, replacing `_SummaryRow` in both commitment step files
- `docs/ARCHITECTURE.md` updated to document the expanded `generic/` responsibilities
- 399 tests pass, analyzer clean, dart format clean

---

## [0.11.4] — 2026-04-21 (PR #33 merged)

### Changed — Code quality baseline and dart format enforcement (HAB-33)

- [user-none]
- 13 lint rules added to `analysis_options.yaml` covering readability (`always_declare_return_types`, `avoid_print`, `prefer_single_quotes`, etc.), safety (`avoid_dynamic_calls`, `cast_nullable_to_non_nullable`), and Flutter-specific concerns (`use_build_context_synchronously`, `sized_box_for_whitespace`)
- `dart format --line-length 120` applied across the entire codebase in a dedicated formatting commit, keeping style-only changes separate from functional work
- CI (`github/workflows/ci.yml`) gains a `dart format --output=none --set-exit-if-changed` check on every push and PR, excluding generated files (`firebase_options.dart`, `lib/l10n/generated/*`)
- `AGENTS.md` and `.claude/agents/developer.md` updated to require a formatting commit (separate from functional commits) as part of the standard ticket delivery workflow; worktree-per-issue convention documented throughout

---

## [0.11.3] — 2026-04-21 (PR #32 merged)

### Changed — Per-app language selection (HAB-39)

- [user] `CFBundleLocalizations` array added to `ios/Runner/Info.plist` listing `en`, `fr`, `de`, so iOS Settings shows a per-app language picker under the app's entry (iOS 13+)
- [user] `android/app/src/main/res/xml/locales_config.xml` created with the three supported locales and referenced via `android:localeConfig` on the `<application>` element in `AndroidManifest.xml` (Android 13+ / API 33; older versions are unaffected)
- No Dart changes required — Flutter's existing `AppLocalizations` setup already handles locale switching once the platform declarations are in place

---

## [0.11.2] — 2026-04-21 (PR #31 merged)

### Changed — Dark mode support (HAB-37)

- `darkMaterialTheme` added to `HabitLoopTheme` using Material3 container tokens so all surfaces, text, and icons adapt automatically to the system colour scheme
- [user] `ThemeMode.system` wired into `MaterialApp` so the app follows the device's light/dark preference without any manual toggle
- `CupertinoTheme` brightness propagated from the active `BuildContext` so iOS widgets also respond correctly to dark mode
- [user] All hardcoded non-adaptive colours replaced with Material3 container tokens across Android widgets (Dashboard, Pact creation wizard, Pact detail, Showup detail, pacts panel, calendar strip, status dots, tiles)

---

## [0.11.1] — 2026-04-21 (PR #30 merged)

### Changed — Lock app to portrait orientation (HAB-38)

- [user] `Info.plist` updated to list only `UIInterfaceOrientationPortrait` in `UISupportedInterfaceOrientations` (iPhone), so iOS phones stay portrait-only regardless of device rotation
- iPad landscape support preserved in `UISupportedInterfaceOrientations~ipad` to comply with App Store guideline 10.1, which requires iPad apps to support both landscape orientations
- [user] `AndroidManifest.xml` `MainActivity` entry updated with `android:screenOrientation="portrait"` so Android devices remain locked to portrait

---

## [0.11.0] — 2026-04-20 (PR #29 merged)

### Fixed — iOS home indicator gesture on dashboard bottom sheet (HAB-36)

- [user] The swipe-up home gesture on iPhone now works correctly when the pacts panel is visible
- Removed the invisible gesture-blocking overlay that was preventing the native iOS swipe-up home gesture while the dashboard bottom sheet was visible; the `DraggableScrollableSheet` now receives gestures correctly without any custom bottom reserve
- The mint safe-area visual treatment (achieved via `CupertinoPageScaffold.backgroundColor`) is preserved, so no white stripe reappears below the bottom sheet
- Focused widget test added to `dashboard_page_ios_test.dart` asserting that no custom home-indicator reserve or blocking overlay is present in the widget tree

---

## [0.10.4] — 2026-04-19 (PR #28 merged)

### Added — App design foundation and launcher icon (HAB-35)

- Shared Habit Loop visual foundation added in `lib/theme/`: Material and Cupertino themes now use the same teal/growth/sunrise palette, and pact status colors consume semantic app colors instead of ad-hoc Material defaults
- [user] New Habit Loop app icon source added under `assets/app_icon/` and integrated into iOS and Android launcher assets, using the approved original icon composition with opaque iOS PNGs
- [user] Android adaptive launcher icon and splash screen now share the same teal background color and tuned foreground sizing so the icon fills the launcher surface without the previous visible clipping
- [user] iOS pact creation now includes a small step indicator using the shared palette, improving consistency with the newly defined app visual language
- iOS dashboard keeps the bottom safe-area visually aligned with the mint bottom sheet via the scaffold background, with focused test coverage documenting that no custom home-indicator overlay or reserve is used
- `docs/ARCHITECTURE.md` updated to document the shared theme layer and app icon asset source; tests added for the theme, iOS pact creation step indicator, and iOS dashboard safe-area treatment

---

## [0.10.3] — 2026-04-19 (PR #27 merged)

### Added — Firebase Remote Config integration (HAB-25)

- [user-none]
- `firebase_remote_config` SDK added to `pubspec.yaml`; a new `remote_config/` vertical slice introduces `RemoteConfigService` (abstract interface with a no-throw contract), `FirebaseRemoteConfigService` (backed by `FirebaseRemoteConfigClientAdapter`), and `NoopRemoteConfigService` for debug/profile builds
- `RemoteConfigDefaults` class acts as the single source of truth for all default values; `max_active_pacts` defaults to `3`
- `remoteConfigServiceProvider` wired via Riverpod so the service can be overridden in tests; `main.dart` constructs the adapter, calls `initialize()`, and overrides the provider under `kReleaseMode`
- Dashboard pact-count warning threshold replaced: hardcoded `>= 3` replaced with `remoteConfigServiceProvider.getInt('max_active_pacts')`, making the limit remotely configurable without a new release
- `tooManyPactsBody` l10n updated across EN/FR/DE to be plural-aware on the limit value (not the existing count), so copy is grammatically correct when `max_active_pacts = 1`
- `docs/ARCHITECTURE.md` updated with `remote_config/` directory tree, Layers section, and `firebase_remote_config` dependency
- 361 tests passing, analyzer clean

---

## [0.10.2] — 2026-04-18 (PR #25 merged)

### Fixed — startDate normalization and injectable now in pact detail (HAB-34)

- [user-none]
- `PactCreationState` constructor and `PactCreationViewModel.setStartDate()` now normalize `startDate` to midnight, preventing a wall-clock time component from causing `duration_days` in `pact_created` analytics to under-count by 1 and `daysActive` in `pact_stopped` to report 0 when a pact is stopped the morning after an evening creation
- `pactDetailNowProvider` (`Provider<DateTime>`) extracted and wired into both `load()` (auto-completion check) and `stopPact()` (analytics), matching the `showupDetailNowProvider` and `pactCreationTodayProvider` pattern; `PactDetailScreen.initState()` and `onStopPact()` both invalidate the provider before use so the clock is always fresh

---

## [0.10.1] — 2026-04-18 (PR #21 merged)

### Fixed — Pact stats and dashboard analytics fixes (HAB-30, HAB-31, HAB-32)

- [user] Pact statistics are now preserved correctly after stopping a pact
- `pact_created` analytics now reports inclusive `duration_days`, aligning daily 6-month pact duration semantics with `showups_expected` and removing the apparent off-by-one mismatch
- Stopped pacts now preserve historical showup stats after active showups are deleted, and showup status changes refresh persisted pact stats through a single service boundary
- Dashboard `screen_view` analytics now fire every time the dashboard becomes visible again after returning from pact creation, pact detail, or showup detail flows

## [0.10.0] — 2026-04-17 (PR #20 merged)

### Added — Firebase Crashlytics integration (HAB-29)

- `firebase_crashlytics` SDK added to `pubspec.yaml`; a new `crashlytics` vertical slice introduces `CrashlyticsService` (abstract interface with a strict no-throw contract), `FirebaseCrashlyticsService` (backed by `FirebaseCrashlyticsClientAdapter`), and `NoopCrashlyticsService`
- `FlutterError.onError` and `PlatformDispatcher.instance.onError` wired to Crashlytics in `main.dart` so both Flutter-layer and native crashes are captured in release builds; debug and profile builds fall back to `NoopCrashlyticsService`
- `crashlyticsServiceProvider` provided via Riverpod so the service can be overridden in tests; `FakeCrashlyticsService` in `test/crashlytics/` for dependency injection
- `NoopAnalyticsService` and `NoopCrashlyticsService` now log via `debugPrint` in debug/profile builds for easier local debugging
- [user] `Pact.createdAt` field added; `ShowupGenerationService.ensureShowupsExist` and `ShowupGenerator.countTotal` now respect it to prevent past-due intra-day showups from being resurrected on dashboard load or causing a ghost "1 remaining" in pact stats
- `ARCHITECTURE.md` corrected: raw `FirebaseCrashlytics` SDK is referenced both via the adapter and directly in pre-`runApp` error handlers

---

## [0.9.5] — 2026-04-11 (PR #19 merged)

### Added — Firebase Analytics integration (HAB-26)

- [user-none]
- `firebase_analytics` SDK added to `pubspec.yaml`; a new `analytics` vertical slice introduces `AnalyticsService` (abstract interface), `FirebaseAnalyticsService` (backed by `FirebaseAnalyticsClientAdapter`), and `NoopAnalyticsService` — infrastructure only, no widgets
- Per-vertical `analytics/` packages: `pact/analytics/` contains `PactCreatedEvent` and `PactStoppedEvent`; `showup/analytics/` contains `ShowupMarkedDoneEvent`, `ShowupMarkedFailedEvent`, and `ShowupAutoFailedEvent` — events live next to the domain they describe
- Events tracked: `pact_created` (schedule type, duration days, showup duration minutes, reminder offset, showups expected), `pact_stopped` (days active, done/failed/remaining counts), `showup_marked_done`, `showup_marked_failed`, `showup_auto_failed`
- Screen views tracked via `AnalyticsScreen` enum on dashboard, pact creation, pact detail, and showup detail screens
- `kReleaseMode` guard in `main.dart`: debug/profile builds inject `NoopAnalyticsService`; only release builds wire `FirebaseAnalyticsService`
- `analyticsServiceProvider` provided via Riverpod so the service can be overridden in tests
- All analytics failures are swallowed in view models so analytics can never surface errors to the user
- `FakeAnalyticsService` in `test/features/analytics/` for dependency injection; `PactCreationViewModel`, `PactDetailViewModel`, and `ShowupDetailViewModel` tests assert correct events are fired with the right parameters (290 tests passing)

---

## [0.9.4] — 2026-04-11 (PR #18 merged)

### Added — Android CI/CD pipeline with Firebase App Distribution (HAB-20)

- [user-none]
- GitHub Actions `distribute-android` job updated to upload the Android AAB to Firebase App Distribution on every merge to `main` using the Firebase App Distribution GitHub Action
- `FIREBASE_APP_ID_ANDROID` and `FIREBASE_TOKEN` GitHub Actions secrets wired into the workflow; build artifacts flow from the `build-android` job via uploaded artifacts
- Distribution only runs on the `main` branch; feature branch builds continue to build without distributing or tagging

---

## [0.9.3] — 2026-04-10 (PR #17 merged)

### Added — Firebase project setup (HAB-27)

- [user-none]
- `firebase_core` added to `pubspec.yaml`; `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` called in `main.dart` before `runApp`, so all subsequent Firebase SDKs (Analytics, Remote Config, App Distribution) can be added without further wiring
- `com.google.gms:google-services` Gradle plugin applied to `android/settings.gradle.kts` and `android/app/build.gradle.kts`
- `ios/Runner.xcodeproj/project.pbxproj` updated with Firebase configuration entries
- `lib/firebase_options.dart` added to `.gitignore` alongside `google-services.json` and `GoogleService-Info.plist` — credentials are never committed; branch history cleaned with `git filter-repo` to remove accidentally committed secrets

---

## [0.9.2] — 2026-04-10 (PR #16 merged)

### Changed — Showup generation window and date arithmetic

- Replaced `DateTime(year, month, day + 7)` arithmetic in `pact_creation_view_model.dart` and `dashboard_view_model.dart` with `date.add(const Duration(days: 7))`, which handles month-end boundaries correctly and is consistent with the `_addMonths()` pattern introduced in v0.2.0
- [user] Expanded the showup generation window from 7 to 10 days to ensure the full 7-day calendar strip is always covered with a DST-safe buffer; updated tests to assert the wider window

---

## [0.9.1] — 2026-04-10 (PR #15 merged)

### Changed — Lazy DateTime candidate generation in ShowupGenerator

- [user-none]
- `_candidatesDaily`, `_candidatesWeekly`, `_candidatesMonthly`, and `_monthsInRange` converted from `List<DateTime>` builders to `sync*` / `yield` lazy `Iterable<DateTime>` generators
- New private dispatcher `_candidates(Pact)` routes to the correct generator based on schedule type
- `_generateInRange` and `_countInRange` now iterate lazily — no full-pact `DateTime` list is ever materialised, eliminating ~183 allocations per `DashboardViewModel.load()` call on a 6-month daily pact

---

## [0.9.0] — 2026-04-09 (PR #14 merged)

### Added — Lazy windowed showup generation + dynamic calendar strip

- `ShowupGenerator.generateWindow()` generates only showups within a configurable rolling window ahead of today instead of the full pact duration; `countTotal()` computes the total showup count without materialising all showups
- `ShowupGenerationService` encapsulates windowed generation logic and exposes `countShowupsForPact()` helper
- `PactStats` updated to accept a `totalShowups` override, enabling accurate stats using `countTotal()` rather than the persisted subset
- `PactDetailViewModel` uses `ShowupGenerator.countTotal()` for remaining/total counts so stats are accurate even when only a window of showups is persisted
- `DashboardViewModel` generates the next window on load and refreshes it lazily as the calendar scrolls into future dates
- [user] Calendar strip `todayIndex` offset ramps gradually over the first 3 days (day 1: today at index 0, day 2: index 1, day 3: index 2, day 4+: centered at index 3) to avoid a visual jump when a pact is first created

---

## [0.8.0] — 2026-04-08 (PR #13 merged)

### Added — Showup detail screen

- `ShowupDetailState` and `ShowupDetailViewModel` (Riverpod `autoDispose` notifier) backed by `ShowupRepository`; loads showup and resolves the parent pact name for the header
- [user] iOS (`CupertinoPageScaffold`) and Android (`Scaffold`) detail screens: shows scheduled time, habit name, and showup status with Done / Failed action buttons
- [user] Auto-fail on open: if the screen is opened after the showup's scheduled window has passed (`now > scheduledAt + duration`), the showup is immediately persisted as `failed`; `nowProvider` is used so the clock is injectable and testable
- [user] Save Note button disabled until the note content differs from the persisted value, preventing spurious writes
- Split error fields: `markError` for Done/Failed status mutations and `noteError` for note saves, so each action reports failures independently
- [user] Localised `"(habit deleted)"` fallback displayed when the parent pact can no longer be found in the repository
- [user] Dashboard showup tiles now carry a chevron and navigate to the detail screen; `nowProvider` invalidated on return so stale timestamps do not persist across navigations
- 12 new l10n keys across EN / FR / DE: `showupDetailTitle`, `showupDone`, `showupFailed`, `showupPending`, `markDone`, `markFailed`, `noteLabel`, `notePlaceholder`, `saveNote`, `markError`, `saveNoteError`, `habitDeleted`

---

## [0.7.1] — 2026-04-05 (PR #12 merged)

### Changed — Agent comment prefixes for distinguishability

- [user-none]
- Tech Lead PR comments now prefixed with **[Tech Lead]** and Code Reviewer PR comments with **[Code Reviewer]** on all inline and general comments, so both agents' findings are distinguishable when reviewing in parallel

---

## [0.7.0] — 2026-04-05 (PR #11 merged)

### Added — Developer agent for TDD feature implementation

- [user-none]
- Developer agent (`.claude/agents/developer.md`, model `claude-sonnet-4-6`) that implements work units produced by the Tech Lead agent following a strict TDD cycle (Red → Green → Refactor)
- Agent requires an approved Tech Lead implementation plan (read from Linear issue comments) before writing any code
- Branch naming convention enforced: `feature/HAB-XX-description`
- Full TDD cycle: write failing tests, implement minimum code to pass, refactor, run `flutter test` and `flutter analyze`
- Smoke test on both iOS and Android platforms required before opening a PR
- After pushing a PR the agent transitions the Linear issue to "In Review" and cues the orchestrator to invoke the Tech Lead and Code Reviewer agents in parallel for review
- Delegates `docs/ARCHITECTURE.md` updates to the Tech Lead agent and `docs/PRODUCT_SPEC.md` updates to the Product Owner agent; does not merge PRs (that remains the Product Owner's responsibility)

---

## [0.6.0] — 2026-04-05 (PR #10 merged)

### Added — Tech Lead agent and review wiring

- [user-none]
- Tech Lead agent (`.claude/agents/tech-lead.md`, model `claude-opus-4-6`) that produces structured implementation plans from Linear issues: dependencies, models, UI changes, test strategy, ordered phases, and Developer work units
- `CLAUDE.md` workflow updated: step 1 now invokes the Tech Lead agent for large changes instead of producing plans inline; step 11 invokes tech-lead and code-reviewer in parallel (they check independent concerns — architectural vs runtime/launch)
- `model: claude-opus-4-6` field added to `tech-lead.md`; `model: claude-sonnet-4-6` added to `product-owner.md` and `code-reviewer.md` frontmatter
- `code-reviewer.md` updated with an explicit pre-reporting reasoning checklist (trigger sequence, existing handling, test coverage, worst-case outcome) — a finding is only reported when all four questions can be answered concretely
- `docs/AGENTS.md` updated to mark Phase 3 Done and record next actions

---

## [0.5.0] — 2026-04-04 (PR #9 merged)

### Added — Multi-agent workflow and Linear integration

- [user-none]
- Product Owner agent (`.claude/agents/product-owner.md`) wired into session-start and post-merge workflow: reads Linear backlog, summarises released and remaining work, manages BACKLOG.md and CHANGELOG.md regeneration from Linear
- `.mcp.json` committed — Linear MCP server configured for the workspace, enabling all agents to query and update Linear issues
- `.claude/agents/` directory committed to the repository; `code-reviewer.md` (previously untracked) and `product-owner.md` now versioned
- `docs/AGENTS.md` describing the full multi-agent plan (Product Owner, Tech Lead, Developer, Code Reviewer)
- Backlog and changelog migrated to Linear as the single source of truth: `BACKLOG.md` is now generated from open Linear issues; `CHANGELOG.md` is maintained by the Product Owner agent after each merge
- HAB-10 (v0.5.0 milestone) closed as Done; milestone reached 100% completion

---

## [0.4.0] — 2026-04-04 (PR #7 merged)

### Added — Pact detail screen and persistent pacts panel

- [user] Pact detail screen: stats (done / failed / remaining or cancelled / streak), timeline (start date, end date, days remaining), stop pact with confirmation dialog and optional explanation
- [user] Pact detail screen is accessible for active, stopped, and completed pacts
- [user] Persistent `DraggableScrollableSheet` panel on the dashboard listing all pacts with filter chips (Active / Done / Stopped) and a summary bar
- [user] Tapping a pact tile navigates to its detail screen; returning refreshes both the pact list and the dashboard calendar
- [user] Auto-completion: `PactDetailViewModel.load()` transitions an active pact to `completed` when its end date has passed (`daysLeft ≤ 0`) or all showups are resolved
- Locale-aware date and time formatting throughout (EN / FR / DE)
- Localised section headers (Stats, Timeline, Stop reason) in all three locales
- New l10n keys: `sectionStats`, `sectionTimeline`, `sectionStopReason`, `stopPactError`, `pactsActive`, `pactsDone`, `pactsCancelled`, `addPact`, `pactListTitle`, `filterActive`, `filterDone`, `filterCancelled`, `pactNextShowup`, `pactEndedOn`, `pactCancelledOn`

### Fixed

- `stopError` now displayed to the user when stopping a pact fails
- `TextEditingController` in stop dialogs wrapped in `try/finally` to guarantee disposal
- `assert(pact != null && stats != null)` added to `_PactDetailContent.build` on both platforms; defensive null guard retained for release mode
- Removed duplicate `pactListViewModelProvider.load()` — `DashboardScreen` owns all cold-start loads; `PactsPanel` is a pure observer
- Chevron removed from dashboard showup tiles (showup detail screen not yet implemented)
- Dashboard `getAllPacts()` used instead of `getActivePacts()` so pact names remain available across status transitions

### Tests

- 3 new tests for auto-completion: expired end date, all showups resolved, no-op (active with pending showups)

---

## [0.3.0] — 2026-04-03 (PR #5 merged)

### Added — Pact count warning and calendar dot layout

- [user] Warning dialog before pact creation when the user already has 3 or more active pacts; plural-aware copy in EN/FR/DE
- iOS warning uses `CupertinoAlertDialog`; Android uses `AlertDialog`
- [user] Crossfade animation when switching days in the calendar strip
- iOS nav-bar `+` button hidden on empty state (matching Android FAB behaviour)
- New l10n keys: `cancel`, `tooManyPactsTitle`, `tooManyPactsBody` (plural), `tooManyPactsConfirm`

### Changed — Calendar strip dot layout

- [user] 1 showup → 1 dot; 2 → 2 dots on one row; 3 → 2+1 rows; 4+ → single large overflow dot
- [user] Overflow dot colour: grey while any showup is still pending; green if all resolved and done ≥ failed; red if failed > done
- Overflow dot key includes date (`status-dot-overflow-YYYY-MM-DD`) to prevent key collisions across the 7-day strip

### Fixed

- TOCTOU race: `_creatingPact` flag prevents double-tap from bypassing the pact count guard
- `onCreatePact` typed as `AsyncCallback` so exceptions after `await` are not silently dropped
- `hasActivePactsProvider` now invalidated on return from pact creation via the warning-dialog path

---

## [0.2.0] — 2026-04-03 (PR #4 merged)

### Added — Dashboard wiring

- [user] Showups now appear in the calendar after you create a pact
- Showups are now generated and persisted when a pact is created via `PactCreationViewModel.submit()`
- `pactCreationShowupRepositoryProvider` — new Riverpod provider for the showup repository used during pact creation
- `deletePact(String id)` added to `PactRepository` interface and `InMemoryPactRepository`
- Shared `InMemoryShowupRepository` instance wired between dashboard and pact creation in `main.dart`
- Integration test: submit pact → load dashboard → assert showups appear in `calendarDays`

### Fixed

- `endDate` overflow: replaced `DateTime(today.year, today.month + 6, today.day)` with month-overflow-safe `_addMonths()` that clamps the day to the last day of the target month
- iOS `CupertinoDatePicker` assertion: `initial date not >= minimumDate` — strip time component from today when used as `minimumDate`
- iOS modal pickers: Done button no longer cut off by home indicator — switched to `mainAxisSize: MainAxisSize.min` + `SizedBox(height: viewPadding.bottom)` instead of a fixed calculated container height; applied to all pickers in pact duration and schedule steps
- Orphaned pact rollback: `saveShowups` failure now triggers `deletePact` to clean up; failure is surfaced via `submitError`; masking risk documented as tech debt

### Tests

- `pact_creation_view_model_test.dart`: added showup repo override to all containers, 3 new tests (generates showups, skips showups on pact failure, sets error on showup failure)
- `pact_creation_state_test.dart`: end-of-month edge cases for `_addMonths`

---

## [0.1.0] — 2026-03-?? (PR #3 merged)

### Added — Showup domain layer

- [user-none]
- `Showup` model with `id`, `pactId`, `scheduledAt`, `duration`, `status`, and optional `note`
- `ShowupStatus` enum: `pending`, `done`, `failed`
- `ShowupGenerator` — deterministically generates all `Showup` instances for a pact from its `ShowupSchedule`
- `ShowupRepository` interface and `InMemoryShowupRepository` implementation
- `ShowupDateUtils` — helpers for date arithmetic used during generation
- `SaveShowupsResult` — result type returned when persisting a batch of showups
- `PactStats` — computed stats for a pact: made, failed, remaining, and current streak
- Showups are generated and persisted automatically when a pact is created via `PactCreationViewModel`

---

## [0.0.2] — 2026-02-?? (PR #1 merged)

### Added — Pact creation wizard

- [user] 5-step wizard: commitment confirmation → habit name → pact duration → showup duration → schedule → reminder
- [user] `ShowupSchedule` supporting three modes: every day at a time, specific weekdays, specific days of the month
- `PactCreationState` and `PactCreationViewModel` (Riverpod notifier) managing wizard state
- `PactRepository` interface and `InMemoryPactRepository` implementation
- `Pact` model and `PactStatus` enum (`active`, `stopped`, `completed`)
- Platform-split UI: separate iOS (`CupertinoPageScaffold`) and Android (`Scaffold`) widgets for each step
- Fix: schedule step no longer loses entered entries when navigating back

### Added — Dashboard

- [user] Dashboard screen with a 7-day calendar strip (3 days before / today / 3 days after)
- Today's showup list placeholder (empty state)
- Platform-split UI: `DashboardPageIos` and `DashboardPageAndroid`
- `DashboardState` and `DashboardViewModel`

---

## [0.0.1] — 2026-01-?? (initial scaffold)

### Added

- [user-none]
- Flutter project scaffold targeting iOS and Android
- Riverpod for state management and dependency injection
- sqflite dependency for local storage (not yet used)
- Localizations in English, French, and German (`flutter gen-l10n`, output to `lib/l10n/generated/`)
- `analysis_options.yaml` with `package:flutter_lints`
- CI/CD pipeline (GitHub Actions): test → resolve-version → build-android / build-ios → distribute → version tag
