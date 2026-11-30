# Frontend audit and integration readiness (Phase 3I.1)

Audit date: 27/11/2026. Code: `feature/frontend` at `fd9c5ca` (Phase 3H.3).
This is an audit checkpoint: apart from two outdated rows in PROGRESS.md, no
code or behaviour was changed.

**Companion documents**

| Document | Contents |
|---|---|
| [FIGMA_COVERAGE_MATRIX.md](FIGMA_COVERAGE_MATRIX.md) | Every frame and component |
| [BACKEND_INTEGRATION_READINESS.md](BACKEND_INTEGRATION_READINESS.md) | Service-by-service inventory |
| [FINAL_TESTING_CHECKLIST.md](FINAL_TESTING_CHECKLIST.md) | Test audit and manual checklist |

## How this audit was done

**Evidence**

| Kind of evidence | What it covered |
|---|---|
| Read-only | Figma page metadata (`0:1`, all 117 frames and components) |
| Code reading | Router (65 routes), all screens, services, mocks, models, ARB files |
| Automated | The 465 tests, ARB parity script, hard-coded-string search, a scan of every screen for an exit action |
| Read-only, from `main` at `b3b859b` | Backend docs: `backend/AUTH_API.md`, `backend/ARCHITECTURE.md`, `backend/src/routes`, `database/DATA_DICTIONARY.md`, migrations 001–016 |

**Not done**
- No physical Android device was available. Nothing in this audit is a device,
  TalkBack, native speech or native dialler result.
- The Figma comparison is based on structure and records. No screen-by-screen
  visual comparison on a phone was made.

## 1. Implementation status

| Area | Status | Evidence |
|---|---|---|
| Welcome, role choice | Built | onboarding tests |
| Registration, sign-in, recovery screens | Built on a mock; recovery honestly "not available" | sign_in, register, password_recovery tests |
| Traveller dashboard, new place, requests, history | Built | traveller_home, traveller_requests_trips tests |
| Caretaker dashboard, tools, profile, traveller choice | Built | caretaker tests |
| Saved places CRUD, place requests | Built | caretaker_places tests |
| Linking, consent, connected accounts, unlinking | Built | linking, unlink, integration tests |
| Route choice and overview | Built; **no verified route data** | route tests |
| Step guidance, lifecycle, practice | Built (practice is the only real content on a phone) | journey and journey_lifecycle tests |
| HELP and assistance, caretaker alerts | Built (in-app alerts only) | assistance and caretaker_monitoring tests |
| Listen (TTS), Call (dialler) | Built behind interfaces; **fakes in tests** | speech_call tests |
| Settings, language, text size, sharing default, SMS preference, sign-out | Built | settings tests |
| Backend connection | **None**. Only transport config (`ApiClient`), and the token store holds an access token only | — |

**Overall:** the frontend implementation for Phases 3B–3H is complete against
the agreed scope. The app is mock-only:
- data lives in memory until the app closes;
- both roles must use the same phone;
- there are no real routes.

Every device milestone (2–5) is still outstanding.

## 2. Figma coverage and design deviations

- All 117 frames are accounted for: 65 implemented, 16 consolidated, 25
  data-driven, 7 localized, 4 omitted by decision (T02, H04, H05, E09).
- No frame lacks a screen, and no unapproved deviation was found. Details are
  in the coverage matrix.
- **Missing interaction:** T03 "Ask caregiver for help". FD28 moved it to 3H,
  but 3H did not deliver it. See M-5.
- **Visual inconsistencies:**
  - Seven artwork items still show temporary Material icons (FD20, FD16): home,
    centre, market, walk, person, caregiver, phone. See M-2.
  - The Android launcher shows the default Flutter icon and the label "sarthi"
    (lowercase). See M-1.
- **Typography, spacing and colour** come from one theme:
  - FD11: 24 dp body, 34 dp headings;
  - FD13: bold burgundy step labels;
  - gold primary with dark text.

  No screen-specific overrides that break the design system were found.

