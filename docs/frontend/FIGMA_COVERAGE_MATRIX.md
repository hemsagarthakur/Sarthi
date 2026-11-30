# Figma coverage matrix (Phase 3I.1)

Audit date 27/11/2026, code at commit `fd9c5ca` (Phase 3H.3). The source is the
Figma file "Sarthi — Assignment 1 Complete Prototype". It was read once, read-only,
through its page metadata (`0:1`).

The page holds:
- 117 screen frames;
- 22 reusable nodes: 12 artwork, 5 buttons, 1 card, 1 field, 1 row and 2 profile
  frames counted below;
- 1 notes frame.

Every frame ID below comes from that metadata. Screen IDs (S01, J03, …) follow
`docs/design/screens.md`.

**Status key**

| Status | Meaning |
|---|---|
| **Implemented** | A screen exists for this frame and automated tests cover it. |
| **Consolidated** | Shown by a shared screen or state, as approved in a decision. |
| **Data-driven** | Uses the shared journey screens; real content needs verified route data. |
| **Localized** | Not a separate screen; the same screens show Nepali text. |
| **Omitted** | Intentionally not built, as approved in a decision. |
| **Missing** | Planned but not built. |

"Device check" is never implied: no screen has been verified on a physical
phone (see FINAL_TESTING_CHECKLIST.md).

## Start and traveller account (S, T) — 12 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| S01 | `1:160` | start · Sarthi logo | `onboarding/welcome/` (adds visible Start button) | Implemented | FD24 |
| S02 | `1:208` | role · Who are you? | `onboarding/role_choice/` | Implemented | — |
| T01 | `1:256` | login · Welcome back | `authentication/sign_in/` (traveller) | Implemented | FD9, FD26 |
| T02 | `1:295` | password · Enter your password | Sample-account demo; real sign-in uses T01 only | Omitted | FD23, FD27 |
| T03 | `1:333` | password-error · Try again | `authentication/sign_in_failed/` — Try again, Ask a caretaker for help (→ `common/general_help/`), Forgot password? | Implemented (3I.2A) | FD44 proposed: guidance only; nothing sent before sign-in |
| T04 | `1:370` | register · Create your account | `authentication/register/` (real form, no sample fill) | Implemented | FD23, FD27 |
| T05 | `1:407` | register-check · Check your details | `authentication/register_review/` | Implemented | FD27 |
| T06 | `1:441` | reset · Reset password | `authentication/forgot_password/` (honest "not available" from mock) | Implemented | FD28 |
| T07 | `1:478` | code · Check your phone | `authentication/reset_code/` | Implemented | FD27 |
| T08 | `1:517` | code-resent · A new code is ready | Inline note on T07 | Consolidated | FD27 |
| T09 | `1:553` | new-password · Create a password | `authentication/new_password/` | Implemented | FD27 |
| T10 | `1:589` | consent · Share with Mum? | `traveller/share_consent/` (shown after approving a link) | Implemented | FD36 |

There are also two screens with no frame: `registered/` and `password_changed/` (FD21).

## Traveller home and new place (D, N) — 4 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| D01 | `1:627` | home · Where are you going? | `traveller/home/` (saved places, New place, Practice, Recent trips, Settings, profile button) | Implemented | FD30, FD32 |
| N01 | `1:686` | places · Choose a new place | `traveller/new_place/` | Implemented | FD30 |
| N02 | `1:725` | request · Ask Mum for a place | `traveller/place_request/` (no-caretaker and pending states) | Implemented | FD31 |
| N03 | `1:763` | request-done · Request sent | `traveller/place_request_sent/` | Implemented | FD31 |

