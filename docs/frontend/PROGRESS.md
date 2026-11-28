# Phase 3 frontend progress

> Authorship and AI assistance: see [AI_USAGE_LOG.md](AI_USAGE_LOG.md).
> Only verified work is marked Completed.

Branch `feature/frontend` · worktree `/Users/harshitthakur/Desktop/sarthi-frontend`.
The plan is in [PHASE_3_PLAN.md](PHASE_3_PLAN.md).

| Sub-phase | Description | Status |
|---|---|---|
| 3A | Frontend preparation and baseline verification | Completed (26/11/2026) |
| 3B | Shared UI components | Implementation complete (26/11/2026) — manual accessibility and visual checks outstanding (see below) |
| 3C | Onboarding and authentication interfaces | Implementation complete (26/11/2026) — device milestone 2 not yet performed |
| 3D | Traveller module | Implementation complete (26/11/2026) — artwork and phone spot-check outstanding (see 3D.3) |
| 3E | Caretaker module | Implementation complete (27/11/2026) — C11 call screen and C19–C22 settings/SMS moved to 3H (FD35 approved); device milestone 3, Nepali review and backend dependencies outstanding (see 3E.3) |
| 3F | Account linking and consent | Implementation complete (27/11/2026) — FD37 approved; phone check of linking/unlinking, Nepali review and backend linking API outstanding (see 3F.2) |
| 3G | Routes and journey navigation | Implementation complete (27/11/2026) — FD40 approved; device milestone 4, Nepali review and verified route data outstanding (see 3G.3) |
| 3H | Safety, settings and accessibility | Implementation complete (27/11/2026) — 3H.1 HELP and assistance; 3H.2 text-to-speech and calling; 3H.3 settings and preferences (FD43 approved). Outstanding: phone checks (help, settings, TalkBack, largest font, native speech and dialler) and backend dependencies (SMS and remote notification delivery, server-side preferences) |
| 3I | Final frontend verification | In Progress — 3I.2C.1 authentication integration completed and verified 28/11/2026: real backend registration/sign-in/me/refresh/logout, secure restoration, no backend-mode mock fallback, prototype preserved. Broader services and physical-device/human accessibility checks remain pending. |

## Built screens

| ID | Figma node | Implementation | Since |
|---|---|---|---|
| S01 | `1:160` | `screens/onboarding/welcome/` (visible Start button, FD24 approved) | 3C.1 |
| S02 | `1:208` | `screens/onboarding/role_choice/` | 3C.1 |
| T01 | `1:256` | `screens/authentication/sign_in/` (traveller role) | 3C.1 |
| C01 | `1:1952` | `screens/authentication/sign_in/` (caretaker role) | 3C.1 |
| T03 | `1:333` | `screens/authentication/sign_in_failed/` (both roles) | 3C.2 |
| T04 | `1:370` | `screens/authentication/register/` (traveller; real form, FD23) | 3C.2 |
| C02 | `1:1992` | `screens/authentication/register/` (caretaker; "Caretaker account") | 3C.2 |
| T05 | `1:407` | `screens/authentication/register_review/` | 3C.2 |
| T06 | `1:441` | `screens/authentication/forgot_password/` | 3C.2 |
| T07 | `1:478` | `screens/authentication/reset_code/` (T08 `1:517` replaced by inline note) | 3C.2 |
| T09 | `1:553` | `screens/authentication/new_password/` | 3C.2 |
| — | no frame | `registered/` and `password_changed/` confirmations (status layout, FD21) | 3C.2 |

| D01 | `1:627` | `screens/traveller/home/` (replaces the traveller placeholder) | 3D.1 |
| N01 | `1:686` | `screens/traveller/new_place/` | 3D.1 |
| — | no frame | `common/not_ready/` — honest "not ready yet" (removed in 3H.3 when Settings was built) | 3D.1–3H.3 |
| N02 | `1:725` | `screens/traveller/place_request/` (with no-caretaker and pending states) | 3D.2 |
| N03 | `1:763` | `screens/traveller/place_request_sent/` | 3D.2 |
| Y01 | `1:1533` | `screens/traveller/trip_history/` | 3D.2 |
| Y02 | `1:1569` | `screens/traveller/trip_detail/` | 3D.2 |
| L01 | `76:2636` | `screens/traveller/profile/` (standard header; FD32) | 3D.3 |
| C06 | `1:2140` | `screens/caretaker/dashboard/` (replaces the caretaker placeholder; chooser, empty, loading, failure states; FD33) | 3E.1 |
| C07 | `1:2184` | `screens/caretaker/tools/` (menu rows; "Caretaker tools") | 3E.1 |
| L02 | `76:2655` | `screens/caretaker/profile/` (standard header; FD33; rows open L08 since 3F.2) | 3E.1 |
| — | `77:2691` (L08) | 3E.1: folded into C06 (FD33); superseded by the L08 screen below (3F.2) | 3E.1 |
| C12 | `1:2367` | `screens/caretaker/saved_places/` (C16 `1:2552` is the same list after a save) | 3E.2 |
| C13 | `1:2406` | `screens/caretaker/add_place/` (real form, no sample fill; FD34) | 3E.2 |
| C14 | `1:2443` | `screens/caretaker/check_place/` | 3E.2 |
| C15 | `1:2516` | `screens/caretaker/place_saved/` | 3E.2 |
| X01 | `1:3981` | `screens/caretaker/edit_place/` (one layout for X01/X04/X07) | 3E.2 |
| X02 | `1:4020` | `screens/caretaker/remove_place/` (one layout for X02/X05/X08) | 3E.2 |
| X03, X10 | `1:4057`, `1:4317` | `screens/caretaker/place_changed/` (removed / updated; X06/X09 same layout) | 3E.2 |
| — | no frame | `caretaker/place_requests/`, `place_request_detail/`, `close_request/`, `request_closed/` (FD34) | 3E.2 |
| C08 | `1:2221` | `screens/caretaker/journey_progress/` (snapshot with update time and stale notice; FD35) | 3E.3 |
| C09 | `1:2255` | `screens/caretaker/alert_detail/` ("Mark as seen") | 3E.3 |
| C10 | `1:2294` | `screens/caretaker/alert_seen/` (no claim the traveller was told; FD35) | 3E.3 |
| — | no frame | `caretaker/alerts/` — alert list (C06 Alerts) | 3E.3 |
| C17 | `1:2591` | `screens/caretaker/journey_history/` | 3E.3 |
| C18 | `1:2625` | `screens/caretaker/journey_trip/` | 3E.3 |
| L03 | `76:2674` | `screens/traveller/link_code/` (code display; no share or demo code; FD36) | 3F.1 |
| L04 | `76:2688` | `screens/caretaker/enter_code/` | 3F.1 |
| L05 | `76:2700` | `screens/caretaker/link_sent/` (C04 `1:2067` covered by the waiting row on L02) | 3F.1 |
| L06 | `76:2708` | `screens/traveller/link_approve/` | 3F.1 |
| T10 | `1:589` | `screens/traveller/share_consent/` (what is shared, before approval) | 3F.1 |
| L07 | `76:2720` | `screens/traveller/link_result/` (also "Request declined"; C05 `1:2105` covered by "Not approved" on L02) | 3F.1 |
| J01 | `1:799` | `screens/traveller/route_choice/` (replaces the 3D.1 destination screen) | 3G.1 |
| J02 | `1:839` | `screens/traveller/route_overview/` (also R01 `1:3679`, R05 `1:3810`) | 3G.1 |
| J03–J06 | `1:873`, `1:924`, `1:964`, `1:1004` | `screens/traveller/journey_step/` — one step screen for every step kind (also R02–R04, R06–R07) | 3G.2 |
| J07 | `1:1077` | `screens/traveller/journey_step/` (arrival view) | 3G.2 |
| — | no frame | `traveller/practice_intro/` — practice mode entry (FD39) | 3G.2 |
| B01 | `1:1459` | `screens/traveller/journey_step/` (paused view "Take a break") | 3G.3 |
| B02 | `1:1496` | `screens/traveller/journey_end/` ("End this trip?", also before sign-out) | 3G.3 |
| P01, P02 | `1:1151`, `1:1190` | `screens/traveller/journey_step/` (delayed and waiting views) | 3G.3 |
| H02 | `1:1269` | `screens/traveller/help/` (opened by HELP on traveller screens) | 3H.1 |
| H01 | `1:1230` | `screens/traveller/assist/` — one assistance screen: lost, missed stop, cannot find it, ask for help | 3H.1 |
| H06 | `1:1421` | `screens/traveller/help_sent/` | 3H.1 |
| H03 / C11 | `1:1309`, `1:2332` | `screens/common/call/` — real dialler hand-off for both roles (H04 `1:1348`, H05 `1:1384` not shown; FD42) | 3H.2 |
| — | no frame | `traveller/call_choice/` — choose a caretaker when several are linked | 3H.2 |
| E09 | `1:1920` | not a screen: Listen speaks directly (FD42) | 3H.2 |
| E04–E06 | `1:1720`, `1:1760`, `1:1796` | `screens/traveller/journey_sharing/` (on/off status line; FD40) | 3G.3 |
| E01 | `1:1605` | `screens/traveller/settings/` — Language, Text size, Journey sharing, Trusted caretakers, Sign out | 3H.3 |
| E02 | `1:1644` | `screens/common/text_size/` — Standard / Large text, both roles | 3H.3 |
| E03 | `1:1680` | `screens/traveller/trusted_caretakers/` — real links, Call, Sharing settings | 3H.3 |
| E07 | `1:1832` | `screens/common/sign_out/` — "Sign out?" for both roles (B02 during a trip) | 3H.3 |
| E08 | `1:1869` | `screens/common/settings_language/` — English / नेपाली, both roles | 3H.3 |
| — | from E04–E06 | `traveller/sharing_settings/` — default sharing for new trips (FD43) | 3H.3 |
| C19 | `1:2661` | `screens/caretaker/settings/` — Language, Text size, SMS updates, Linked travellers, Sign out | 3H.3 |
| C20–C22 | `1:2698`, `1:2737`, `1:2773` | `screens/caretaker/sms_settings/` — one screen; stored preference only, nothing sent (FD43) | 3H.3 |
| L08 | `77:2691` | `screens/common/connected_account/` — connected account for both roles (from L01/L02 rows; FD37) | 3F.2 |
| — | no frame | `common/unlink_confirm/` (X02 layout) and `common/unlinked/` (status layout) | 3F.2 |
| — | no frame | `common/page_not_found/` — unknown links | 3C.3 |

Built means implemented and covered by automated tests; device checks are
tracked separately. Since 3C.3 the app opens on Welcome (S01); the Phase 1C
foundation and navigation-check views are debug-only.

## 3A record (26/11/2026)

**Environment**
- Directory `/Users/harshitthakur/Desktop/sarthi-frontend`, branch
  `feature/frontend`, clean working tree at the start.
- Branch base `7781501`. `main` has one newer database-only commit (`ae6bd2c`);
  no app files differ.
- Flutter 3.47.0 (channel reported as `[user-branch]`).

**Baseline gate**
- `flutter pub get`: resolved. `pubspec.lock` SHA-1 is unchanged
  (`3c2a0668…`). 12 newer incompatible versions are reported, which is
  expected (decision D8).
- `flutter analyze`: no issues found.
- `flutter test`: all 26 tests passed.
- `dart format --set-exit-if-changed lib test tool`: 28 files, 0 changed.
- No app source, dependency, backend, database or shared documentation file
  was changed.