## 3. Navigation audit

**Exits from every screen**
- Every screen folder has at least one exit (Back, Home, Cancel, Done or a
  `pop`/`go`), except the three root screens: Welcome, D01 and C06.
- Ten result screens use `PopScope` so system Back goes to a safe place
  instead of repeating an action: registered, password changed, link sent,
  place saved or changed, request closed, alert seen, help sent, place request
  sent, link result. The journey step screen confirms before leaving a trip.

**Guards**
- Unknown links go to `page_not_found`.
- Role guards send travellers away from caretaker routes and the reverse;
  tests cover this, including the new settings routes.
- Signed-out users go to sign-in.
- Caretaker routes for one traveller need a chosen, linked traveller.

**Placeholders and stale data**
- The last placeholder, "Not ready" Settings, was removed in 3H.3. No
  remaining route leads to a placeholder.
- Detail screens reload when GoRouter reuses them for another id: Y02, C18,
  C09, X01, request detail, call.
- Profiles and lists reload after the linking and place screens.

**Back behaviour**
- Back is consistent: in-app Back pops when possible, otherwise it goes to the
  role's parent screen (settings → home, sub-settings → settings).
- System Back on D01 or C06 closes the app, which is standard Android
  behaviour. L-3 tracks it for participant testing.

**Dead ends**
- None found in code.
- One situational gap: a traveller who cannot sign in has no HELP action,
  because HELP is inactive before sign-in. See M-5.

**Workflow coverage by automated tests**

| Workflow | Tested | Notes |
|---|---|---|
| Welcome → role → sign-in / register / recovery | Yes | — |
| Dashboards, profiles, tools | Yes | — |
| Linking, consent, unlinking (two accounts, one app) | Yes | One 13-step integration test |
| Saved places and place requests | Yes | — |
| Route selection | Yes | With test-fixture routes only |
| Practice and journey lifecycle | Yes | — |
| HELP and assistance, alerts, history | Yes | — |
| Listen and Call | Yes | With fakes |
| Settings and sign-out | Yes | — |

## 4. Functional and accessibility audit

Each row says whether the result comes from automated checks or still needs a
device.

| Check | Automated result | Device status |
|---|---|---|
| EN/NE localization coverage | 519 keys in each ARB, none missing either way; 18 keys identical in both languages, all intentional (brand, "English"/"नेपाली", format-only strings) | Nepali wording is AI-drafted and needs native review (H-3) |
| Hard-coded user-facing strings | None in screens or widgets. `ApiClient.describeError` has 5 English strings; it is unused today, but must be localized before integration (M-3). Debug-only screens are excluded. | — |
| Screen-reader semantics | Labels on icons and buttons; MergeSemantics rows; selected state on options; Android tap-target, labelled-target and contrast guidelines asserted on most screens | TalkBack walkthrough **not done** |
| Button sizes | Main 68 dp, secondary 56 dp, menu rows ≥68 dp; guideline tests pass | Not measured on device |
| Large text | Large text adds 20% to the system scaling and never reduces it. New 3H.3 screens are tested at 320 dp and 2× with Large on, in both languages; earlier modules have their own 320 dp/2× tests | Largest system font **not checked** on a device; there is no single full-app sweep yet (M-9) |
| Colour contrast | `textContrastGuideline` passes; no white text on gold; status is never shown by colour alone (icons and ticks) | — |
| Loading, empty, error, retry | Every service call has loading, empty and error states with Try again (profiles, dashboards, places, history, alerts, routes, trusted caretakers) | — |
| Duplicate submissions | Locks on sign-in, register, recovery, link, place save/remove, help send and call (double tap opens once) | — |
| Stale route ids and cached data | `didUpdateWidget` reloads; per-call link checks; removed links refused at once | — |
| Account data isolation | Services filter by account; sharing and SMS preferences keyed by account id; tests cover two accounts | Server-side enforcement is a backend dependency |
| Consent and authorization | Approval before link; T10 consent; sharing per journey with default; step details sent with HELP only with consent when sharing is off; every caretaker read and write checks the active link | Server-side enforcement is a backend dependency |
| Practice isolation | Practice publishes nothing, raises no alert, records no trip and never dials (tests) | — |
| Speech cancellation | Stops on navigation, language change, journey step/phase change, sign-out | **Not stopped when the app goes to background** (no lifecycle observer, M-4); native TTS not verified |
| Phone calling | `tel:` hand-off; number only for an active link; checked again before dialling; honest messages | Native dialler **not verified** |
| Preference persistence | Language, text size, sharing default, SMS persist across restarts (unit test); failures keep the old value | Not checked on device |
| Session persistence | In memory (FD29): closing the app signs out | By design until Phase 4 integration |