## Main journey (J) — 8 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| J01 | `1:799` | routes · Choose your route | `traveller/route_choice/` | Implemented | FD38 |
| J02 | `1:839` | overview · Your trip to the Centre | `traveller/route_overview/` (+ sharing status, 3H.3) | Implemented | FD38, FD40, FD43 |
| J03 | `1:873` | walk · Walk to the bus stop | `traveller/journey_step/` | Implemented | FD39 |
| J04 | `1:924` | board · Take the blue microbus | `traveller/journey_step/` | Implemented | FD39 |
| J05 | `1:964` | ride · Get off at Ratnapark | `traveller/journey_step/` + `assist/` (missed stop) | Implemented | FD39, FD41 |
| J06 | `1:1004` | last-walk · Walk to the Centre | `traveller/journey_step/` + `assist/` (cannot find) | Implemented | FD39, FD41 |
| J07 | `1:1077` | arrived · You have arrived! | `traveller/journey_step/` (arrival view) | Implemented | FD39, FD40 |
| J08 | `1:1115` | arrival-sent · Mum has been told | A line on J07, only when sharing is on and the service confirmed the update | Consolidated | FD40 |

## Problems, help and pause (P, H, B) — 10 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| P01 | `1:1151` | delay · The bus is late | `journey_step/` delayed view | Implemented | FD40 |
| P02 | `1:1190` | waiting · Wait at the bus stop | `journey_step/` waiting view | Implemented | FD40 |
| H01 | `1:1230` | lost · Stay in a safe place | `traveller/assist/` (lost, missed stop, cannot find, ask for help) | Implemented | FD41 |
| H02 | `1:1269` | help · Help is here | `traveller/help/` | Implemented | FD41 |
| H03 | `1:1309` | call · Calling Mum | `common/call/` (real dialler hand-off, no demo controls) | Implemented | FD42 |
| H04 | `1:1348` | answered · Talk to Mum | — (the app cannot know a call outcome) | Omitted | FD42 |
| H05 | `1:1384` | no-answer · No answer yet | — (same reason) | Omitted | FD42 |
| H06 | `1:1421` | help-sent · Help request sent | `traveller/help_sent/` | Implemented | FD41 |
| B01 | `1:1459` | pause · Take a break | `journey_step/` paused view | Implemented | FD40 |
| B02 | `1:1496` | cancel · End this trip? | `traveller/journey_end/` (also before sign-out during a trip) | Implemented | FD40, FD43 |

## Traveller history (Y) — 2 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| Y01 | `1:1533` | history · Recent trips | `traveller/trip_history/` | Implemented | FD31 |
| Y02 | `1:1569` | history-detail · Trip completed | `traveller/trip_detail/` | Implemented | FD31 |

## Traveller settings (E) — 9 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| E01 | `1:1605` | settings · Your settings | `traveller/settings/` | Implemented | FD43 |
| E02 | `1:1644` | text-size · Large text is on | `common/text_size/` (Standard / Large) | Implemented | FD43 |
| E03 | `1:1680` | contact · Your caregiver | `traveller/trusted_caretakers/` (real links; no phone editing) | Implemented | FD43 |
| E04 | `1:1720` | sharing · Share your journey | `traveller/journey_sharing/` (in trip) + `traveller/sharing_settings/` (default) | Implemented | FD40, FD43 |
| E05 | `1:1760` | share-on · Sharing is on | Status line on E04 | Consolidated | FD40 |
| E06 | `1:1796` | share-off · Sharing is off | Status line on E04 | Consolidated | FD40 |
| E07 | `1:1832` | logout · Sign out? | `common/sign_out/` (both roles) | Implemented | FD43 |
| E08 | `1:1869` | language · Choose your language | `common/settings_language/` (both roles) | Implemented | FD43 |
| E09 | `1:1920` | listen · Listen to this step | Listen speaks directly; no screen | Omitted | FD42 |