**Design review:** the local PDF/SVG exports were rendered to temporary images
outside the repository for read-only inspection. Asset inventory, frame-to-layout
map and conflicts C1–C12 are in [PHASE_3_PLAN.md](PHASE_3_PLAN.md#design-baseline-from-3a-review).

**Approval and final verification**
- The student approved the plan and decisions FD1–FD10, including reusable
  layouts (FD7), a separate mock-data directory (FD8), password-based
  authentication (FD9) and equivalent English/Nepali layouts (FD10).
- Final gate re-run: lockfile unchanged, format clean, analysis clean, all 26
  tests passed. App code, dependencies, backend, database and shared
  documentation are unchanged; no private exports or credentials are tracked.
- Recorded in the checkpoint commit
  `docs: establish Phase 3 frontend development plan and baseline`.

**Carried forward:** unresolved design conflicts and missing illustrations are
listed by sub-phase under
[Pending requirements](PHASE_3_PLAN.md#pending-requirements-by-sub-phase).
Illustration export is required before 3B.

## 3B preparation record (26/11/2026)

**Figma MCP verification:** read-only access to file `P28J8SqayXLxend6sMRFpS`
confirmed: 117 frames, 20 components, colour variables matching
`app_colors.dart`, typography and dimensions per layer. Nothing in Figma was
modified.

**Design findings:** body text is 24 px (C11 closed); headings 30 px; T01
supporting text 17–19 px; step labels are regular ink in Figma; the header is
specified in FD14. The "empty" panels (C9) contain white phone artwork.
Decisions FD11–FD15 approved; FD16 proposed.

**Assets tracked in the app:** place, bus, done (star) and help (warning) as
1×/2×/3× transparent PNGs in `app/assets/images/` (12 files). The existing
logo is unchanged.

**Held separately** in the Git-ignored `docs/frontend/pending-assets/` (not
bundled, not committed): home, centre, market and walk (provenance
unconfirmed), person and caregiver (licence unconfirmed), and phone (white
artwork; burgundy panel proposed in FD16).

**Verification:** every file passed PNG integrity checks, is RGBA with a
transparent background, and has the exact 140/280/420 px size. Each matched
Figma's own render of the 140 dp instance (mean difference ≤ 1.1 of 255). No
temporary Figma URL appears in the repository. `pubspec.yaml` and
`pubspec.lock` are unchanged. Analysis and tests are recorded in the AI usage
log entry for this session.

**Not started:** shared UI components and asset registration in `pubspec.yaml`.

## 3B.1 record (26/11/2026)

**Delivered:** [component guide](PHASE_3B1_COMPONENT_GUIDE.md) for the screen
layout, brand header and language switch, five button variants and the
Listen/HELP row, labelled field with password visibility, illustration
panel, step indicator and linked-person row. It covers Figma values
(route button `1:152` and linked-person row `76:2633` inspected read-only),
behaviour, localization keys, component tests and visual criteria V1–V9.

**Not delivered:** Dart code; the components are student-authored from the
guide.

**Checks:** branch `feature/frontend`, clean tree before the change; format
clean, analysis clean, all 26 tests passed, `pubspec.lock` unchanged. No app
file was modified.

**Decided (26/11/2026):** FD17 and FD18 approved; header wordmark "Sarthi";
debug-only component gallery approved (FD19).

## 3B.1 implementation record (26/11/2026)

**Housekeeping:** the accidentally deleted shared `docs/AI_USAGE_LOG.md` was
restored from Git (no content change).

**Components** (`app/lib/widgets/`): `SarthiScreenLayout`, `BrandHeader`
(language pill moves to its own line when it cannot fit, FD18),
`SarthiButton` (primary, secondary, route with detail line, listen, help; icon
on every button, FD17), `ListenHelpRow` (stacks when labels cannot fit),
`LabelledTextField` (Show/Hide password, error with icon),
`IllustrationPanel` (takes an `AppArtwork` value, never a path),
`StepIndicator` (locale digits, e.g. "चरण २ / ४"), `LinkedPersonRow`.
Support: `lib/constants/app_artwork.dart` (FD20), `lib/utils/text_measure.dart`,
new theme tokens (section gap, pill radius, wordmark, pill, step-label and
person-name styles).

**Gallery:** `lib/screens/common/component_gallery/` at `/debug/components`,
registered and linked from the start view only when `kDebugMode` is true
(FD19).

**Assets and strings:** place, bus, done and help registered in
`pubspec.yaml`. 38 new keys in both ARBs (component, artwork and gallery
strings); Nepali wording still needs a native-speaker check.

**Tests:** 40 new tests in `test/widgets/` with a shared helper
(`test/helpers/pump_sarthi.dart`). Component tests load the bundled Inter and
Noto fonts (`test/widgets/flutter_test_config.dart`) so the responsive checks
use real text widths. They cover colours, 68 dp heights, icons, taps,
semantics labels, both locales, 320 dp at 2× text, asset loading and the
Flutter tap-target, label and contrast guidelines. One existing test
(`localization_test.dart`) compared the ARB keys with a fixed list of
temporary-view keys; it now checks those keys are present and a new test
checks that English and Nepali have exactly the same non-empty keys.

**Gate:** `dart format` clean (50 files), `flutter analyze` no issues,
`flutter test` 67/67 passed, `flutter build apk --debug` succeeded,
`pubspec.lock` unchanged, no package added.

**Open:** remaining 3B plan components (picture card, list/menu row, code
display, confirmation layout); device milestone 1 (V1–V9 on the Realme phone, both languages,
largest font, TalkBack); Nepali string review; FD16 phone panel; licences for
the held artwork.

## 3B device report (26/11/2026, student-reported)

The student launched the debug component gallery on their physical Android
phone and reported that it appears to work correctly. This is recorded as a
basic launch check only. The detailed checks V1–V9, the largest system font,
TalkBack and the Nepali glyph review were not reported and are **not**
marked as passed.

## 3B.2 record (26/11/2026)

**Components** (`app/lib/widgets/`): `PictureCard` (white card, large picture,
label; one button named by its label, picture decorative), `PictureCardGrid`
(two equal cards per row as in Figma; one per row when a label's longest word
would not fit, so words are never split) and `RoleSelectionCards`
(Traveller/Caretaker for S02). Destination cards for D01 are `PictureCard`s
whose labels come from data, plus the fixed "New place" card.
`ArtworkImage` was extracted from `IllustrationPanel` so both draw artwork and
temporary icons the same way (FD20); the panel's behaviour is unchanged.

**Values:** 184 × 180 card from `docs/design/design-system.md`; radius 18,
1 dp line border, 12 dp padding and bold 24 label from existing tokens;
96 dp picture (new tokens `pictureCardMinHeight`, `pictureCardArtwork`).
Figma was not re-inspected; exact picture size and label colour are to be
compared with frames S02/D01 during the V1 device check.

**Gallery and strings:** role and destination sections added. 8 new keys in
both ARBs (role and New place labels, gallery samples).

**Tests:** 7 new (picture card, grid layout at 440 dp and at 320 dp/2× in both
languages, role cards) and one gallery test extended to tap a role card.

**Gate:** format clean (56 files), analysis clean, 74/74 tests passed, debug
APK built, `pubspec.yaml`/`pubspec.lock` unchanged, no package added.

## 3B closure (26/11/2026)

The student approved recording 3B as **implementation complete**. Moved out of
3B (FD21): list/menu row → 3E, code display → 3F, confirmation layout → first
screen that needs it. Still outstanding and **not** passed: device milestone 1
detailed checks (V1–V9, largest font, TalkBack, Devanagari), native-speaker
Nepali review, artwork licences (temporary icons meanwhile), FD16 (deferred
until the phone artwork is needed).

## Remaining 3B acceptance items (superseded by the closure above)

1. Plan components not yet built: list/menu row, code display and
   confirmation layout (could instead move to 3E/3F, which first use them;
   student decision).
2. Device milestone 1: V1–V9, largest system font, TalkBack, Devanagari
   rendering, including the new picture cards.
3. Native-speaker check of the Nepali strings.
4. Source and licence of the Traveller and Caretaker artwork, and provenance
   of home, centre, market and walk (temporary icons until then).
5. FD16 burgundy panel for the phone artwork, if that artwork is used.

## Physical-device milestones

| After | Status |
|---|---|
| 3B | Partial — gallery launch reported by the student (26/11/2026); V1–V9, largest font and TalkBack not yet checked (tracked as outstanding) |
| 3C | Pending — walkthrough checklist in `app/README.md` |
| 3E | Pending |
| 3G | Pending |
| 3I | Pending |

The four Phase 1C device checks deferred to Phase 1F remain open. They are
tracked in the root README and are not repeated here.

## 3C.1 record (26/11/2026) — welcome, role selection and sign in

**Figma inspected (read-only):** S01 `1:160`, S02 `1:208`, T01 `1:256`,
C01 `1:1952`. T01 and C01 differ only in the title, so one `SignInScreen`
takes a `UserRole`. S02 confirmed the picture card values (1.5 dp border,
12 dp gap, 88 dp picture, ink label), so `PictureCard` was aligned (96 → 88 dp).

**Screens and navigation:** `/welcome` (S01) → Start → `/choose-role` (S02).
Traveller card or "I am travelling" → `/auth/traveller/sign-in`; Caretaker
card or "I am a caretaker" → `/auth/caretaker/sign-in`. Back on S02 returns to
S01; "Back to role selection" returns to S02 (falls back to `go` when opened
directly). Listen and HELP are shown but disabled until 3H. The foundation
view stays the start route; a debug-only "Welcome screen" button opens S01
until 3C.3.

**Authentication boundary (FD25):** screens use `AuthService`
(`lib/services/auth_service.dart`). The app currently provides
`MockAuthService` from `lib/mock/`: in-memory, no built-in or sample
accounts, nothing sent or stored, so every sign-in is rejected until 3C.2's
mock registration adds a session account. No API endpoint is assumed. On a
successful mock sign-in the app returns to the foundation view, because D01
and C06 do not exist yet. No token is stored.

**Validation and states:** empty or malformed email/mobile, empty password,
details not recognised, and service unavailable — each a friendly message
with an icon, announced as a live region. Password masked with Show/Hide.

**Deliberately not shown yet:** "Register / Create account" on T01/C01 (added
with the registration screen in 3C.2 so there is no dead end). T01 has no
"Forgot password?" link in Figma (only the excluded T02 demo has one); the
recovery entry point is a 3C.2 decision.

**Tests:** 22 new — screen flows, validation, rejection, role separation,
unavailable service, both languages, 320 dp at 2× for all four screens,
accessibility guidelines, validator and mock unit tests.

**Gate:** format clean (68 files), analysis clean, 96/96 tests passed, debug
APK built, `pubspec.yaml`/`pubspec.lock` unchanged, no package added.

## 3C.2 record (26/11/2026) — registration, password recovery and error states

**Checkpoint before this:** 3C.1 committed as `4b18ce7`; FD24 approved and
FD26 recorded.

**Figma inspected (read-only):** T03 `1:333`, T04 `1:370`, T05 `1:407`,
T06 `1:441`, T07 `1:478`, T08 `1:517`, T09 `1:553`, C02 `1:1992`. These frames
are demonstrations: T04 has no fields ("Tap to fill sample details"), T05/C02
show sample people (Anish, Mum), T06–T08 use "Send demo code" and the fixed
code 2468, and C02's "Create and link" is linking. Under FD23 the layouts,
titles, artwork and action order are kept and the demo controls are replaced
by real equivalents (FD27).

**Navigation:**
- Sign in → **Create account** → T04/C02 form → Continue → T05 review →
  Create account → "Your account is ready" → Sign in (stack replaced, so Back
  cannot resubmit). T05 **Edit details** returns to the filled form.
- Sign in → **Forgot password?** (below the password field, FD26) → T06 →
  Send reset code → T07 (only after the service accepts) → Continue → T09 →
  Continue → "Password changed" → Sign in.
- Wrong details on sign in → T03 → **Try again** (back to sign in, password
  cleared) or **Forgot password?** (T06, replacing T03).
- Routes are `/auth/<role>/<step>`. Steps that need earlier data (T05, T07,
  T09) restart their flow when opened directly.

**Mock behaviour (FD25):** registration stores the account in memory for the
current app session only; signing in with it then works. Duplicates (same
role and email/mobile, ignoring case, spaces and dashes) are refused. The
mock cannot send messages, so every recovery step returns "not available"
and the app says "No code was sent." T07/T09 and the success path are
verified with a scripted test service only. No real personal data, no
persisted passwords, no fixed codes, no endpoints.

**States:** missing name/identifier/password/code, malformed identifier,
password under 8 characters (FD27), duplicate account, registration
unavailable, wrong or expired code, recovery unavailable, new code requested
(only after the service accepts).

**Tests:** 29 new (125 total): full mock register → sign-in loop, edit
details, duplicates, validation, unavailable states in Nepali, recovery
success and failure paths with a scripted service, T03 behaviour, direct-link
restarts, 320 dp at 2× in both languages, accessibility guidelines, unit
tests. Two 3C.1 sign-in tests were updated because rejection now opens T03.

**Gate:** format clean (83 files), analysis clean, 125/125 tests passed, debug
APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to `app/`
and `docs/frontend/`.

**Open for 3C:** 3C.3 navigation integration (Welcome as entry point);
"Ask caretaker for help" on T03 waits for the 3H HELP flow; T10 sharing
consent belongs to 3F; recovery cannot work on a device until the backend
provides it; Nepali review of the new strings.

## 3C.3 record (26/11/2026) — navigation integration and verification

**Checkpoint before this:** 3C.2 committed as `d2f6b65`; FD27 approved and
FD28 recorded.

**Entry point:** `/` redirects to Welcome, or to the signed-in role's home.
The Phase 1C foundation and navigation-check views moved to `/debug/...` and,
like the component gallery, are registered only in debug builds. Welcome
shows a debug-only "Component gallery" link. Unknown links show "Page
unavailable" with a Home button.

**Session and guards (FD29):** `SessionState` holds the signed-in role in
memory only (no token, nothing written to the device). The router refreshes
on it and enforces: each role's placeholder home needs that role signed in;
a signed-in person opening Welcome, role choice or any account screen is sent
to their home; T03 and the two confirmation screens need to be reached
through their flow; review, code and new-password steps need data from the
previous step; an unknown role goes to role choice.

**Post-login placeholders:** `/traveller/home` and `/caretaker/home` say
plainly that the home screen is not ready yet and offer Sign out, which
clears the session and returns to that role's sign in.

**Back behaviour:** system Back follows the visible stack through every
flow; from the confirmation screens it goes to sign in; from a signed-in home
it does not return to sign in.

**Duplicate submissions:** each form ignores further taps from submission
until the next screen has opened (verified with double taps; this also fixed
a possible duplicate T03 screen).

**Legacy tests:** the Phase 1C tests now open the debug foundation route
explicitly; the unknown-link test expects Home to lead to Welcome. 3C tests
that ended on the foundation view now expect the role placeholder.

**Tests:** 12 new (137 total): launch on Welcome, system Back through
registration, recovery, T03 and confirmations, role guards and sign-out for
both roles, stale links, unknown links, double taps, a sweep of every
`/auth/<role>/<step>` route, and a scan of user-facing strings for demo
wording, "Caregiver" and fixed codes.

**Gate:** format clean, analysis clean, 137/137 tests passed, debug APK
built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to `app/` and
`docs/frontend/`. Not verified: a release build (debug-only routes are
excluded with `kDebugMode`, which tests cannot switch off).

**Open:** device milestone 2 (manual walkthrough), Nepali review, artwork
licences, the backend items listed in FD29.

## 3D.1 record (26/11/2026) — traveller dashboard and destination selection

**Checkpoint before this:** 3C.3 committed as `c656c0b`.

**Figma inspected (read-only):** D01 `1:627` (and its row: N01 `1:686`,
N02 `1:725`, N03 `1:763`, J01 `1:799`). D01: 2 × 2 picture cards (Home,
Work / Centre, Market, New place), Recent trips (primary), Settings; the
header shows a 56 dp profile icon (`76:2730`) instead of the language pill.

**Dashboard (D01):** title "Where are you going?", a greeting with the
signed-in traveller's name (FD30), the traveller's saved places as picture
cards (88 dp pictures, temporary icons for home, centre and market; the
original map pin for New place), loading, failure-with-retry and no-places
states. Recent trips and Settings open honest "not ready yet" screens (3D.2,
3H). A temporary Sign out stays on D01 until Settings exists.

**Destination selection:** tapping a saved place opens "Going to <place>"
with its picture and "Route choices are not ready yet" (J01 arrives in 3G).
A place id that is not one of the signed-in traveller's places shows "Place
not found" and never another traveller's place.

**New place (N01):** place picture, "Your caretaker can help save a familiar
place.", "Ask your caretaker to add a place" → not-ready (needs linking, 3F),
Back. Figma's sample "Library" button is not used (FD23).

**Models and mock boundary:** `SignedInAccount` (id, role, name) now comes
back from sign-in and is held in the in-memory session. `SavedPlace` (id,
kind, optional name; no address, coordinates or route data) and
`PlacesService` (`savedPlaces(travellerId)`). `MockPlacesService`
(`lib/mock/`) keeps places per traveller id and, for this session only,
gives a traveller without places the three sample kinds (no names,
localized labels). No API endpoints, coordinates or journey data.

**Guards:** everything under `/traveller/` needs a signed-in traveller and
everything under `/caretaker/` a caretaker; unknown not-ready links return
to D01. The caretaker placeholder is unchanged.

**Tests:** 17 new (154 total): D01 content and layout, per-traveller place
scoping, another traveller's place id, empty and failure/retry states,
selection and Back, N01 and not-ready screens, sign-out guarding all
traveller routes, caretaker blocked, Nepali labels, 320 dp at 2× in both
languages, unit tests for the mock places, labels and returned account.
The retry test found a `setState` returning a Future, now fixed. Two
earlier tests now expect D01 instead of the traveller placeholder; the
registration test also checks the greeting shows the registered name.

**Gate:** format clean (98 files), analysis clean, 154/154 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`.

## 3D.2 record (26/11/2026) — new-place requests and recent trips

**Checkpoint before this:** 3D.1 committed as `945c3eb`; FD30 approved.

**Figma inspected (read-only):** N02 `1:725`, N03 `1:763`, Y01 `1:1533`,
Y02 `1:1569`. "Mum", "Kalanki → Ratnapark", the times and "Sample journey"
are sample content and are not used.

**New-place request (N01 → N02 → N03):** `PlaceRequestService.status`
returns no caretaker linked, ready to ask (caretaker name), or pending.
N02 shows "Ask <name> for a place" / "Send a request to <name>." with Send
request and Cancel; "No caretaker linked" (linking in 3F) with only Back; or
"Request already sent" with Back. N03 "Request sent" — "<name> can now see
your request to add a place." — opens only with the service's
`PlaceRequestSent` confirmation (a direct link returns to N02); it replaces
N02, and Back or "Back home" go to D01. A failed send says it could not be
sent; double taps while sending are ignored.

**Recent trips (D01 → Y01 → Y02):** Y01 lists the signed-in traveller's
trips newest first as rows ("From → To", "Today · Arrived"), with loading,
failure-with-retry and empty states. "Repeat <place> trip" (only when the
last trip went to a saved place) opens that destination, which still says
routes are not ready; "View last trip" and each row open Y02. Y02 shows
"Trip completed" with the star, or "Trip ended" without it, the places and
times; Back is the main action as in Figma. Another traveller's trip id
shows "Trip not found".

**Models and mocks:** `TripRecord` (places' names, times, outcome, optional
saved-place id — no route or coordinates), `TripHistoryService`,
`PlaceRequestService` with sealed status/result types. `MockTripHistoryService`
is empty by default (no journeys until 3G; no invented trips).
`MockPlaceRequestService` has no linked caretaker by default (linking is 3F),
so on a device N02 shows "No caretaker linked"; tests pass linked caretakers
and trips per traveller id. Pending requests live in memory for the session;
nothing is delivered to a person or server.

**Tests:** 20 new (174 total): request success, pending, per-traveller
scoping, failure with an in-flight double tap, unconfirmed N03 link, Nepali
name, trip list order and scoping, Y02 for both outcomes, repeat, another
traveller's trip, empty, failure/retry, Nepali digits, 320 dp at 2× in both
languages, signed-out guard. Two 3D.1 tests now expect N02 and Y01 instead of
"not ready" screens.

**After approval:** Repeat now also checks that the destination is still one
of the traveller's saved places (FD31), with one more test.

**Gate:** format clean (109 files), analysis clean, 175/175 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; caretaker placeholder and authentication
unchanged.

## 3D.3 record (26/11/2026) — traveller profile, navigation and verification

**Checkpoint before this:** 3D.2 committed as `39058e2`, after FD31 approval
and one refinement (Repeat only while the destination is still saved).

**Figma inspected (read-only):** L01 "Traveller account" `76:2636`
(and the D01 profile icon `76:2730`).

**Profile (L01):** "My profile", an account card with "<name> • Traveller"
(or "Traveller" when no name) and the email or partly hidden mobile the
traveller signed in with — never a password, token or internal id — then
"Linked caretakers" from `CaretakerLinkService` (empty by default, with
loading and failure/retry), Link a caretaker (not ready, 3F), Settings (not
ready, 3H), Sign out (moved here from D01) and Back to home. Figma's sample
rows (Mum, Aunt) and the "Account details and preferences" caption are not
used.

**Header (C3 for D01/L01, FD32):** D01 keeps the language pill and adds a
56 dp round profile button after it, as in Figma. When the header cannot
fit on one line, the pill and the profile button share the second line. L01
uses the standard header with Listen and HELP.

**Workflow now:** Welcome → role → sign in → D01 (greeting, saved places,
New place, Recent trips, Settings, profile) → destination / N01 → N02 → N03 /
Y01 → Y02 / L01 → Sign out. All traveller routes need a signed-in
traveller; data is scoped to that traveller's id.

**Temporary screens:** the traveller signed-in placeholder was replaced in
3D.1. Remaining by design: the caretaker placeholder (until C06, 3E), the
destination screen (until J01, 3G), and "not ready" for Settings (3H) and
linking (3F).

**Tests:** 13 new (188 total): header layout at 440 dp and 320 dp/2× in both
languages, profile content, password and id never shown, masked mobile, no
invented caretakers, per-traveller links, failure/retry, not-ready actions,
Back, sign-out from the profile, caretaker blocked, Nepali text, and a full
workflow from Welcome to sign-out. Four earlier tests now sign out through
the profile.

**Gate:** format clean (115 files), analysis clean, 188/188 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; caretaker module and authentication unchanged.

**3D acceptance review:** scope D01 (with profile entry), N01–N03, Y01–Y02
done, plus L01; few choices per screen (L01 has four actions: Figma's three
plus Sign out); empty states approved (FD30, FD31); names from data (C12);
automated tests for every screen, navigation, empty data, both locales and
2× text. **Outstanding (not passed):** original home/centre/market and
person artwork still temporary icons (FD20), so C2 (same building for
Work/Centre and Library) cannot be checked yet; phone spot-check of the new
header and screens; Nepali review.

**Backend dependencies for 3D:** saved places, trip history, place requests
and caretaker links need real APIs; the account identifier and name come
from the real sign-in response.

## 3E.1 record (26/11/2026) — caretaker dashboard, profile and traveller selection

**Checkpoint before this:** 3D.3 committed as `c0f9c13`; FD32 approved.
3D stays "Implementation complete" with artwork, phone spot-check, Nepali
review and backend dependencies tracked separately (see 3D.3).

**Figma inspected (read-only):** C06 "Anish's journey" `1:2140` (with the
caretaker profile icon `76:2733`), C07 "Caregiver tools" `1:2184`, L02
"Caretaker account" `76:2655`, L08 "Maya sample" `77:2691`, and C12 `1:2367`
to see how Figma draws lists (stacked buttons).

**C06 dashboard:** loads the signed-in caretaker's linked travellers through
`LinkedTravellerService` (mock empty by default; test fixtures only).
- None: "Your travellers", "No travellers are linked yet…", Link a
  traveller (not ready, 3F).
- One: chosen automatically; "<name>'s journey", a traveller picture and
  "No journey information yet…" instead of Figma's sample microbus update.
- Several: "Choose a traveller" with one row per traveller; after choosing,
  "Choose another traveller" goes back to the list.
- Loading is announced; failure shows a notice and Try again.
- Actions: View progress, Alerts (no "1 new" count), Saved places (all not
  ready, 3E.2+), More → C07. Header: language pill plus profile button.

**C07 tools:** "Caretaker tools" (FD22) for the chosen traveller, built from
the new `MenuRow` list row (deferred from 3B, FD21): Call <name>, Journey
history, Place requests, Settings — each an honest not-ready screen — and
Back. The router opens C07 only while a linked traveller is chosen.

**L02 profile:** shared `AccountCard` (name • Caretaker, email or masked
mobile; never password or id), "Linked travellers" with "Supporting now •
Linked" on the chosen one; tapping a row chooses that traveller and returns
to C06. Link a traveller (3F), Settings (3H), Sign out, Back to journey.
L01 now uses the same `AccountCard` (no visible change).

**Scoping:** the chosen traveller lives in `SessionState` in memory, can
only be set from the caretaker's own list (`loadLinkedTravellers`), is
dropped when no longer linked, and is cleared on sign-in and sign-out.
Travellers cannot open caretaker routes. The temporary signed-in
placeholder and its three strings were removed.

**Tests:** 32 new (220 total): C06 empty/one/several/loading/failure,
not-ready entry points, C07 rows and guard, L02 account, masking, choosing,
empty and retry, sign-out, per-caretaker scoping, choice not carried to the
next account, traveller blocked, 320 dp/2× in both languages, Nepali text,
a full caretaker workflow, `MenuRow` widget tests and selection unit tests.
Two earlier tests now expect C06 instead of the placeholder; the caretaker
sign-out test goes through the profile.

**Gate:** format clean (125 files), analysis clean, 220/220 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`. The traveller module is unchanged apart from
L01 using the shared account card.

**Outstanding (not passed):** phone spot-check of C06, C07, L02 in both
languages and at the largest font; Nepali review of 29 new strings (28 caretaker, 1 gallery); person
picture is still a temporary icon (FD20).

**Backend dependencies:** a linked-travellers API for caretakers; the
caretaker's name and identifier from the real sign-in response. Linking and
consent (3F) will populate the list.

## 3E.2 record (27/11/2026) — saved-place management and incoming place requests

**Checkpoint before this:** 3E.1 committed as `fc316c0`; FD33 approved in
full.

**Figma inspected (read-only):** C12 `1:2367`, C13 `1:2406`, C14 `1:2443`,
C15 `1:2516`, X01 `1:3981`, X02 `1:4020`, X03 `1:4057`, X10 `1:4317`. There
is no Figma frame for a caretaker's incoming requests.

**Saved places:** C06 Saved places → C12 lists the chosen traveller's places
as menu rows (loading, failure/retry, empty, access-removed states). Add a
place → C13 (picture choice and name; "Other place" needs a name, names up
to 40 letters) → C14 check (Save place / Edit) → C15 only after the service
saves. Tapping a place → X01 edit (Save changes → X10, Remove place → X02
explicit confirmation with Keep place first → X03). Confirmations replace the
flow, so Back cannot repeat a change. A place name the traveller already has
is refused. Map location and the familiar route are shown as later work; no
address, coordinates or route is entered or invented.

**Incoming requests:** C07 Place requests lists open requests from every
linked traveller (none invented). A request's details offer Add a place
(chooses that traveller and opens C13; the request is closed only after the
place is saved, and C15 says if closing failed) or Close request (explicit
confirmation; says no message is sent).

**Services (one source each):** `PlacesService` gained caretaker read, add,
update and remove; `PlaceRequestService` gained incoming requests and
resolve. Both mocks share the app's one `LinkedTravellerService` and check
the link on every caretaker call, so a removed link is refused at once.
The traveller's D01 reads the same places store, so caretaker changes show
there. Not-ready screens for Saved places and Place requests were removed.
`PictureCard` gained a selected state (tick, thick border, "selected" for
screen readers).

**Tests:** 40 new (260 total): validator and service unit tests (scoping,
removed links, duplicates, request visibility and resolution), C12 states,
add/edit/remove flows, a double-tap save, caretaker changes on the
traveller's D01, removed-link refusals for add/edit/remove/close, routes
without a chosen traveller or confirmation, traveller blocked, requests
(empty, answer by adding, failed close reported, close confirmation,
another caretaker's request), 320 dp/2× in both languages, Nepali text,
and selected picture cards. Two traveller test fakes now extend `Fake`. A
3D.2 trip-history test that failed just after midnight (it set "yesterday"
as now − 25 h) now uses a fixed time yesterday.

**Gate:** format clean (143 files), analysis clean, 260/260 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; no traveller screen code changed.

**Outstanding (not passed):** phone check of the new screens in both
languages at the largest font; Nepali review of 48 new strings; home,
centre, market and warning artwork still temporary (FD20).

**Backend dependencies:** caretaker places API (read/add/edit/remove with
server-side link checks), incoming requests and resolve API; map location
and familiar route with 3G.

## 3E.3 record (27/11/2026) — journey monitoring, alerts, history and navigation

**Checkpoint before this:** 3E.2 committed as `50088f3`; FD34 approved.

**Figma inspected (read-only):** C08 `1:2221`, C09 `1:2255`, C10 `1:2294`,
C11 `1:2332`, C17 `1:2591`, C18 `1:2625`.

**Journey monitoring:** C06's status card now reads the new
`JourneyMonitorService`: "On the way to <place>", the current step, and
"Last update: Today · 08:12"; a snapshot older than 10 minutes shows "The
last update was at … This may be out of date." instead, so old data is never
shown as current. With no journey it says "<name> is not on a journey right
now." View progress opens C08: route, update time or stale notice, and every
step labelled Completed / Now / Next / Then in words with an icon (the
current step also bold). Check again reloads; Call is not ready (3H).
Loading, failure/retry and link-removed states. Figma's sample steps are not
used; the default mock has no journeys (3G produces them).

**Alerts:** C06 says "There is a new alert." only when the `AlertService`
reports an unseen one. Alerts opens a list (newest first, each "New" or
"Seen" in words) → C09: the traveller's words and last step when given, when
it was sent, its state, Call (not ready, 3H), Mark as seen (Figma
"Acknowledge alert"), Back. C10 opens only after the service confirms, and
says "<name> is not told automatically yet" instead of Figma's "Anish knows
you saw it". Already-seen, missing, failed and link-removed results are shown
as notices, never as success. The default mock has no alerts.

**History:** C07 Journey history → C17 (newest first, "Today · Arrived") and
C18 (Y02 layout), read through `TripHistoryService.tripsForCaretaker` from
the same records as the traveller's Y01.

**Access and refresh:** every journey, alert and trip read and every
acknowledgement checks the link. Screens about one traveller need a chosen
traveller; C10 needs the service's confirmation. A screen that finds the
link removed offers Back to dashboard, which drops the choice and makes C06
reload the links (`SessionState.travellerAccessLost`). Detail screens reload
when only the id in the link changes. Not-ready screens remain only for
Call, Settings and Link a traveller.

**Tests:** 32 new (292 total): stale threshold and step states; journey,
alert and trip mocks (empty by default, scoping, removed links,
acknowledging); C06 status (recent, stale, none, new alert, retry); C08
(labels, loading, none → Check again, stale, retry, unlinked); alerts (empty,
order, details, Mark as seen → C10, seen alert, failed and already-seen not
reported as done, unlinked, another traveller's alert); C17/C18 (empty,
order, details, retry, another traveller's trip, unlinked, same records as
Y01); guards; switching traveller; 320 dp/2× in both languages; Nepali text.
Two 3E.1 tests now expect C08/alerts instead of not-ready, and two link-call
counts allow the extra link checks.

**Gate:** format clean (161 files), analysis clean, 292/292 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; no traveller screen code changed (one traveller
test fake now extends `Fake`).

**3E acceptance review (plan criteria):**
- Max about 5 choices per screen: C06 has at most five actions (View
  progress, Alerts, Saved places, More, Choose another traveller); C07 four
  rows; lists show data rows plus at most two actions. ✓
- Confirmation before removal: X02 and Close request ask first. ✓
- Parameterised place editing: one edit/remove/result flow for every
  place (X01–X10). ✓
- No claim of live data: journeys show their update time and a stale notice;
  nothing is called live; C10 does not claim delivery. ✓
- SMS shown as a preference only: not built — C19–C22 (settings and SMS)
  and C11 (demo call) move to 3H with calling, notifications and Settings
  (FD35, approved).
- Automated tests: navigation, CRUD state changes in the mocks,
  confirmations, both locales and 2× text. ✓

**Outstanding (not passed):** device milestone 3 (full caretaker walkthrough
on the phone, both languages, largest font); Nepali review of the new 3E
strings; person, home, centre, market and warning artwork still temporary
(FD20).

**Backend and cross-phase dependencies:** journey snapshots and late alerts
from 3G; HELP alerts, calling, notifications and Settings/SMS in 3H; linking
and consent in 3F (the lists stay empty on a device until then); backend APIs
for journeys, alerts, trips, places and requests with server-side link
checks.

## 3F.1 record (27/11/2026) — account linking, linking requests and consent

**Checkpoint before this:** 3E.3 committed as `67598fb`; FD35 approved; 3E
remains "Implementation complete" with device milestone 3, Nepali review and
backend dependencies outstanding.

**Preliminary fix (Y02):** the traveller's trip screen kept the previous
trip when only the trip id in the link changed. It now reloads; a
regression test opens one trip, then another, then another traveller's trip
and checks no earlier trip text remains (it fails without the fix).

**Figma inspected (read-only), names and ids verified:** T10 "consent ·
Share with Mum?" `1:589`, L03 "link · Traveller linking code" `76:2674`, L04
"link · Enter traveller code" `76:2688`, L05 "link · Waiting for approval"
`76:2700`, L06 "link · Approve caretaker" `76:2708`, L07 "link · Accounts
connected" `76:2720`; also C03–C05 `1:2030`, `1:2067`, `1:2105`.

**Shared link store:** `AccountLinkService` is the one source of
relationships and also implements `LinkedTravellerService` and
`CaretakerLinkService`, so traveller profiles, caretaker dashboards and the
places, request, trip, journey and alert services all read the same links.
`MockAccountLinkService` replaces the two separate link mocks and the
request mock's own name map; it is empty by default, keeps links only for
this app session (`isLocalOnly`), and only active links count anywhere.

**Codes:** random six-digit codes shown as "SAR-123456" (entered with or
without SAR, spaces, dashes or case), valid 10 minutes, single use; a new
code replaces the old one. Wrong, expired and used codes are refused with
their own messages.

**Requests and consent:** a caretaker enters the code (L04) → a pending
request (L05), which gives no access. Duplicate requests, wrong roles and
self-linking are refused and do not spend the code. The traveller sees
"Requests to link" on L01 and L03 → L06 (who is asking, "Only approve
someone you know") → T10 (what the caretaker can and cannot see) → "Yes,
share" approves → L07. Decline gives "Request declined" and no access;
"Not now" leaves the request waiting. L02 lists the caretaker's waiting and
declined requests. Link a caretaker / Link a traveller now open L03 / L04.

**Honesty:** L03 and L04 say that in this test version linking works only
between accounts on this phone while the app is open. Figma's "Share code",
"Demo code" and "See traveller approval demo" are not used. T10 says
stopping sharing comes later (3F.2) and that the exact location is not
shared.

**Tests:** 23 new (315 total): Y02 regression; link store unit tests
(empty default, codes, normalising, expired/used/unknown, roles,
self-linking, duplicates, pending grants no access to places, trips,
alerts, journeys or requests, only that traveller decides, approval reaches
every service, decline grants nothing); end-to-end screens in one app
session (L03 code and spoken label, expired code, request → consent →
approval visible to both roles and N02, decline and Not now, L04 errors,
route guards, 320 dp/2× in both languages, Nepali); code display widget
tests. Existing tests now use the shared mock's fixtures; one expectation
changed because a removed link now also removes the traveller's caretaker.

**Gate:** format clean (173 files), analysis clean, 315/315 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; authentication screens unchanged.

**Outstanding (not passed):** phone check of the linking flow (two accounts
on one phone), Nepali review of 48 new strings, temporary caretaker and
traveller artwork (FD20). **3F.2:** unlinking, and full cross-module
verification with real linked accounts.

**Backend dependencies:** a linking API (codes, requests, decisions) so
linking can work across phones; server-side link checks for every data API.

## 3F.2 record (27/11/2026) — connected accounts, unlinking and cross-module integration

**Checkpoint before this:** 3F.1 committed as `deeb79b`; FD36 approved.

**Figma inspected (read-only):** L01 `76:2636`, L02 `76:2655`, L08 "c-traveller
· Maya sample" `77:2691`, and the sharing frames E05–E07 (`1:1720`,
`1:1760`, `1:1796`). Those sharing frames turn journey sharing on/off during
a trip (3G/3H), not unlinking; Figma has no unlink frame.

**Connected accounts:** rows under "Linked caretakers" (L01) and "Linked
travellers" (L02) open L08: name and role, "Linked to you" (or "Supporting
now • Linked"), what the caretaker can see, Unlink, Back to profile. A
caretaker also has "Support <name>", which chooses that traveller and opens
C06 (L02 rows used to choose directly; FD37).

**Unlinking:** Unlink → confirmation (X02 layout, Keep link first) saying in
plain words what stops and what is kept → the service ends the link →
"Accounts unlinked". Cancel, already-unlinked and failure states are shown;
nothing is reported as done unless the service confirms. Either side may end
its own link only. On the caretaker side the chosen traveller is dropped and
C06 reloads; a choice of another traveller is kept.

**Consistency and stale data:**
- Every protected read checks the shared link store, so access ends at once.
  C06 now re-checks links and status whenever it is shown again, and
  profiles and L08 reload after linking screens.
- Old links to place, journey, alert, history and tools screens go to C06
  once the choice is gone; L08 and the unlink screen for an unlinked id say
  "This account is no longer linked".
- The router now refreshes only on sign-in/sign-out (`authChanges`); with
  every session change it could reopen a closing screen when a lost link
  dropped the chosen traveller.
- A traveller's open place request stays with remaining caretakers and is
  closed when the last caretaker is unlinked, so it never reappears.
- Unlinking keeps the traveller's saved places (including ones the caretaker
  added) and trips, and other links.
- Obsolete "linking comes in 3F" comments were updated.

**Cross-module integration (automated, app's own services, no fixtures):**
register a traveller and a caretaker through the screens → traveller makes a
code → caretaker sends a request (no access yet) → traveller approves after
T10 → both profiles show the link → traveller asks for a new place → the
caretaker receives it and adds "Library" (request answered) → it appears on
the traveller's D01 → caretaker renames it (traveller sees "City Library")
and removes it → caretaker unlinks → C06 is empty, old links show nothing,
the traveller keeps their own places, has no caretaker, and N02 says "No
caretaker linked". All 13 steps pass in one running app.

**Tests:** 19 new (334 total): unlink unit tests (who may unlink, multiple
caretakers, immediate loss of places/trips/alerts/journey access, own data
kept, request stays/closes, selection dropped only for that traveller);
screen tests (L08 both roles, Keep link, unlink one of two caretakers,
failure, link ended meanwhile, stranger ids, result guard, caretaker unlink
with stale routes, Support, C06 re-check on return, 320 dp/2× both roles
and languages, Nepali); the 13-step integration test. Two 3E.1 tests now go
through L08; one request expectation follows the closing rule.

**Gate:** format clean (180 files), analysis clean, 334/334 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; authentication screens unchanged.

**3F acceptance review (plan criteria):**
- A code alone never shows linked data: pending requests give no access to
  any service (unit and screen tests). ✓
- The traveller must approve: only "Yes, share" on T10 activates a link. ✓
- Decline reveals nothing: no access; the caretaker sees only "Not
  approved". ✓
- Screens follow the shared header decision (C3, FD32): all L screens use
  the standard header with Listen and HELP. ✓
- Expired/invalid code and unlink states only with an approved design:
  code states were approved in FD36; the unlink screens in FD37. ✓
- No sample code: codes are random (FD36 replaces "sample code labelled as
  sample data"). ✓
- Automated tests for each state, consent rules in the mock service, both
  locales. ✓

**Outstanding (not passed):** phone check of linking and unlinking (two
accounts on one phone, both languages, largest font); Nepali review of the
new 3F strings; temporary person artwork (FD20).

**Backend dependencies:** linking API (codes, requests, decisions, unlink)
so links work across phones and survive restarts; server-side link checks
for places, requests, trips, journeys and alerts; closing or reassigning
open requests when links end.

## 3G.1 record (27/11/2026) — route selection, route overview and journey preparation

**Checkpoint before this:** 3F.2 committed as `7f77d79`; FD37 approved; 3F
remains "Implementation complete" with the linking phone check and backend
linking API outstanding.

**Figma inspected (read-only), names and ids verified:** J01 "routes ·
Choose your route" `1:799`, J02 "overview · Your trip to the Centre" `1:839`,
R01 "fast-overview · Faster route" `1:3679`, R02–R04 `1:3719`, `1:3770`,
`1:3941`, R05 "short-overview · Less walking" `1:3810`, R06–R07 `1:3850`,
`1:3901`, and J03 "walk · Walk to the bus stop" `1:873` for 3G.2.

**Route data:** `docs/design/figma.md` says the prototype routes (Kalanki,
Ratnapark, Tripureshwor, 35/28/40 min) are illustrative and that transport
data must be verified first. No approved route data exists, so the default
`MockRouteService` is empty; tests use generic fixtures in
`test/fixtures/route_fixtures.dart` (no real stops, roads or times).

**Screens:**
- J01 (replaces the 3D.1 destination screen): "Choose your route", "Going
  to <place>", one button per route ("Easiest · 35 min"; first in blue as in
  Figma) with the figures the data supplies underneath ("1 bus · 5 min walk ·
  4 steps") and "Not complete yet" when it cannot start. No route → "No route
  is ready for <place> yet. Ask your caretaker for help." Loading,
  failure/retry and not-your-place states. Saved places (D01) and Repeat
  trip (Y01) open it.
- J02 for every route kind (J02, R01 and R05 show the same content): route
  label and figures, numbered steps, Start trip and Change route. An
  incomplete route shows why and Start trip is disabled.
- Journey entry point: Start trip opens "Ready to start" with a complete
  `JourneyPlan` only (the route refuses anything else); it says step-by-step
  guidance comes later and is replaced by J03 in 3G.2.
- Practice data, if any, is labelled "Practice route: these are not real
  directions."

**Models and services:** `TravelRoute` (kind, ordered `JourneyStep`s,
optional duration/buses/changes/walk minutes, practice flag) with
completeness rules (`RouteIssue`: no steps, empty instruction, bus boarded
without getting off or the reverse, does not reach the destination);
`JourneyPlan` (place + complete route); `RouteService.routesTo(travellerId,
placeId)` with `MockRouteService`.

**Conflict C5 (alternative routes):** Figma's R routes have no step labels
and stop before getting off/walking to the destination. Such data is
flagged "Not complete yet" and cannot start; no missing steps are invented.

**Tests:** 18 new (352 total): completeness rules, summaries in both
languages with Nepali digits, mock scoping; J01 (figures only when
supplied, no Figma sample names, practice label, no routes, retry, another
traveller's place/routes), J02 (steps, start, change route, incomplete
cannot start, journey entry guard, unknown route), Repeat trip, caretaker
blocked, 320 dp/2× in both languages, Nepali. Two 3D tests now expect J01's
empty state instead of "routes not ready".

**Gate:** format clean (189 files), analysis clean, 352/352 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; account linking unchanged.

**Outstanding (not passed):** phone check of J01/J02 (needs route data to
show routes); Nepali review of the new strings; verified route data and its
source. **Backend/data dependencies:** a routes API or approved route data
set; real-time and GPS data later.

## 3G.2 record (27/11/2026) — step-by-step journey guidance and practice mode

**Checkpoint before this:** 3G.1 committed as `06b2b40`; FD38 approved,
including a separate, clearly labelled practice mode.

**Figma inspected (read-only):** J03 "walk · Walk to the bus stop" `1:873`,
J04 "board · Take the blue microbus" `1:924`, J05 "ride · Get off at
Ratnapark" `1:964`, J06 "last-walk · Walk to the Centre" `1:1004`, J07
"arrived · You have arrived!" `1:1077`, R04 "fast-change · Change at
Tripureshwor" `1:3941`. All step frames share one layout: heading, picture
panel, "STEP n OF m" with the instruction, a confirm button and a second
button (Pause / Bus is late / I missed my stop / I cannot find it / Need
help).

**Journey screen:** one reusable step screen for every step kind — walk to
the stop, board, ride (new, when the data has it), change buses (new, R04),
get off, walk to the destination — with the heading, picture and confirm
button chosen by kind ("I am at the stop", "I am on the bus", "Next step",
"I am on the next bus", "I got off safely", "I am at <place>"), the step
count and the route's own instruction. Then J07: "Well done, <name>. You
said you are at <place>." and Finish trip. Listen and HELP stay in the
header (working in 3H).

**Progression:** `JourneyState` (in memory) starts only a complete route
for the signed-in traveller and moves on only when the traveller taps the
step shown, so a double tap moves one step. No timers or location; arrival
is what the traveller confirmed. System Back goes to the previous step,
leaves the journey from the first step, and finishes from arrival. Signing
out or in ends the journey. Opening the journey screen with no journey says
"There is no trip in progress."

**Practice mode:** D01 "Practice a trip" → an introduction ("This is
practice only. The steps are made up. Do not follow them on a real street
or bus." and "Practice trips are not saved and are not sent to your
caretaker.") → a five-step made-up journey from `lib/mock/practice_journey.dart`
with generic, localized wording and no real roads, stops or times. "Practice
mode — not real directions" shows on every step and on arrival. Practice
routes are never listed for a saved place (J01 drops them), and practice
creates no trip records, alerts or caretaker events.

**Deferred:** Figma's second buttons (Pause trip, Bus is late, I missed my
stop, I cannot find it, Need help) and "Tell Mum" — pause, cancel and
caretaker updates in 3G.3, help in 3H; recording real trips in 3G.3.

**Tests:** 16 new (368 total): ride/change rules, `JourneyState` (start
rules, once-per-tap, back, arrival, sign-out), the practice journey;
screens: every step kind in order with headings, counts, instructions and
buttons, arrival message, Finish, no trip records, double tap, no automatic
progress after 30 minutes, Back behaviour, sign-out, practice labelled on
every screen and not saved, 320 dp/2× in both languages, Nepali text. Route
tests now check that practice routes are not listed and that Start trip
opens step 1.

**Gate:** format clean (194 files), analysis clean, 368/368 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; account linking unchanged.

**Outstanding (not passed):** integrated journey phone check (deferred to
the journey-testing milestone); Nepali review of the new strings;
temporary walk artwork (FD20). Real routes still need verified data.

## 3G.3 record (27/11/2026) — journey lifecycle, sharing and caretaker integration

**Checkpoint before this:** 3G.2 committed as `c234c99`; FD39 approved, with
going back a step allowed if progress stays consistent and leaving or
ending a journey requiring confirmation.

**Figma inspected (read-only), names and ids verified:** "pause · Take a
break" `1:1459`, "cancel · End this trip?" `1:1496`, "delay · The bus is
late" `1:1151`, "waiting · Wait at the bus stop" `1:1190`, "arrived" `1:1077`,
"arrival-sent · Mum has been told" `1:1115`, "sharing · Share your journey"
`1:1720`, "share-on · Sharing is on" `1:1760`, "share-off · Sharing is off"
`1:1796`; also "lost" `1:1230`, "help" `1:1269`, "help-sent" `1:1421` for 3H.

**Lifecycle (`JourneyState`):** started → active ⇄ paused; active → delayed
("Bus is late", boarding or changing only) → waiting → active at the same
step; active → arrived; any unfinished phase → ended after "End this
trip?". Only one unfinished journey at a time (J02 and practice show "You
already have a trip in progress" and "Go to my trip"; D01 shows "Go to my
trip"). Back goes back a step and republishes it; from the first step, a
break or a delay it asks "End this trip?". Signing out during a trip asks
first ("End trip and sign out"). Pausing keeps the step; nothing advances
by itself. Opening the journey screen with no trip says so.

**Sharing:** on by default for linked caretakers (consent given when
linking, T10); "Journey sharing" on the pause screen explains what is
seen (the confirmed step and when the traveller pauses, says the bus is
late, ends or arrives — never where they are) with one toggle. Off
withdraws the current journey from caretakers at once, stops delay
alerts, and does not end the journey or unlink. With no caretaker linked
it says nothing is shared; practice trips are never shared. A trip with
sharing off for any part is kept only in the traveller's history.

**Caretaker integration (existing services, no new store):** a
`JourneyReporter` publishes `JourneySnapshot`s (now with a status: active,
paused, delayed, ended, arrived) to `JourneyMonitorService`, raises a
`runningLate` alert through `AlertService` when the traveller says the bus
is late, and records the trip through `TripHistoryService`. C06/C08 show
"On the way to …", "<name> paused the journey", "<name> said the bus is
late", "<name> ended the journey early", "<name> said they arrived at …",
with the update time; the 10-minute "may be out of date" warning applies to
unfinished journeys only. C08 says "Steps are marked when <name> taps them.
Sarthi does not track location." Reads stay link-checked, so an unlinked
caretaker gets nothing further. The no-journey text is now "<name> is not
sharing a journey right now." Figma's "Mum has been told" (J08) and "Tell
Mum" are replaced by "Your caretaker can see in Sarthi that you arrived",
shown only when sharing and a caretaker is linked; nothing is sent outside
the app.

**Trip history:** each real journey creates at most one record (arrived or
ended early) with its start and end times and destination name; Y01/Y02
and C17/C18 show it (caretakers see shared trips only); unlinking keeps the
traveller's own trips. Trips now show just the destination when the start
is unknown.

**Practice:** pause, resume, sharing (explains it is never shared) and end
all work with the practice label on every screen; practice publishes,
alerts and records nothing.

**Deferred to 3H:** "I missed my stop", "I cannot find it", "Need help" and
calls (Figma `1:1230`, `1:1269`, `1:1421`); HELP and Listen stay in the
header.

**Tests:** 22 new (390 total): lifecycle unit tests against the real mocks
(sharing to every linked caretaker, one journey at a time, pause, delay and
one alert, sharing off/on, ending and arrival recorded once with times,
unlinking mid-journey, practice reports nothing, sign-out); screen tests
(pause/resume, delay/waiting, choose another route, sharing toggle, no
caretaker, one trip at a time, arrival and early end visible on C06, C08,
alerts and C17, caretaker wording and stale rules, practice, 320 dp/2× both
languages, Nepali). Earlier journey, route and monitoring tests updated for
the confirmations, trip recording and new wording.

**Gate:** format clean (200 files), analysis clean, 390/390 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; account linking and authentication unchanged.

**3G acceptance review (plan criteria):**
- One instruction per screen; step label; Listen and HELP on each step (the
  buttons work in 3H); no timers; the traveller taps to continue. ✓
- Nepali from `app_ne.arb`, not separate screens (NP03–NP06 use the same
  step screen). ✓
- Missing route steps (C5) resolved by data, not invented screens:
  incomplete routes cannot start. ✓
- One data-driven step screen for J03–J06, O, R and NP; J07 arrival; P01–P02
  late bus; B01–B02 pause and end. ✓ (J08 replaced; FD40.)
- Route data behind a route service with no live claims: the real-route
  service stays empty until verified data exists (FD38); practice mode
  replaces sample files (FD39). ✓
- Automated tests: data-driven steps, progress and Back, pause/end
  confirmation, both locales, 2× text. ✓
- **Device milestone 4** (walk through journeys on the phone): pending, as
  agreed; it needs practice mode or verified route data.

**Outstanding (not passed):** device milestone 4; Nepali review of the new
3G strings; temporary walk/person artwork; verified route data.

**Backend dependencies:** journey events, alerts and trips APIs with
server-side link checks and sharing consent; push notifications (3H) for
"your caretaker can see" to become an actual notification.

**3G.3 refinements before commit (27/11/2026, FD40 approval):** J02 now
shows "Journey sharing will be on…" (or "No caretaker is linked, so nothing
is shared.") before Start trip. The J07 line "Your caretaker can see in
Sarthi that you arrived" appears only when sharing is on, a caretaker is
linked and the journey service confirmed the arrival update
(`JourneyState.arrivalShared`; `JourneyReporter` now reports success). 3
tests added (393 total); format, analysis, all tests and the debug APK pass.

## 3H.1 record (27/11/2026) — HELP, journey assistance and caretaker alerts

**Checkpoint before this:** 3G.3 committed as `e92bc40` with the FD40
refinements (sharing status on J02; the arrival line only after a confirmed
update).

**Figma inspected (read-only), names and ids verified:** "lost · Stay in a
safe place" `1:1230`, "help · Help is here" `1:1269`, "help-sent · Help request
sent" `1:1421`, calls H03–H05 `1:1309`, `1:1348`, `1:1384` (3H.2), caretaker
"c-alerts · Anish needs help" `1:2255`. There are no separate missed-stop or
cannot-find frames: they are J05's "I missed my stop" and J06's "I cannot
find it".

**HELP:** the HELP button now works on every screen for a signed-in
traveller (an app-level `HelpLauncher` used by the shared layout); it stays
inactive for caretakers, signed-out screens and the help screens
themselves. H02 names the linked caretaker (from the link store), shows
"Sarthi is not an emergency service. If you are in danger now, ask a nearby
adult or the police for help.", and offers Send help request, I feel lost and
Back. With no caretaker it says a request cannot be sent and to ask a
trusted adult nearby.

**Assistance:** one reusable screen for lost (H01), missed stop (from the
get-off step), cannot find it (from the last walking step) and asking for
help. Each gives short, calm guidance without directions ("Stay where you
are, somewhere safe…"), the emergency note, Send help request (only with a
linked caretaker) and Back to my step. The journey is not paused, moved on
or rerouted, and Back returns to the same step.

**Sending:** `requestHelp` re-checks the link store, then raises an alert
(`lost`, `missedStop`, `cannotFind` or `helpRequested`) through the
existing `AlertService`; H06 opens only after it succeeds, replacing the
screen so Back cannot resend; a double tap sends once; failures and a link
removed meanwhile are reported and send nothing. H06 says the caretaker can
see it in Sarthi; nothing is claimed to be delivered outside the app.

**Consent:** while journey sharing is on, the current step goes with the
request (and the screen says so). While it is off, the step is sent only if
the traveller ticks "Also send my current step"; sharing itself is never
turned on. No location is generated.

**Caretaker side:** the new alerts appear in C06 ("There is a new alert."),
the alert list and C09 with their own titles ("Asha feels lost", "Asha said
they missed their stop", "Asha cannot find the place", "Asha needs help")
and the last step when sent; Mark as seen works as before. Reads remain
link-checked.

**Practice:** HELP and every assistance screen work during practice with
"Practice: no help request is sent."; Send shows a labelled practice
confirmation and creates no alert, record, call or message.

**Deferred to 3H.2:** calls (Figma "Call Mum", H03–H05), SMS, speech
(Listen) and notifications; no packages were added.

**Tests:** 16 new (409 total): help request unit tests (sent with step,
no caretaker, removed link, failure); screens: HELP for travellers only,
H02 content and emergency note, send only after the service, double tap,
failure, no caretaker, link removed while open, missed stop with the step
and back to the same step, HELP during a trip keeps the step, cannot find
it, sharing-off consent (step only when ticked, sharing stays off),
caretaker alert list and Mark as seen, practice isolation, 320 dp/2× in
both languages, Nepali text.

**Gate:** format clean (207 files), analysis clean, 409/409 tests passed,
debug APK built, `pubspec.yaml`/`pubspec.lock` unchanged, changes limited to
`app/` and `docs/frontend/`; account linking and authentication unchanged.

**Outstanding (not passed):** phone check of HELP and assistance (deferred);
Nepali review, especially of the safety wording; review of the guidance
text with caretakers and support staff.

**3H.1 revision before commit (27/11/2026, FD41 approval):** the missed-stop
guidance now reads "Stay calm and stay on the bus for now. Ask the driver or
conductor for help. Contact your caretaker before you get off somewhere you
do not know." (Nepali updated; a test checks the English text). 409 tests
pass.

## 3H.2 record (27/11/2026) — text-to-speech and phone calling

**Checkpoint before this:** 3H.1 committed as `aae56c3` (FD41 approved; the
missed-stop guidance revised to stay calm, ask the driver or conductor, and
contact the caretaker before getting off somewhere unfamiliar).

**Packages (approved in principle, checked before installing):**
- `flutter_tts` 4.2.5 (MIT; Android, iOS; Dart ≥3.4; no other packages).
- `url_launcher` 6.3.3 (BSD-3-Clause, Flutter Favorite; Flutter ≥3.41,
  Dart ^3.11 — compatible with Flutter 3.47) with its federated parts
  `url_launcher_android` 6.3.35, `_ios` 6.4.2, `_linux` 3.2.3, `_macos`
  3.2.6, `_platform_interface` 2.3.2, `_web` 2.4.3, `_windows` 3.1.6.
- A dry run first showed 9 additions and no changed versions; `pubspec.lock`
  gained exactly those 9 entries. No other packages were added.

**Android:** `AndroidManifest.xml` gained three `<queries>` intents
(TTS_SERVICE for the speech engine; DIAL and VIEW for `tel:`), needed on
Android 11+. No CALL_PHONE or other permission was added; the merged
manifest still has only INTERNET (and AndroidX's internal
DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION).

**Figma inspected (read-only):** H03 "call · Calling Mum" `1:1309`, H04
"answered · Talk to Mum" `1:1348`, H05 "no-answer · No answer yet" `1:1384`,
C11 "c-call · Calling Anish" `1:2332`, E09 "listen · Listen to this step"
`1:1920`. H03/C11 are demo screens ("Demo call. No real call is made.",
"Mum answered / No answer"); H04/H05 assume knowledge of the call outcome.

**Text-to-speech:** `SpeechService` (interface) with
`FlutterTtsSpeechService` (on-device engine; no cloud). Listen works on
every screen: a tap reads the screen's `listenText` (title by default;
"title. message" on message screens; the practice label, "Step n of m" and
the instruction on journey steps; numbered steps on J02; the guidance and
emergency note on help screens) in the app language (en-US / ne-NP). The
button becomes "Stop" while speaking. Speech stops on navigation (route
observer), on a language change, and when the journey changes step or phase;
one speech at a time. Nothing speaks without a tap. Field values (such as
passwords) are never read. A missing voice shows "This phone has no Nepali
(English) voice…", and engine failures are reported.

**Calling:** `CallService` with `UrlLauncherCallService` (`tel:` link opens
Android's dialler; the person presses call). Numbers come only from the
mobile number each account signed up with, stored on the link and returned
by `AccountLinkService.contactFor` for an active link only (checked again
just before dialling); email sign-ups have no number and get an honest
state. One call screen for both roles shows the masked number, says Sarthi
cannot tell whether the call is answered, and after opening says only "The
phone app was opened."; failures say the phone app could not open; a double
tap opens once. Call entry points: H02, the assistance screen, the late-bus
screen and H06 (traveller); C07, C08, C09 and C10 (caretaker). Several
caretakers → a choice list. The call "not ready" screen was removed.

**Practice:** Listen reads practice steps (with the practice label); calling
during practice shows "Practice: no call is made…" and "Practise calling",
never opens the dialler and creates no alert.

**Tests:** 23 new (432 total): flutter_tts adapter against a fake engine
(language, missing voice, errors), speech controller, contact lookup (mobile
vs email, pending, strangers, removed links); screens: Listen on tap only,
Stop, journey step text, stop on step change, navigation and language,
sign-in never reads typed text, Nepali speech and missing-voice message,
engine failure, practice speech; traveller and caretaker calling, double
tap, launch failure, no number, several caretakers, strangers and removed
links, call during a trip returns to the step, practice simulation, 320 dp/2×
both languages. Two caretaker tests now expect the call screen. **These
tests use fakes for the speech engine and dialler; they do not prove that
speech or the dialler work on a phone.**

**Gate:** format clean (219 files), analysis clean, 432/432 tests passed,
debug APK built; dependency and manifest changes as above; changes limited
to `app/` and `docs/frontend/`; authentication and linking flows unchanged
apart from storing sign-up mobile numbers on new links.

**Required phone checks (not yet done):** see app/README.md "Speech and
calling check on Android".

## 3H.2 packaging record (27/11/2026) — APK size and external testing build

**Checkpoint before this:** 3H.2 committed as `73622cb` (FD42 approved).

**Release configuration:** release builds are signed with this machine's
debug key (Flutter template; no release keystore or `key.properties`) — fine
for sideloaded prototype testing, not for a store. minSdk 24 (Android 7.0),
target/compile SDK 36, versionName 1.0.0 (build 1), launcher label "sarthi".
R8 shrinking is on by default.

**Blocker found and resolved without weakening security:** `AppConfig`
fails closed in release: with no `SARTHI_API_BASE_URL`, the default
`http://localhost:3000` throws `Production API URL must use HTTPS` when the
app starts (the `ApiClient` is created at start-up), so a plain
`flutter build apk --release` would stop on an error screen. The testing
APKs are built with `--dart-define=SARTHI_API_BASE_URL=https://api.sarthi.invalid`
(a reserved, never-resolving HTTPS address; the prototype makes no network
calls). The HTTPS check is unchanged; existing tests confirm release config
rejects localhost and accepts HTTPS. Confirmed in the binaries: the plain
release `libapp.so` contains the localhost default, the testing one contains
only the placeholder.

**Sizes (bytes):** debug 211,106,712; universal release 54,191,535 (−74.33%);
arm64-v8a 19,578,894 (−90.73%); armeabi-v7a 17,118,584 (−91.89%); x86_64
21,013,469 (−90.05%). The plain and testing builds have the same sizes.

**Where the size goes:**
- Debug (uncompressed): Flutter debug engine for three ABIs 106.9 MB, Dart
  JIT kernel 94.3 MB, unshrunk dex 15.5 MB, Vulkan validation layers 14.5
  MB, debug snapshots 11.1 MB, fonts 3.0 MB — all debug-only except fonts.
- ARM64 release (`--analyze-size`, compressed): Flutter engine
  `libflutter.so` 11.20 MB, Dart AOT `libapp.so` 5.75 MB, fonts 0.77 MB
  (Inter 0.88 MB and Noto Sans Devanagari 0.64 MB uncompressed, both needed;
  Material Icons tree-shaken to 9 KB), images 0.12 MB (approved place, bus,
  done, help, logo), dex 0.40 MB, resources 0.21 MB, licence notices
  0.09 MB, plugin native code negligible. No unnecessary files found;
  `cupertino_icons` (template dependency) contributes 848 bytes.

**Release contents checked:** no gallery, foundation or navigation-check
routes or screens in the release Dart code; no pending or unconfirmed
artwork, documents, keys or credentials in the APK; only INTERNET permission
(plus AndroidX's internal receiver permission); no call permission.

**Functional verification:** no Android device or emulator was available,
so the release APK was **not launched**. Behaviour is covered by the 432
automated tests (debug mode, fakes for speech and dialler); the tester
checklist covers it on a phone.

**Approved by the student (27/11/2026):** the HTTPS placeholder for the
isolated mock-only testing build, the unchanged HTTPS validation, debug-key
signing for private prototype distribution only, the ARM64 APK as the
recommended artifact with the universal APK as fallback, the tester guide
and checksums, APKs kept outside Git, and no further size work for now.

**Files (not committed; in `app/build/sarthi-testing/`):** four APKs,
`SHA256SUMS.txt`, `README-TESTERS.md` (copy of
`docs/frontend/testing/EXTERNAL_TESTING.md`).

## 3H.3 record (27/11/2026) — settings, accessibility and communication preferences

**Checkpoint before this:** packaging documents committed as `09d3242`.

**Figma inspected (read-only):** E01 "settings · Your settings" `1:1605`,
E02 "text-size · Large text is on" `1:1644`, E03 "contact · Your caregiver"
`1:1680`, E04–E06 sharing `1:1720`, `1:1760`, `1:1796`, E07 "logout · Sign
out?" `1:1832`, E08 "language · Choose your language" `1:1869`, C19
"c-settings · Caregiver settings" `1:2661`, C20 "c-sms · SMS updates"
`1:2698`, C21 "c-sms-on" `1:2737`, C22 "c-sms-off" `1:2773`.

**Settings for both roles:** D01 Settings, L01 Settings, L02 Settings and
C07 Settings open E01 (traveller) or C19 (caretaker); the "not ready"
screen and its routes were removed. Each menu row shows its current value.
Traveller: Language, Text size, Journey sharing, Trusted caretakers (E03:
real links only, Call using the sign-up number, Sharing settings), Sign out,
Back; HELP stays visible. Caretaker: Language, Text size, SMS updates,
Linked travellers (L02), Sign out, Back. No phone number or account editing.

**Language and text size:** E08 uses the same `AppState` language as the
header pill, so both stay in sync; the choice is saved and speech stops on a
change (existing listener). E02 offers Standard and Large; Large wraps the
phone's own text scaling in `LargerTextScaler` (+20%, capped at 2× of the
base size, never below the phone's setting). Selection is shown by the gold
button, a tick and the screen-reader "selected" state. Both settings are
device-wide.

**Persistence:** one SharedPreferences store through `PreferencesService`;
language and text size keep their existing keys; the sharing default
(`journey_sharing_default.<accountId>`) and SMS preference
(`sms_updates.<accountId>`) are keyed by account id, so one account's choice
never applies to another. Failed saves keep the old value and show "This
setting could not be saved". No new store and no new packages.

**Sharing and consent:** the traveller's default for new trips (on, as
approved in FD40) can be turned off in Settings; the screen explains that
linking makes someone a caretaker while this setting decides whether they
see trips, what is shared, that location is not shared, and that practice is
never shared. J02 shows on/off (or "no caretaker is linked") and a Sharing
settings button, so it can be changed before starting. A trip started with
the default off shares nothing until the traveller turns sharing on during
the trip; the in-trip switch is unchanged and does not change the default.

**Notifications and SMS:** C20–C22 are one screen storing the caretaker's
choice only; the wording says no SMS is sent yet and that alerts in Sarthi
stay on. No notification, Firebase or SMS package and no permission were
added. Remote delivery needs the backend.

**Sign-out:** every Sign out (E01, C19, L01, L02) opens E07 "Sign out?" with
Stay signed in first; confirming stops speech, clears the session and opens
sign-in. A traveller with a trip in progress gets the existing end-trip
confirmation (B02) instead. Language and text size are kept; per-account
settings stay with their account.

**Tests:** 33 new (465 total): scaler (never reduces, cap), persistence
across restarts, account isolation, failed saves, invalid stored values;
screens: entry points, E08 sync with the header pill and speech stop,
selected semantics, E02 scaling and saving at 1× and 2×, sharing default
(explanation, J02 off and change before start, trip unshared until turned
on, in-trip switch, practice, per-traveller default), E03 links and empty
state, C19/SMS wording and per-account storage, travellers blocked from
caretaker settings, sign-out cancel and confirm for both roles (speech stop,
device settings kept), sign-out during a trip, every new screen at 320 dp
and 2× with Large text in English and Nepali. Existing tests updated for the
removed "not ready" screen and the new confirmation.

**Gate:** format clean, analysis clean, 465/465 tests passed, debug APK
built (`flutter clean` not run; the testing APKs in
`app/build/sarthi-testing/` are untouched); `pubspec.yaml` and
`pubspec.lock` unchanged; changes limited to `app/` and `docs/frontend/`.

**Phone checks (not yet done):** see app/README.md "Settings check on
Android".

**Backend dependencies:** SMS sending and push/remote notifications;
storing sharing and SMS preferences on the server so they follow the
account across phones; server-side enforcement of the sharing choice.

## 3H acceptance review (27/11/2026)

- HELP reachable from every traveller screen — met (3H.1; settings screens
  included).
- Safe action offered first — met (Stay signed in, Keep travelling, Back).
- No false "call made" or "alert delivered" message — met (3H.1/3H.2; SMS
  wording says nothing is sent).
- Confirmation for sign-out and end trip — met (E07 for both roles; B02
  during a trip).
- Large text works without clipping — met in automated tests at 320 dp and
  2× in both languages; not yet checked on a phone.
- Automated tests: help navigation, settings persistence (mocked),
  large-text scaling and accessibility guideline checks — met.
- Manual verification: phone check of help and settings, TalkBack
  walkthrough, largest system font — **not yet done**.

Implementation is complete; 3H's manual device checks and the backend
dependencies above remain open and are tracked separately.

## 3I.1 record (27/11/2026) — frontend audit and integration readiness

**Checkpoint before this:** 3H.3 committed as `fd9c5ca` (FD43 approved);
working tree clean.

**Deliverables:**
- [FRONTEND_AUDIT.md](FRONTEND_AUDIT.md): status; Figma, navigation,
  functional and accessibility findings; prioritized issues; 3I.2 sequence.
- [FIGMA_COVERAGE_MATRIX.md](FIGMA_COVERAGE_MATRIX.md): all 117 frames and
  components.
- [BACKEND_INTEGRATION_READINESS.md](BACKEND_INTEGRATION_READINESS.md): 14
  services.
- [FINAL_TESTING_CHECKLIST.md](FINAL_TESTING_CHECKLIST.md): test audit and
  manual phone checklist.

**Figma (read-only, page metadata):** 117 frames. 65 are implemented, 16
consolidated, 25 data-driven (O, R; need verified routes), 7 localized (NP)
and 4 omitted by decision (T02, H04, H05, E09). No frame lacks a screen. The
missing action is T03 "Ask caretaker for help" (moved to 3H by FD28, not
delivered).

**Backend (read-only, `main` at `b3b859b`):** only `/api/auth` and health
endpoints exist. Contract gaps found:
- password minimum 8 vs 15;
- E.164 mobile numbers;
- refresh tokens;
- `alerts.journey_id` NOT NULL vs HELP outside a journey;
- no sharing-default column;
- place kind and step type mapping;
- `place_requests` not migrated.

**Issues:** 1 Critical (no physical-device run), 6 High, 10 Medium (M-10
outdated PROGRESS rows fixed here), 5 Low.

**Testing APK:**
- File: `app/build/sarthi-testing/checkpoint-3h3-fd9c5ca/sarthi-prototype-1.0.0-build1-3h3-fd9c5ca-arm64-v8a.apk`,
  19,618,337 bytes.
- SHA-256 `13fd467521b0c6c7b8fb5063fdb52113d318f1b8884fd6fa3c275b21d1a0db99`.
- Release, ARM64 only, HTTPS placeholder define (confirmed in `libapp.so`;
  no localhost default).
- Same debug certificate as before (SHA-256 `2038b4e4…`); version 1.0.0
  (1) unchanged.
- Permissions INTERNET only (plus AndroidX's internal receiver permission).
- Previous testing APKs unchanged (checksums compared).
- Tester guide updated and copied into the folder.
- **Not launched (no device).**

**Gate:** format clean (230 files), analysis clean, 465/465 tests, debug APK
built; no package, code or lockfile change; changes only in
`docs/frontend/`.

**Next:** 3I.2 is not started. The recommended sequence is in
FRONTEND_AUDIT.md §9.

## 3I.2A record (27/11/2026) — final UI refinement and frontend corrections

**Checkpoint before this:** 3I.1 audit committed as `e77e7e7`; tree clean.
FD44 approved in full by the student (27/11/2026); committed as
"feat: finalize frontend UI accessibility and branding".

**Corrections (audit findings):**
- **M-5, L-1 — HELP by role (FD44 proposed).**
  - T03 has **Ask a caretaker for help**. It opens general help
    (`/help?role=…`), which tells the person to ask someone they trust and
    to show them the screen.
  - It shows no account data and no numbers, and sends nothing.
  - It offers Back to sign in and Forgot password.
  - HELP before sign-in opens the same guidance.
  - Caretaker HELP opens a guidance screen (`/caretaker/help`) that links to
    Alerts and never raises an alert.
  - Traveller H02 is unchanged; practice isolation is unchanged.
- **M-4 — speech lifecycle.**
  - `SarthiApp` stops speech on every lifecycle state except resumed, and
    never restarts it.
  - `SpeechController` also cancels a speak that is still starting.
  - Navigation, language and journey cancellation are unchanged.
- **M-1 — branding.**
  - Launcher icons are redrawn from the logo vector (Figma `1:41`, read from
    the SVG export).
  - Legacy icons at mdpi–xxxhdpi, plus an adaptive icon (Android 8.0+) with
    background #DAD0C7 and foreground and monochrome layers inside the safe
    zone.
  - Generated locally with Pillow; no package added.
  - The label is "SARTHI"; `com.sarthi.sarthi` is unchanged.
- **M-6 — versioning.**
  - The version is 1.0.0+2 (versionName 1.0.0, versionCode 2).
  - Policy (FD44): the build number goes up by one for every tester APK.
  - The checkpoint folder and the progress record name the build and its
    base commit.
  - The version name stays 1.0.0 until a release.
- **M-3 — localized network errors.**
  - `ApiClient.classifyError` returns an `ApiErrorKind`.
  - `utils/api_error_labels.dart` gives the wording in the app language
    (5 new keys in EN and NE).
  - No screen uses it yet.
- **M-9 — full sweep test.** Done (see the tests below).

**Reviews with no code change:**
- **Artwork (M-2, L-2).** No new approval is recorded, so all seven items
  keep their Material icons and stay in the ignored pending folder:

  | Item | Figma node | Status |
  |---|---|---|
  | home | `1:46` | Provenance not confirmed |
  | centre | `1:85` | Provenance not confirmed |
  | market | `1:100` | Provenance not confirmed |
  | walk | `1:120` | Provenance not confirmed |
  | person (traveller) | `1:139` | Source and licence not confirmed |
  | caregiver | `1:143` | Source and licence not confirmed |
  | phone | `1:136` | FD16 deferred |

  The new help screens reuse the approved help artwork. Details are in
  FRONTEND_AUDIT.md §11.
- **Localization.**
  - 533 keys, with EN/NE parity and none unused.
  - The 18 identical values are language names or placeholder-only
    patterns (L-5).
  - Terminology is consistent: caretaker/हेरचाहकर्ता, alert/सूचना,
    trip/journey/यात्रा, sign in/साइन इन, and no "caregiver" or "log in".
  - The native Nepali review is still pending.
- **UI consistency (code level).**
  - Every colour, font size and button height comes from `lib/theme`.
  - The only fixed size is in the debug-only foundation screen.
  - Buttons share one style, with 68 dp main buttons and a 48 dp minimum.
  - The new screens reuse `StatusMessageLayout`.
  - No confirmed inconsistency was found, so nothing else changed.
  - A visual comparison against Figma on a phone is still manual.

**Tests:** 543 pass (+78).
- `lifecycle_help_test` (21): lifecycle states in Android order, no
  restart, a pending speak cancelled, HELP for each role, T03 help content,
  320 dp/2× in EN/NE.
- `responsive_sweep_test` (56): 10 signed-out, 21 traveller and 20 caretaker
  routes.
  - Run at 320/412/480 dp × normal, 2× and Large text × EN/NE.
  - Checks: no layout error, no redirect, every button can be scrolled on
    screen and is ≥48 dp high, and the labelled and Android tap-target
    guidelines.
  - Plus sign-in and reset forms with a 300 px keyboard.
- The 3H.1 assistance test now expects the FD44 behaviour.
- Foundation test: error categories and their wording in both languages.
- Not covered by the sweep: journey steps, arrival and confirmation results
  (they need data from earlier screens; their module tests cover them).
- Mocked native services only: no claim about native speech, the dialler,
  TalkBack or device fonts.

**Gate:**
- Format clean (235 files), analysis clean, 543/543 tests, debug APK built.
- Changes only in `app/` and `docs/frontend/`.
- The only pubspec change is the version; the lockfile is unchanged; no
  backend file touched.

**Testing APKs** — `app/build/sarthi-testing/checkpoint-3i2a-build2/`:

| File | Size | SHA-256 |
|---|---|---|
| `sarthi-prototype-1.0.0-build2-3i2a-arm64-v8a.apk` | 19,712,598 bytes | `68c5e01c05e641e2240a77f0e73b2ebb18b00b09f7ac2bb93649686bfbef0fe8` |
| `sarthi-prototype-1.0.0-build2-3i2a-universal.apk` | 54,400,960 bytes | `8e39a6d18df51b7d2c7a0db5214b666803b6bb7bf037a10bb64cee7913b51eb0` |

- Both are release builds with the HTTPS placeholder define.
- versionCode 2, label "SARTHI", adaptive icon.
- Same debug certificate (`2038b4e4…`), so they install over build 1.
- Permissions: INTERNET only (plus AndroidX's internal receiver
  permission).
- `libapp.so` contains the placeholder and no localhost URL or debug
  routes. The one bare `localhost` token is a Dart runtime symbol, also in
  build 1.
- Only the four approved artwork images and the logo are bundled.
- The previous APKs are unchanged (checksums match).
- Built from the working tree (base `e77e7e7`).
- **Source commit `1600735`** (verified after the commit): a rebuild from
  the committed tree gave byte-identical contents for all 329 (ARM64) and
  333 (universal) files. Only the signature and archive metadata differ, as
  they do on every build. No new build was needed; the distributed files
  are unchanged.
- **Not launched (no device).**

**Outstanding:**
- Every Part 2 device check, including the new ones: launcher icon on
  device, speech on Home, T03 help.
- Native Nepali review; human safety review of the help wording.
- Artwork approvals (temporary Material icons stay until licensing is
  confirmed, FD44).

## 3I.2B record (27/11/2026) — UI finalization, build reproducibility and backend handover

- **Commit:** 3I.2A committed as `1600735` "feat: finalize frontend UI
  accessibility and branding" (FD44 approved in full). Tree clean after the
  commit.
- **UI status:** the planned frontend UI is implemented. Still pending:
  physical-device testing, TalkBack, artwork approval, native Nepali review,
  human safety validation and corrections found during integration.
- **Build 2 reproducibility:**
  - Build 2 was rebuilt from `1600735`. Every packaged file is identical to
    the distributed APKs; only the signature differs.
  - The source commit is recorded next to the checksums (`SOURCE.txt` and
    the tester guide).
  - No new build was needed. All seven earlier APKs still match their
    checksums.
- **Handover:** [FRONTEND_BACKEND_HANDOVER.md](FRONTEND_BACKEND_HANDOVER.md)
  is based on backend `main` at `a321be0`, read-only.
  - The backend now implements profile, preferences and linking (Phase 5).
    These are not yet verified by the backend's own gate.
  - 14 services are documented, with 12 coordination decisions and an
    integration order.
  - BACKEND_INTEGRATION_READINESS.md is marked as superseded for backend
    status.
- **New findings at `a321be0`:**
  - Link codes are `SAR-XXXX-XXXX`.
  - Invalid, expired and used codes return one error.
  - Unlinking uses the link id.
  - Linking never grants sharing; this conflicts with T10 at linking.
  - Linked-account responses carry no contact numbers (D52); this blocks
    Call.
  - 429 needs a new app result.
- **No integration started:** the app still uses only mocks.

## 3I.2B record (27/11/2026) — frontend contract alignment and integration foundation

**Checkpoint before this:** handover committed as `3603cd1`
"docs: add frontend backend integration handover"; tree clean. FD45 and the
contract recommendations approved by the student (27/11/2026); committed as
"feat: prepare frontend API integration and secure session foundation".
Open conditions (A1–A4, L1–L2, P1–P3) are recorded for explicit review in
BACKEND_CONTRACT_DECISIONS.md §0; a copyable coordination summary for Codex is
in §5. Still pending: physical-device testing, TalkBack, native Nepali
review, artwork approval and human safety validation.

**Backend (read-only):** `main` is still at `a321be0` (latest on every
branch; tree clean).

| Endpoints | Status |
|---|---|
| Health and readiness | Implemented and verified (73 foundation tests) |
| Auth (6), profile and preferences (4), linking (8) | Implemented, **not verified**: no automated tests yet; deferred by the backend README |
| Places, routes, journeys, alerts, history | Planned |
| Recovery, production registration, place requests, alerts outside a journey, contact numbers, sharing default, routes data, SMS and push | Blocked by unresolved requirements |

**Contract alignment:**
- Every mismatch now has a recommended resolution and an owner (handover
  §4).
- The decisions and the backend tasks for Codex are in
  [BACKEND_CONTRACT_DECISIONS.md](BACKEND_CONTRACT_DECISIONS.md): 9 student
  decisions and 10 backend items.
- No backend rule is overridden. The password rule (15 characters, ≤ 72
  bytes) is recommended for adoption, pending decision A1. D52 stays in
  force, and calling in backend mode is pending decision P1.

**Frontend changes (FD45, approved 27/11/2026):**
- **Integration modes.**
  - `AppMode` prototype, development or production, set by `SARTHI_MODE`.
    Prototype is the default and is unchanged for testers.
  - Backend modes refuse `.invalid` addresses and HTTP to anything except
    `localhost`.
  - Production mode needs a release build and a public HTTPS host.
  - `SarthiApp` never falls back to a mock in a backend mode: a missing
    service stops start-up with a configuration error.
- **API foundation.**
  - `ApiFailure` with 12 kinds, the stable code and `Retry-After`; it
    replaces `classifyError`.
  - `ApiClient`: envelope check, JSON headers, timeouts, auth with one
    retry, injectable transport, no logging, TLS checks unchanged.
  - Localized wording for every kind (7 new keys in EN and NE).
- **Session.**
  - `AuthTokens` is a strict parser of the token response and never prints
    a token.
  - `SecureTokenStore` keeps one session record in secure storage.
  - `AuthSessionManager`: restore, proactive refresh, a single-flight
    refresh, no loops, invalidation, sign-out with revocation.
  - `AuthApi` handles refresh and logout.
  - None of this is wired into the app yet.
- **Identifiers.** `IdentifierNormalizer` produces an email or E.164
  (Nepali local mobile numbers become `+977`). It is not used by screens
  yet.
- **Linking (independent corrections).**
  - The mock issues backend-format codes (`SAR-XXXX-XXXX`, Crockford
    Base32); entry ignores case, spaces, dashes and the prefix.
  - New `LinkCodeRateLimited` and `LinkRequestRateLimited` results with a
    calm wait message on L03 and L04.
  - The code hint is now `SAR-ABCD-1234`.

**Tests:**
- 570 of 570 pass (543 before, +27): `api_foundation_test` (25) and 2
  linking rate-limit screen tests.
- Updated expectations, for the new code format only: the code pattern in
  `unit_account_link_test` and `linking_test`, the unknown-code samples, a
  spoken-code case in `code_display_test`, and the classifier test in
  `application_foundation_test`, which now uses `ApiFailure`.

**Gate:**
- Format clean (241 files); analysis clean; debug APK built.
- No dependency change: pubspec and lockfile unchanged.
- No secrets; changes only in `app/` and `docs/frontend/`.
- All seven earlier APKs still match their checksums. No new APK was built
  (the prototype behaviour for testers is unchanged).

**Not done (by design):** no endpoint connected, no backend file changed,
nothing started for 3I.2C.

## Phase 3I.2C — backend integration completed through Phase 6 (28/11/2026)

- Backend-connected mode now uses real authentication, profile/preferences,
  linking, destinations, selected-caretaker requests and verified route reads.
- Prototype mode remains mock-only. Journey, realtime and alert services remain
  explicitly unavailable in backend mode.
- Device language and text size still work before sign-in; signed-in changes
  are also persisted through the supported account preferences.
- A new accessible display-name action updates the server and current session.
- Place-request fulfilment is one backend transaction. The prototype retains
  its existing local save-then-close behavior.
- Honest limitations: custom destination categories are not persisted; route
  origin uses saved Home; structured bus/transfer/walk metrics are unavailable.
- Gate: format and analysis clean; 573 ordinary tests plus two live HTTP tests
  pass; the development APK built, installed and launched on Android 14.