## 5. Missing or incomplete functionality

1. **Backend integration for all features (H-5).** Only `/api/auth` exists in
   the backend, and the app does not call it yet.
2. **Verified route data (H-1).** Real journeys cannot be taken yet.
3. **Refresh-token storage and rotation, 401 handling and persisted session (H-4).**
4. **Password and identifier rules aligned with the backend contract (H-2).**
5. **Remote alert delivery, SMS, push notifications.** These need the backend;
   the UI is honest about what it can do.
6. **Password recovery delivery.** The backend defers it; the UI already says
   "not available".
7. **T03 "Ask caregiver for help" (M-5).**
8. **Approved artwork for seven illustrations, and the launcher icon and label
   (M-1, M-2).**
9. **Speech lifecycle handling when the app is backgrounded (M-4).**
10. **Journey resume after the app process ends (M-7).**

## 6. Backend integration readiness (summary)

See BACKEND_INTEGRATION_READINESS.md for the full inventory.

**Ready**
- Every feature already sits behind an `abstract interface class` with sealed
  result types. API-backed services can replace the mocks in `app.dart`
  without changing screens (FD8, FD25).

**Documented contract**
- Authentication only: `POST /api/auth/register`, `/login`, `/refresh`,
  `/logout`, `/logout-all`, `GET /api/auth/me`.

**Schema without endpoints**
- links, places, routes and steps, journeys and events, sharing consents,
  alerts and recipients, preferences.

**Contract gaps found**
- Password minimum: 8 in the app, 15 in the backend.
- Mobile numbers: the backend needs E.164.
- Only the access token is stored; refresh is missing.
- Alerts require `journey_id`, but HELP can be sent outside a journey.
- No column for the sharing default.
- The place "kind" and route step kinds need mapping.
- `place_requests` is a future table.

## 7. Prioritized issues

**Critical**

| ID | Issue | Impact | Recommended action |
|---|---|---|---|
| C-1 | No build has run on a physical Android device. Every result is from widget tests with fakes. | The assessment requires a working app on a real device and 5–10 participants. Native speech, dialler, TalkBack, fonts, performance and the release start-up are unverified. | Install the 3H.3 ARM64 APK on a phone and run FINAL_TESTING_CHECKLIST.md before participant sessions. |

**High**