## Caretaker (C) — 22 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| C01 | `1:1952` | c-login · Caregiver sign in | `authentication/sign_in/` (caretaker) | Implemented | FD22 |
| C02 | `1:1992` | c-register · Caregiver account | `authentication/register/` (caretaker) | Implemented | FD27 |
| C03 | `1:2030` | c-link · Link with Anish | `caretaker/enter_code/` (L04) | Consolidated | FD36 |
| C04 | `1:2067` | c-pending · Waiting for permission | `caretaker/link_sent/` + "Waiting" row on L02 | Consolidated | FD36 |
| C05 | `1:2105` | c-declined · Permission declined | "Not approved" row on L02 | Consolidated | FD36 |
| C06 | `1:2140` | c-home · Anish's journey | `caretaker/dashboard/` (chooser, no-journey, loading, failure) | Implemented | FD33, FD35 |
| C07 | `1:2184` | c-more · Caregiver tools | `caretaker/tools/` | Implemented | FD33 |
| C08 | `1:2221` | c-progress · Journey progress | `caretaker/journey_progress/` | Implemented | FD35 |
| C09 | `1:2255` | c-alerts · Anish needs help | `caretaker/alert_detail/` (+ alert list, no frame) | Implemented | FD35 |
| C10 | `1:2294` | c-ack · Anish knows you saw it | `caretaker/alert_seen/` (no claim the traveller was told) | Implemented | FD35 |
| C11 | `1:2332` | c-call · Calling Anish | `common/call/` | Implemented | FD42 |
| C12 | `1:2367` | c-places · Saved places | `caretaker/saved_places/` | Implemented | FD34 |
| C13 | `1:2406` | c-add · Add a place | `caretaker/add_place/` (real form) | Implemented | FD34 |
| C14 | `1:2443` | c-preview · Check the place | `caretaker/check_place/` | Implemented | FD34 |
| C15 | `1:2516` | c-saved · Library saved | `caretaker/place_saved/` | Implemented | FD34 |
| C16 | `1:2552` | c-new-places · Saved places | C12 after a save | Consolidated | FD34 |
| C17 | `1:2591` | c-history · Journey history | `caretaker/journey_history/` | Implemented | FD35 |
| C18 | `1:2625` | c-history-detail · Centre trip complete | `caretaker/journey_trip/` | Implemented | FD35 |
| C19 | `1:2661` | c-settings · Caregiver settings | `caretaker/settings/` | Implemented | FD43 |
| C20 | `1:2698` | c-sms · SMS updates | `caretaker/sms_settings/` (stored preference only) | Implemented | FD43 |
| C21 | `1:2737` | c-sms-on · SMS updates on | Status line on C20 | Consolidated | FD43 |
| C22 | `1:2773` | c-sms-off · SMS updates off | Status line on C20 | Consolidated | FD43 |

There are also four caretaker request screens with no frame: `place_requests/`,
`place_request_detail/`, `close_request/` and `request_closed/` (FD34).

## Place edit and remove (X) — 10 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| X01 | `1:3981` | c-edit-home · Edit home | `caretaker/edit_place/` (one screen, place as parameter) | Implemented | FD7, FD34 |
| X04 | `1:4093` | c-edit-centre · Edit centre | same | Consolidated | FD7, FD34 |
| X07 | `1:4205` | c-edit-market · Edit market | same | Consolidated | FD7, FD34 |
| X02 | `1:4020` | c-remove-home · Remove home? | `caretaker/remove_place/` | Implemented | FD34 |
| X05 | `1:4132` | c-remove-centre · Remove centre? | same | Consolidated | FD34 |
| X08 | `1:4244` | c-remove-market · Remove market? | same | Consolidated | FD34 |
| X03 | `1:4057` | c-removed-home · Place removed | `caretaker/place_changed/` (removed) | Implemented | FD34 |
| X06 | `1:4169` | c-removed-centre · Place removed | same | Consolidated | FD34 |
| X09 | `1:4281` | c-removed-market · Place removed | same | Consolidated | FD34 |
| X10 | `1:4317` | c-updated · Place updated | `caretaker/place_changed/` (updated) | Implemented | FD34 |

## Other destinations (O) — 18 frames

