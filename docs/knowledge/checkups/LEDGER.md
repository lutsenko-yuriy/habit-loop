# Checkup ledger

Tracks due status and open findings for the two-tier periodic code-quality checkup defined in [ADR-0003](../decisions/ADR-0003-two-tier-periodic-code-quality-checkup.md). `scripts/checkup/due.py` reads the **Cadence & due status** table below to report which tier(s) are due; the `/checkup` skill updates this file after each run.

## Cadence & due status

Each tier is tracked as "not yet done this period" — a period label, not an exact-day match — so it stays flagged as overdue until actually run (see ADR-0003). `Period covered` is the period label (`YYYY-MM` for light, `YYYY-Qn` for heavy) of the most recently completed run.

| Tier | Cadence | Last run | Period covered | Next due |
|---|---|---|---|---|
| Light | 1st of every calendar month | 2026-11-30 | 2026-11 | — |
| Heavy | 14th of Jan/Apr/Jul/Oct | 2026-11-30 | 2026-Q4 | — |

## Open findings

Findings needing human decision or larger effort, each carrying an explicit deadline — no individual Linear ticket is filed (per ADR-0003). Classified using [Fowler's Technical Debt Quadrant](https://martinfowler.com/bliki/TechnicalDebtQuadrant.html) before being written up.

| ID | Opened | Tier | Dimension | Debt quadrant | Summary | Deadline | Write-up |
|---|---|---|---|---|---|---|---|
| CHK-2026-09-01-light-1 | 2026-09-01 | Light | Scenario quality | Prudent-inadvertent | Stub scenario `onbreak_showup_does_not_affect_streak_and_increments_skipped_stat` in `break_flow_test.dart` (HAB-195) with four TODO comments needs implementation — re-dated 2026-10-02: step 4 is blocked on CHK-2026-10-02-light-1 (HAB-277); re-dated 2026-11-30, now GH #492 | 2026-12-31 | [CHK-2026-09-01-light](CHK-2026-09-01-light.md) |
| CHK-2026-10-02-light-1 | 2026-10-02 | Light | Doc-reality drift | Prudent-inadvertent | `PRODUCT_SPEC.md` promises a "Skipped on break" pact stat (HAB-195); `PactStats.skippedOnBreak` is computed but never rendered on Pact Detail and has no l10n string — tracked as HAB-277, now GH #492; re-dated 2026-11-30 | 2026-12-31 | [CHK-2026-10-02-light](CHK-2026-10-02-light.md) |
| CHK-2026-11-30-light-1 | 2026-11-30 | Light | Feature-flag lifecycle | Prudent-deliberate | Retire kill-switches `pact_timeline_enabled`, `showup_redemption_enabled`, `about_screen_enabled` (features stable since June 2026; review-by passed 2026-11-16) — or record why they stay | 2027-01-16 | [CHK-2026-11-30-light](CHK-2026-11-30-light.md) |
| CHK-2026-11-30-heavy-1 | 2026-11-30 | Heavy | Readability & structural clarity | Prudent-inadvertent | `_PactDetailContent.build` is ~370 lines / ~55 branches on both iOS and Android (`pact_detail_page_ios.dart`, `pact_detail_page_android.dart`), with mirrored section structure — the new God-widget | 2027-02-28 | [CHK-2026-11-30-heavy](CHK-2026-11-30-heavy.md) |
| CHK-2026-11-30-heavy-2 | 2026-11-30 | Heavy | Readability & structural clarity | Prudent-inadvertent | `main()` in `lib/main.dart` is ~350 lines / ~60 branches — startup wiring (Firebase, Crashlytics, RC, voice bridge, notifications, DB, locale, overrides) in one function | 2027-03-31 | [CHK-2026-11-30-heavy](CHK-2026-11-30-heavy.md) |
| CHK-2026-11-30-heavy-3 | 2026-11-30 | Heavy | Cross-screen UX consistency | Prudent-inadvertent | Button-label casing mixed in English copy (Title Case "Mark as Done"/"Take a Break"/"Save Note" vs sentence case "Run checklist"/"Resume pact"/"Select checklist"), plus "In a break" vs "On break" — needs a casing convention decision | 2027-01-31 | [CHK-2026-11-30-heavy](CHK-2026-11-30-heavy.md) |
| CHK-2026-11-30-heavy-4 | 2026-11-30 | Heavy | Accessibility | Prudent-inadvertent | Unlabeled icon-only controls outside HAB-187's dashboard/wizard scope (pact-detail edit, creation/edit/break close, legacy weekday remove), 36pt checklist buttons, and `systemGrey` "no pacts" dashboard text below AA | 2027-01-15 | [CHK-2026-11-30-heavy](CHK-2026-11-30-heavy.md) |

## Resolved findings

Archive of findings once fixed or otherwise closed out.

| ID | Opened | Resolved | Tier | Dimension | Summary | Write-up |
|---|---|---|---|---|---|---|
| CHK-2026-07-16-light-1 | 2026-07-16 | 2026-07-23 | Light | Doc-reality drift / Scenario quality | Dangling "Load more" pagination test stub (`pact_timeline_flow_test.dart`) — pagination was dropped from `PactTimelineService` mid-HAB-116, docs now corrected, but the stub and the product question (implement for real, or delete) remain open — resolved by HAB-188 WU1 | [CHK-2026-07-16-light](CHK-2026-07-16-light.md) |
| CHK-2026-07-20-heavy-1 | 2026-07-20 | 2026-07-23 | Heavy | Readability & structural clarity | `DashboardViewModel._loadInner` (~175 lines, 6 responsibilities) with duplicated gap-fill/auto-fail sweep loops — resolved by HAB-188 WU4 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-2 | 2026-07-20 | 2026-07-20 | Heavy | Readability & structural clarity | `_PactsPanelState.build` (357-line `build()`, 6-7 levels of nesting) — clearest God-widget in the codebase — resolved by HAB-187 WU1 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-3 | 2026-07-20 | 2026-07-21 | Heavy | Readability & structural clarity | Cupertino picker-sheet scaffold copy-pasted 5x in `schedule_step_ios.dart`, no Android equivalent — resolved by HAB-187 WU2 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-4 | 2026-07-20 | 2026-07-24 | Heavy | Readability & structural clarity | `_mergeRemotePact`/`_mergeRemoteShowup` duplicate merge-rule logic in `firestore_sync_service.dart` — resolved by HAB-188 WU5 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-5 | 2026-07-20 | 2026-07-23 | Heavy | Cross-screen UX consistency | Material icon in an otherwise-Cupertino iOS toolbar (`sync_status_handler.dart`), visible on launch — resolved by HAB-188 WU3 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-6 | 2026-07-20 | 2026-07-23 | Heavy | Cross-screen UX consistency | Inconsistent primary-button hierarchy on Android (`FilledButton`/`ElevatedButton`/`OutlinedButton` mixed with no emphasis logic) — resolved by HAB-188 WU2 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-7 | 2026-07-20 | 2026-07-22 | Heavy | Cross-screen UX consistency | No shared spacing/typography scale in `lib/theme/`; iOS text styling is all ad hoc `TextStyle`, no `CupertinoTheme` usage — resolved by HAB-187 WU3/WU7-WU10 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-8 | 2026-07-20 | 2026-07-22 | Heavy | Accessibility | No `Semantics`/`tooltip`/`semanticLabel` anywhere in the app; unlabeled destructive controls and sub-minimum tap targets on core flows (dashboard, pact creation) — resolved by HAB-187 WU4-WU5 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
| CHK-2026-07-20-heavy-9 | 2026-07-20 | 2026-07-23 | Heavy | Accessibility | `CupertinoColors.systemGrey` secondary text fails WCAG AA contrast across iOS screens; `DateRowTile` default color is a latent contrast trap; day-circle digit has no `FittedBox` for large text scale — resolved by HAB-187 WU4/WU6 | [CHK-2026-07-20-heavy](CHK-2026-07-20-heavy.md) |