| ID | Issue | Impact | Recommended action |
|---|---|---|---|
| H-1 | No verified route data; MockRouteService is empty. | Core journeys (J, O, R) can only be shown through Practice. | Collect and verify routes, then add the route API, or approve clearly labelled sample routes. |
| H-2 | Credential rules differ from AUTH_API.md: password ≥8 in the app vs 15–72 UTF-8 bytes plus a blocklist in the backend; mobile `^\+?[0-9]{7,15}$` vs canonical E.164; the backend error codes (`PASSWORD_TOO_SHORT`, `PASSWORD_COMPROMISED`, `ACCOUNT_IDENTIFIER_EXISTS`, `LOGIN_RATE_LIMITED`) are not mapped to UI messages. | Registration would fail after integration, with unclear messages. | Align the validator and messages (EN/NE); normalize Nepali mobile numbers to +977; map the error codes. |
| H-3 | Nepali strings are AI-drafted and not reviewed by a native speaker. | Participants may be confused by wrong or unnatural Nepali. | Native-speaker review of `app_ne.arb` before participant testing. |
| H-4 | Session model is incomplete for the backend: `SecureTokenStore` keeps only an access token; no refresh token, rotation, expiry or 401 retry; session in memory. | Users would be signed out every 15 minutes or on restart; refresh reuse revokes the token family. | Add refresh storage in secure storage, a single-flight refresh interceptor and session restore via `/me`. |
| H-5 | No feature endpoints beyond auth exist in the backend; the app calls no API. | No cross-device linking, monitoring or alerts; data is lost when the app closes. | Backend phases for links, places, routes, journeys and alerts; then API-backed services one at a time. |
| H-6 | `alerts.journey_id` is NOT NULL, but the app sends HELP and "I feel lost" outside a journey (D01, any screen). | Some HELP requests could not be stored by the backend. | Backend decision: allow a null journey for help alerts, or a separate assistance table. |

**Medium**

| ID | Issue | Recommended action |
|---|---|---|
| M-1 | Launcher shows the default Flutter icon and the label "sarthi". | Generate launcher icons from the approved logo (no package needed) and set the label to "Sarthi", with approval. **Resolved in 3I.2A** (logo icons, adaptive; label "SARTHI" as requested); device check pending. |
| M-2 | Seven artwork items are temporary icons (home, centre, market, walk, person, caregiver, phone). | Confirm their provenance and approve them, or replace them. |
| M-3 | `ApiClient.describeError` returns English strings. | Return error categories and localize in the UI before integration. **Resolved in 3I.2A** (`ApiErrorKind` + localized labels). |
| M-4 | Speech continues if the app is backgrounded (home button, incoming call). | Stop speech on `AppLifecycleState.paused`/`hidden`; check on a device. **Resolved in 3I.2A** (every non-resumed state; tested with fakes); device check pending. |
| M-5 | T03 lacks "Ask caretaker for help"; HELP is inactive before sign-in. | Decide on honest offline guidance (ask a nearby trusted adult; Sarthi cannot contact anyone before sign-in). **Resolved in 3I.2A** (general help, FD44 proposed); human safety review pending. |
| M-6 | Testing builds are all versionName 1.0.0, versionCode 1. | Bump the version for each tester build, with approval; meanwhile identify builds by file name and checksum. **Resolved in 3I.2A** (1.0.0+2; policy in FD44). |
| M-7 | Journey state is in memory; the app process ending loses the trip. | Design journey resume with `journeys` and `journey_events` (idempotency keys) at integration. |
| M-8 | Model mapping gaps with the schema: PlaceKind vs `places` (no kind; `image_ref`); StepKind vs `step_type` (`wait`, `alight`, `arrive`); `delayed`/`waiting` vs `status` plus `delay_reported`; AlertKind `runningLate` vs `delay`; no sharing-default column. | Agree mapping and columns with the backend (see the readiness document). |
| M-9 | No single full-app 320 dp/2× sweep (3I acceptance criterion). | Add a sweep test in 3I.2. **Resolved in 3I.2A** (`responsive_sweep_test`, 56 tests). |
| M-10 | PROGRESS.md still listed `common/not_ready/` and "L08 folded into C06". | **Fixed in this checkpoint (records only).** |

**Low**

| ID | Issue | Recommended action |
|---|---|---|
| L-1 | HELP is visible but inactive on caretaker screens and before sign-in. | Decide to hide it, or explain it, for those cases. **Resolved in 3I.2A** (guidance screens for both cases). |
| L-2 | FD16 (phone artwork panel) still deferred. | Resolve together with M-2. |
| L-3 | System Back on D01/C06 closes the app. | Observe in participant testing; no change unless it causes confusion. |
| L-4 | Language and text size are device-wide, while `user_preferences` stores `locale` and `large_text_enabled` per user. | Decide the sync direction at integration. |
| L-5 | 18 ARB keys are identical in EN/NE. | Confirm in the Nepali review (all appear intentional). |