These all use J01/J02/`journey_step/` driven by `TravelRoute` data (FD7, FD38).
**No verified route data exists**, so on a phone these journeys cannot be
taken yet; only Practice shows steps (FD39). Figma's routes are sample data
(AGENTS.md).

| IDs | Nodes | Destination | Status |
|---|---|---|---|
| O01–O06 | `1:2809`, `1:2848`, `1:2899`, `1:2939`, `1:2979`, `1:3018` | Home (overview, walk, board, ride, last walk, done) | Data-driven — needs verified routes |
| O07–O12 | `1:3055`, `1:3104`, `1:3155`, `1:3195`, `1:3235`, `1:3284` | Market | Data-driven — needs verified routes |
| O13–O18 | `1:3331`, `1:3404`, `1:3455`, `1:3495`, `1:3535`, `1:3608` | Library | Data-driven — needs verified routes |

## Alternative routes (R) — 7 frames

| ID | Node | Figma name | Implementation | Status |
|---|---|---|---|---|
| R01 | `1:3679` | fast-overview · Faster route | J02 with a fastest route | Data-driven |
| R02 | `1:3719` | fast-walk · Walk to your stop | `journey_step/` | Data-driven |
| R03 | `1:3770` | fast-board · Take your microbus | `journey_step/` | Data-driven |
| R04 | `1:3941` | fast-change · Change at Tripureshwor | `journey_step/` (transfer step) | Data-driven |
| R05 | `1:3810` | short-overview · Less walking | J02 with a less-walking route | Data-driven |
| R06 | `1:3850` | short-walk · Walk to your stop | `journey_step/` | Data-driven |
| R07 | `1:3901` | short-board · Take your microbus | `journey_step/` | Data-driven |

## Nepali journey (NP) — 7 frames

| ID | Node | Figma name | Status |
|---|---|---|---|
| NP01 | `1:4353` | np-home · कहाँ जाने? | Localized (D01 in Nepali) |
| NP02 | `1:4390` | np-overview · केन्द्र जाने यात्रा | Localized (J02) |
| NP03 | `1:4463` | np-walk · बस स्टपसम्म हिँड्नुहोस् | Localized (`journey_step/`) |
| NP04 | `1:4514` | np-board · नीलो माइक्रोबस चढ्नुहोस् | Localized |
| NP05 | `1:4554` | np-ride · रत्नपार्कमा ओर्लनुहोस् | Localized |
| NP06 | `1:4594` | np-last · केन्द्रसम्म हिँड्नुहोस् | Localized |
| NP07 | `1:4667` | np-done · तपाईं आइपुग्नुभयो | Localized |

Step instructions in Nepali must come from route data (`route_steps.instruction_ne`).
UI strings are AI-drafted and **await native-speaker review** (audit issue H-3).

## Profiles and linking (L) — 8 frames

| ID | Node | Figma name | Implementation | Status | Decision |
|---|---|---|---|---|---|
| L01 | `76:2636` | profile · Traveller account | `traveller/profile/` | Implemented | FD32 |
| L02 | `76:2655` | profile · Caretaker account | `caretaker/profile/` | Implemented | FD33 |
| L03 | `76:2674` | link · Traveller linking code | `traveller/link_code/` (no Share button, no demo code) | Implemented | FD36 |
| L04 | `76:2688` | link · Enter traveller code | `caretaker/enter_code/` | Implemented | FD36 |
| L05 | `76:2700` | link · Waiting for approval | `caretaker/link_sent/` | Implemented | FD36 |
| L06 | `76:2708` | link · Approve caretaker | `traveller/link_approve/` | Implemented | FD36 |
| L07 | `76:2720` | link · Accounts connected | `traveller/link_result/` (approved / declined) | Implemented | FD36 |
| L08 | `77:2691` | c-traveller · Maya sample | `common/connected_account/` (both roles) | Implemented | FD37 |

There are also two unlinking screens with no frame: `common/unlink_confirm/` and
`common/unlinked/` (FD37).

