# Phase 3 frontend AI usage log

Record of AI sessions on `feature/frontend`. Earlier sessions are in the shared
[`docs/AI_USAGE_LOG.md`](../AI_USAGE_LOG.md).

The assignment brief states that generative AI tools may only support
brainstorming and idea generation, and that all written content, coding and
final outputs must be the student's own work. Implementation assistance and
AI-drafted assessed documentation require explicit authorization.

## Document authorship

All documents in `docs/frontend/` and the Phase 3 section of `app/README.md`
were drafted by Claude Code from the student's instructions and reviewed and
approved by the student before each commit. Figma was inspected read-only.
Artwork files are exports of the original Figma artwork (FD15), not
AI-generated images.

| Document | Drafted by | Approved by student |
|---|---|---|
| PHASE_3_PLAN.md | Claude Code | 26/11/2026 (3A), updates per checkpoint |
| PROGRESS.md | Claude Code | per checkpoint |
| DECISIONS.md | Claude Code (decisions are the student's) | per decision |
| PHASE_3B1_COMPONENT_GUIDE.md | Claude Code | 26/11/2026 |
| pending-assets/README.md (not committed) | Claude Code | — |

## Code authorship

Under the assignment brief, AI-generated code needs authorization. On
26/11/2026 the student instructed Claude Code to implement the Phase 3B.1
shared components, debug gallery, localization strings and tests. That code
is AI-authored and listed below; the student reviews it before each commit.
The student is responsible for confirming that this use is permitted by the
lecturer.

| Code | Written by | Date |
|---|---|---|
| `lib/widgets/*`, `lib/constants/app_artwork.dart`, `lib/utils/text_measure.dart`, theme token additions | Claude Code | 26/11/2026 |
| `lib/screens/common/component_gallery/`, gallery route and start-view link | Claude Code | 26/11/2026 |
| New ARB strings (English and proposed Nepali) | Claude Code | 26/11/2026 |
| `test/widgets/*`, `test/helpers/pump_sarthi.dart`, ARB parity test update | Claude Code | 26/11/2026 |
| 3F.2: L08 connected-account, unlink confirmation and result screens, `unlink` in the link service and mock, `connected_accounts.dart`, request closing when no caretaker is left, C06 re-check on return, router `authChanges`, selection drop per traveller, 15 ARB keys, comment clean-up, `test/screens/unlink_test.dart`, `test/unit_unlink_test.dart`, `test/screens/integration_link_places_test.dart` | Claude Code | 27/11/2026 |
| 3F.1: L03–L07 and T10 screens, `code_display.dart`, `account_link.dart`, `account_link_service.dart`, `mock_account_link_service.dart` (replacing the two link mocks), request mock on the shared store, profile request sections, routes, 48 ARB keys (2 removed, 2 reworded), Y02 reload fix, `test/screens/linking_test.dart`, `test/unit_account_link_test.dart`, `test/widgets/code_display_test.dart`, test fixture migration | Claude Code | 27/11/2026 |
| 3E.3: C08–C10, alert list, C17–C18, `journey_snapshot.dart`, `caretaker_alert.dart`, journey-monitor and alert services and mocks, caretaker trip reads, `link_check.dart`, `journey_update_line.dart`, `alert_labels.dart`, `caretaker_navigation.dart`, link-lost refresh, detail reload on id change, 31 ARB keys (4 removed), `test/screens/caretaker_monitoring_test.dart`, `test/unit_monitoring_test.dart` | Claude Code | 27/11/2026 |
| 3E.2: C12–C15, X01–X03, X10 and four request screens, places and request service extensions and mocks, `place_flow_data.dart`, `place_draft_validator.dart`, `place_kind_picker.dart`, `place_draft_fields.dart`, `incoming_requests.dart`, picture-card selected state, routes, 48 ARB keys (2 removed), `test/screens/caretaker_places_test.dart`, `test/unit_caretaker_places_test.dart`, trip-history test date fix | Claude Code | 27/11/2026 |
| 3E.1: caretaker dashboard (C06), tools (C07), profile (L02), `menu_row.dart`, `account_card.dart`, `linked_traveller.dart`, `linked_traveller_service.dart` and mock, `traveller_selection.dart`, session traveller choice, caretaker not-ready features, caretaker routes, 29 ARB keys (3 placeholder keys removed), `test/screens/caretaker_test.dart`, `test/widgets/menu_row_test.dart`, `test/unit_traveller_selection_test.dart` | Claude Code | 26/11/2026 |
| 3D.3: traveller profile (L01), `profile_button.dart`, header trailing slot, `linked_caretaker.dart`, `caretaker_link_service.dart` and mock, account identifier, Repeat-trip saved-place check, 11 ARB keys, `test/screens/traveller_profile_test.dart` | Claude Code | 26/11/2026 |
| 3D.2: N02, N03, Y01, Y02 screens, `trip_record.dart`, `trip_history_service.dart`, `place_request_service.dart`, their mocks, `trip_format.dart`, status-layout footer, routes, 28 ARB keys, `test/screens/traveller_requests_trips_test.dart` | Claude Code | 26/11/2026 |
| 3D.1: traveller home (D01), destination, N01 and not-ready screens, `signed_in_account.dart`, `saved_place.dart`, `places_service.dart`, `mock/mock_places_service.dart`, `place_labels.dart`, session account, traveller routes and guards, 23 ARB keys, `test/screens/traveller_home_test.dart`, `test/unit_places_test.dart` | Claude Code | 26/11/2026 |
| 3C.3: `providers/session_state.dart`, signed-in placeholder and page-not-found screens, router entry/guards, double-submit locks, Back handling on confirmations, 5 ARB keys, `test/screens/auth_navigation_test.dart`, legacy test entry-route updates | Claude Code | 26/11/2026 |
| 3C.2: registration, review, confirmation, T03, recovery screens, `status_message_layout.dart`, `inline_notice.dart`, auth service and mock extensions, `auth_flow_data.dart`, `credential_messages.dart`, role-based auth routes, 40 ARB keys, `test/screens/register_test.dart`, `password_recovery_test.dart`, `test/helpers/fake_auth_service.dart` | Claude Code | 26/11/2026 |
| 3C.1: welcome, role-choice and sign-in screens, `lib/services/auth_service.dart`, `lib/mock/mock_auth_service.dart`, `lib/models/user_role.dart`, `lib/utils/credential_validator.dart`, routes, 18 ARB keys, `test/screens/*`, `test/helpers/pump_app.dart`, `test/unit_auth_test.dart` | Claude Code | 26/11/2026 |
| 3B.2: `lib/widgets/picture_card.dart`, `picture_card_grid.dart`, `role_selection_cards.dart`, `artwork_image.dart`, gallery sections, 8 ARB keys, `test/widgets/picture_card_test.dart`, `role_selection_cards_test.dart` | Claude Code | 26/11/2026 |

## Session log

| Date | Tool | What I asked | What it gave | How I used it |
|---|---|---|---|---|
| 26/11/2026 | Claude Code | Inspect the project and report readiness for Phase 3 (read-only) | Summary of architecture, implementation status, Figma references, missing assets and blockers | Used to scope Phase 3A; no files changed |
| 26/11/2026 | Claude Code | Phase 3A: verify baseline, review Figma exports, draft frontend planning documents | Ran `pub get`, analyze, 26 tests and format check (all passed, lockfile unchanged); rendered exports to temporary images for review; drafted PHASE_3_PLAN, PROGRESS, DECISIONS, this log and an app README section | Draft for student review and editing before commit; no app code or dependencies changed |
| 26/11/2026 | Claude Code | Finalize Phase 3A with the student's approved decisions | Recorded FD7–FD10 as approved, listed open conflicts and missing illustrations by sub-phase, re-ran the verification gate (26 tests passed, analysis clean, lockfile unchanged) and created the 3A checkpoint commit | Documents keep their AI-drafted attribution and were approved by the student; no app code or dependencies changed |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Verify the Figma MCP connection; then prepare 3B by retrieving the original illustrations | Confirmed read access to frames, components, variables and typography (C11 closed: body 24 px). Exported 11 artwork components as SVG, removed only the export's canvas background, rasterised transparent 1×/2×/3× PNGs locally and checked them against Figma's renders. Placed 8 approved assets in `app/assets/images/` and held 3 in `docs/frontend/pending-assets/`. Drafted FD11–FD15 and updated the plan and progress | Figma file not modified; no app code, package or lockfile change; asset method and wording need student review |
| 26/11/2026 | Claude Code | Finalize 3B preparation: commit planning updates and confirmed assets only | Moved home, centre, market and walk to the Git-ignored pending folder (provenance unconfirmed); recorded FD15 approval and proposed FD16 (burgundy panel for white phone artwork); verified analysis, tests, lockfile and file ownership; created the checkpoint commit | Only place, bus, done and help artwork committed; no UI code or packages; 3B remains In Progress |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Phase 3B.1 shared UI components | Inspected the route button and linked-person row; wrote a component guide (specifications, localization keys, component tests, visual criteria) and proposed FD17–FD18. No Dart code, because no lecturer authorization for AI-generated code is recorded | Guidance for student-authored coding; student to review the guide and write the components |
| 26/11/2026 | Claude Code | Continue 3B.1: documentation cleanup and approved decisions | Consolidated repeated AI-use statements into this log; recorded FD17–FD19 and the "Sarthi" wordmark; no component code because lecturer authorization is not recorded | Docs only; components remain student-authored |
| 26/11/2026 | Claude Code | Implement Phase 3B.1 shared components, gallery, artwork registration, strings and tests; restore the deleted shared AI log | Wrote 8 widgets, the artwork enum with temporary icons (FD20), a debug-only gallery, 38 ARB keys and 41 tests (40 component, 1 ARB parity); format, analysis, 67 tests and debug APK passed | AI-authored code for student review; 3B stays In Progress until the device check |
| 26/11/2026 | Claude Code | Record the student's basic device report; implement Phase 3B.2 picture, destination and role cards | Recorded the gallery launch as student-reported only (detailed checks not marked passed); added 4 widgets, gallery sections, 8 ARB keys and 7 tests; format, analysis, 74 tests and debug APK passed | AI-authored code for student review; 3B stays In Progress |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Record 3B closure decisions; Phase 3C.1 welcome, role selection and sign in | Inspected S01, S02, T01, C01; recorded FD21–FD25 (FD24 later approved, FD26 added); built 3 screens with a mock-only auth boundary, 18 ARB keys and 22 tests; format, analysis, 96 tests and debug APK passed | AI-authored code for student review; 3C.2 not started |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3C.1; Phase 3C.2 registration, password recovery and error states | Committed 3C.1 (`4b18ce7`); inspected 8 frames; replaced demo controls with real equivalents (FD27); 8 screens, mock registration, 40 ARB keys, 29 tests; format, analysis, 125 tests and debug APK passed | AI-authored code for student review; 3C.3 not started |
| 26/11/2026 | Claude Code | Commit 3C.2; Phase 3C.3 navigation integration and verification | Committed 3C.2 (`d2f6b65`); Welcome as entry, in-memory session, guards, placeholders, double-submit locks; 12 new tests, legacy tests pointed at the debug route; format, analysis, 137 tests and debug APK passed | AI-authored code for student review; 3D not started |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3C.3; Phase 3D.1 traveller dashboard and destination selection | Committed 3C.3 (`c656c0b`); inspected D01; built D01, destination, N01 and not-ready screens with a per-traveller mock places service (FD30); 17 tests; format, analysis, 154 tests and debug APK passed | AI-authored code for student review; 3D.2 not started |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3D.1; Phase 3D.2 new-place requests and recent trips | Committed 3D.1 (`945c3eb`); inspected N02, N03, Y01, Y02; built 4 screens with request and trip services and mocks (FD31); 20 tests; format, analysis, 174 tests and debug APK passed | AI-authored code for student review; 3D.3 not started |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3D.2; Phase 3D.3 traveller profile and navigation | Refined Repeat and committed 3D.2 (`39058e2`); inspected L01; built the profile, header profile button and link service (FD32); 13 tests; format, analysis, 188 tests and debug APK passed; 3D marked implementation complete with artwork and device checks outstanding | AI-authored code for student review; 3E not started |
| 26/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3D.3; Phase 3E.1 caretaker dashboard, profile and traveller selection | Recorded FD32 approval and committed 3D.3 (`c0f9c13`); inspected C06, C07, L02, L08, C12; built C06, C07, L02, the menu row and a per-caretaker linked-traveller service (FD33 proposed); 32 tests; format, analysis, 220 tests and debug APK passed | AI-authored code for student review; 3E stays In Progress; 3E.2 not started |
| 27/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3E.1; Phase 3E.2 saved-place management and incoming place requests | Recorded FD33 approval and committed 3E.1 (`fc316c0`); inspected C12–C15, X01–X03, X10; built place CRUD and request screens on the shared places and request services with per-call link checks (FD34 proposed); fixed a midnight-sensitive 3D.2 test; 40 tests; format, analysis, 260 tests and debug APK passed | AI-authored code for student review; 3E stays In Progress; 3E.3 not started |
| 27/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3E.2; Phase 3E.3 journey monitoring, alerts, history and caretaker navigation | Recorded FD34 approval and committed 3E.2 (`50088f3`); inspected C08–C11, C17, C18; built journey progress, alerts and history on new journey/alert services and the existing trip service, all link-checked and empty by default (FD35 proposed); fixed stale C06 data after a lost link and detail screens reused across ids; 32 tests; format, analysis, 292 tests and debug APK passed; 3E recorded as implementation complete with C11 and C19–C22 moved to 3H pending approval | AI-authored code for student review; 3F not started |
| 27/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3E.3; fix Y02; Phase 3F.1 account linking, requests and consent | Recorded FD35 approval and committed 3E.3 (`67598fb`); fixed Y02 stale data with a regression test; verified T10 and L03–L07 frames; consolidated links into one shared service and mock; built code, request, approval, consent and result screens (FD36 proposed); 23 tests; format, analysis, 315 tests and debug APK passed | AI-authored code for student review; 3F stays In Progress; 3F.2 not started |
| 27/11/2026 | Claude Code (Figma MCP, read-only) | Commit 3F.1; Phase 3F.2 connected accounts, unlinking and cross-module integration | Recorded FD36 approval and committed 3F.1 (`deeb79b`); inspected L01, L02, L08 and the sharing frames; built connected-account and unlink screens on the shared link store (FD37 proposed); fixed a router refresh that could reopen a closing screen; 13-step integration test with registered mock accounts; 19 tests; format, analysis, 334 tests and debug APK passed; 3F recorded as implementation complete with FD37 pending approval | AI-authored code for student review; 3G not started |