## 8. Automated verification at this checkpoint

**Code state:** `dart format` clean, `flutter analyze` "No issues found",
465/465 tests passed, debug APK built.

**Scope:**
- The only change since `fd9c5ca` is documentation, under `docs/frontend/`.
- No package changes: `pubspec.yaml` and `pubspec.lock` are untouched.

See PROGRESS.md "3I.1 record" for the exact run.

## 9. Recommended sequence for Phase 3I.2

1. **Device milestone first (C-1).** Install the 3H.3 ARM64 APK and run
   FINAL_TESTING_CHECKLIST.md sections A–D. Fix only what the device shows.
2. **Accessibility and robustness fixes that need no new dependency:**
   - stop speech on app background (M-4);
   - full-app 320 dp/2× sweep test (M-9);
   - localized API error categories (M-3).
3. **Student decisions, then small changes:**
   - T03 help wording (M-5);
   - launcher icon and label (M-1);
   - version bump policy (M-6);
   - artwork approval (M-2, L-2);
   - HELP visibility for caretakers (L-1).
4. **Nepali native review (H-3),** then update `app_ne.arb`.
5. **Integration preparation, without connecting to production:**
   - align credential rules and error-code mapping (H-2);
   - design the refresh-token store and session restore (H-4);
   - agree on H-6, M-7 and M-8 with the backend phase.
6. **Re-run the gate, build a new testing APK and repeat the device checklist.**
   Participant sessions start only after the device checklist passes.

## 10. 3I.2A resolution status (27/11/2026)

**Resolved in code:**

| Finding | What was done |
|---|---|
| M-1 | SARTHI launcher icon and the label "SARTHI" |
| M-3 | Network errors returned as categories and shown in the app language |
| M-4 | Speech stops when the app leaves the screen |
| M-5 | T03 help and HELP before sign-in |
| M-6 | Version 1.0.0+2 |
| M-9 | Full responsive sweep test |
| L-1 | HELP for caretakers and before sign-in |

M-10 was already fixed in 3I.1.

**Still open:**

| Kind | Findings |
|---|---|
| Critical | C-1 |
| High | H-1 to H-6 (backend, route data, Nepali review) |
| Medium | M-2 (artwork, see §11), M-7, M-8 |
| Low | L-2 to L-5 |

The 3I.2A records are in PROGRESS.md and FD44.

## 11. Artwork review (3I.2A)

No approval for these items is recorded in DECISIONS.md. All seven stay in
the ignored `pending-assets/` folder and keep their Material icons. None is
bundled; the release APK contains only `place`, `bus`, `done`, `help` and
the logo.

| Artwork | Figma | Fallback icon | Where it appears | Needs |
|---|---|---|---|---|
| home | `1:46` | `home_outlined` | Saved-place pictures for the "home" kind: D01 picture cards, J01, C12, C13/X01 kind picker | Provenance confirmed (it resembles a published emoji style), or a replacement |
| centre | `1:85` | `school_outlined` | Same, for the "centre" kind | Same |
| market | `1:100` | `storefront_outlined` | Same, for the "market" kind | Same |
| walk | `1:120` | `directions_walk` | Walking steps (J03), practice intro | Same |
| person | `1:139` | `person_outline` | S02 role card, registration, C06, L05, L07, journey steps | Source and licence confirmed |
| caregiver | `1:143` | `family_restroom` | S02 role card, registration, T10, N02, journey sharing screen, H02 | Source and licence confirmed |
| phone | `1:136` | `phone_in_talk_outlined` | Call screen, forgot password, reset code | The above, plus the FD16 panel decision (white artwork on white panels) |

**Reused approved artwork:** the new general and caretaker help screens use
the approved `help` artwork at the standard 140 dp panel size.