## Totals (117 screen frames)

| Status | Frames | IDs |
|---|---|---|
| Implemented (own screen or view) | 65 | S01–S02, T01, T03–T07, T09–T10, D01, N01–N03, J01–J07, P01–P02, H01–H03, H06, B01–B02, Y01–Y02, E01–E04, E07–E08, C01–C02, C06–C15, C17–C20, X01–X03, X10, L01–L08 |
| Consolidated into another screen or state | 16 | T08, J08, E05, E06, C03, C04, C05, C16, C21, C22, X04–X09 |
| Data-driven (needs verified route data) | 25 | O01–O18, R01–R07 |
| Localized (Nepali; same screens) | 7 | NP01–NP07 |
| Omitted by approved decision | 4 | T02, H04, H05, E09 |
| **Total** | **117** | |

No frame lacks a screen. T03's "Ask caregiver for help" action was added in
3I.2A (guidance only, FD44), so no action is missing.

## Components and artwork (not screens)

| Node | Name | Implementation | Status |
|---|---|---|---|
| `1:144` | Button / primary | `SarthiButton` primary (gold, dark text) | Implemented |
| `1:146` | Button / secondary | `SarthiButton` secondary | Implemented |
| `1:148` | Button / help | `ListenHelpRow` HELP | Implemented |
| `1:150` | Button / listen | `ListenHelpRow` Listen (+ Stop state) | Implemented |
| `1:152` | Button / route | `SarthiButton` route variant | Implemented |
| `1:154` | Card / Destination | `PictureCard`, `PictureCardGrid` | Implemented |
| `75:2641` | Field / account credential | `LabelledTextField` | Implemented |
| `76:2633` | Row / linked person | `LinkedPersonRow` | Implemented |
| `1:41` | Original artwork / logo | `assets/images` logo (header, S01); Android launcher icon (3I.2A) | Implemented |
| `1:103`, `1:126`, `1:130`, `1:133` | place, bus, done, help | Original PNG assets | Implemented |
| `1:46`, `1:85`, `1:100`, `1:120` | home, centre, market, walk | Temporary Material icons; PNGs held in `pending-assets/` (provenance unconfirmed) | **Pending approval** (FD20) |
| `1:136` | phone | Temporary icon; white-on-white in Figma | **Pending** (FD16 deferred) |
| `1:139`, `1:143` | person, caregiver | Temporary icons (traveller / caretaker) | **Pending approval** (FD20) |
| `1:4703` | START HERE · Design and accessibility notes | Reference only | n/a |

## Approved design deviations (verified against DECISIONS.md)

| Deviation | Decision | Approved |
|---|---|---|
| Start button on S01 | FD24 | Yes |
| "Caretaker" instead of "Caregiver" in all text | FD1, FD22 | Yes |
| No demo/sample controls (sample fill, demo codes, "Show accepted") | FD23, FD27, FD36 | Yes |
| ~40 reusable layouts instead of 117 screens (X, O, R, NP) | FD7 | Yes |
| J08 becomes a line on J07, shown only when the update is confirmed | FD40 | Yes |
| H04/H05/E09 not built; real dialler instead of demo call | FD42 | Yes |
| C03–C05 folded into the linking screens and L02 rows | FD36 | Yes |
| E05/E06 and C21/C22 are status lines, not screens | FD40, FD43 | Yes |
| Header follows frames; profile button added on home screens | FD14, FD18, FD32 | Yes |
| Temporary icons for unconfirmed artwork | FD20 | Yes (temporary) |
| Bold burgundy step labels; 24 dp body / 34 dp headings | FD11, FD13 | Yes |
| Sharing default per account; SMS stored only | FD43 | Yes |
| Practice mode (no frame) | FD39 | Yes |

No unapproved deviation was found in the records. A pixel-level comparison of
each screen against Figma on a phone has **not** been made; the visual findings
are in FRONTEND_AUDIT.md §2.
