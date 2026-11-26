# Phase 3 — Flutter UI development plan

> **Attribution:** AI-drafted planning material (Claude Code, Phase 3A),
> reviewed and approved by the student for the Phase 3A checkpoint on
> 26/11/2026. Under the assignment brief, generative AI may only support
> brainstorming and idea generation; assessed written content must be the
> student's own work.

Phase 3 builds the Sarthi Flutter interface from the original Figma prototype on
branch `feature/frontend`, in the `sarthi-frontend` worktree. Backend and
database work continues separately on `main`. This plan covers only `app/`
and `docs/frontend/`. The design references are read-only:
[`docs/design/`](../design/) and the local PDF/SVG exports. Those exports stay
in the original worktree and are excluded from Git.

## Ground rules

- Follow [AGENTS.md](../../AGENTS.md) §7 accessibility rules on every screen.
- Use `Caretaker` in code identifiers. Keep approved Figma UI wording, and
  report wording inconsistencies instead of silently changing them.
- Use the AGENTS.md folder structure: `screens/{onboarding,authentication,traveller,caretaker,common}/<screen>/`.
- Keep the existing foundation (theme, router, Provider state, l10n, services)
  and the current dependencies. Any new package needs student approval first.
- Keep mock data separate from production services. Do not invent API
  contracts, screens or behaviour that is not in the design.
- Preserve the original branding and artwork. No replacement illustrations
  without approval.
- Authentication is password-based: email or mobile plus password (FD9).
- English and Nepali use equivalent layouts: the same screens and widgets,
  with text from `app_en.arb` / `app_ne.arb` (FD10).
- Build reusable layouts (FD7) and keep mock data in a separate directory
  behind service interfaces (FD8).
- Every checkpoint is small and is formatted, analysed, tested and documented
  before it gets its own Git commit. No merging or pushing.
- Record progress only in `app/README.md` and `docs/frontend/`.

## Sub-phases

Major physical-device checks happen after **3B, 3C, 3E, 3G and 3I**, with
extra checks when a change needs them. Every sub-phase must pass this
automated gate:
`flutter gen-l10n` (when ARBs change), `dart format --set-exit-if-changed`,
`flutter analyze` with no issues, `flutter test` all passing, and
`flutter build apk --debug`.

### 3A — Frontend preparation and baseline verification

| | |
|---|---|
| Scope | Verify the worktree, branch and toolchain; run the baseline gate; review the Figma exports and design docs; list available and missing assets; map frames to layouts; create the frontend documentation. No UI or dependency changes. |
| Acceptance criteria | Baseline passes (26 tests, analysis clean); lockfile unchanged; asset gaps, design conflicts and manual exports listed; plan approved by the student. |
| Dependencies | Existing Phase 1C foundation; local Figma exports. |
| Automated tests | Existing suite only (`pub get`, `analyze`, `test`, format check). |
| Manual verification | Student reviews and approves the documents and the list of design conflicts. |

### 3B — Shared UI components

3B.1 (shared components) specification, test cases and visual criteria:
[PHASE_3B1_COMPONENT_GUIDE.md](PHASE_3B1_COMPONENT_GUIDE.md).

| | |
|---|---|
| Scope | Shared widgets in `lib/widgets/`: Sarthi screen scaffold (header with logo tile, "Sarthi" and language pill), Listen/HELP row, primary/secondary/brand/info buttons, picture card, illustration panel, step label, list row, text field with label, code display and confirmation layout. Register the retrieved illustrations in `assets/images/` (already exported) when components use them. The header follows the Figma frame (FD14); journey step labels are bold burgundy (FD13). Listen and HELP fire callbacks only; no TTS or calls yet. |
| Acceptance criteria | Components match the Figma sizes and colours (68 dp main buttons, 18 dp radius, 28 dp side padding); every action has an icon and a semantics label; no white text on gold; all strings in both ARBs; layouts stay usable at 320 dp and 2× text scale. |
| Dependencies | 3A approval (done); approved illustrations retrieved (done); decisions on the Traveller/Caretaker icon licence and the phone artwork. |
| Automated tests | Widget tests per component: rendering, semantics labels, minimum sizes, contrast pairs, both locales, 320 dp/2× text overflow, tap callbacks. Optional temporary gallery route for review, removed or excluded before 3I. |
| Manual verification | **Device milestone 1.** Components on the Realme phone: legibility, Devanagari rendering, tap comfort, system large-font setting. |

### 3C — Onboarding and authentication interfaces

| | |
|---|---|
| Scope | S01 launch, S02 role choice, T01/C01 sign in (shared layout, role parameter), T04/T05 register and review, C02 caretaker registration, T06–T09 password reset and code entry, T03 error state. Uses mock authentication behind a service interface; the real API arrives in Phase 4. Register `/welcome`, `/choose-role` and `/auth/...` routes only once the screens work. |
| Acceptance criteria | Navigation follows [user-flows.md](../design/user-flows.md) §1; Back always returns; passwords stay masked with a Show password toggle; friendly error messages; no demo-only buttons on the normal path unless the student approves them; no real credentials stored. |
| Dependencies | 3B components; decision on T02/T07/T08 demo screens (conflicts C7–C8 below); no backend contract yet, so the mock interface stays minimal. |
| Automated tests | Widget and navigation tests for each flow branch; form validation; mock service success and failure; both locales; 2× text. |
| Manual verification | **Device milestone 2.** Complete sign-in and registration walkthrough on the phone, system Back gesture, keyboard behaviour, TalkBack spot-check. |

### 3D — Traveller module

| | |
|---|---|
| Scope | D01 home (picture cards, profile entry, Recent trips, Settings), N01–N03 new-place request, Y01–Y02 trip history. Uses mock places and trips. |
| Acceptance criteria | Few choices per screen; picture cards use the original artwork with labels; empty states (no saved places, no trips) handled without inventing new designs (needs approval if a new state is required). |
| Dependencies | 3B, 3C; mock data repository. |
| Automated tests | Widget tests for each screen, navigation, empty data, both locales, 2× text. |
| Manual verification | Spot-check on the phone if layout changes are significant (no major milestone). |

### 3E — Caretaker module

| | |
|---|---|
| Scope | C06 dashboard, C07 tools, C08 progress, C09–C10 alerts, C11 call screen (UI only), C12–C16 saved places, one reusable edit/remove flow for X01–X10, C17–C18 history, C19–C22 settings and SMS preference UI. Mock data only. |
| Acceptance criteria | Max about 5 list items per screen; confirmation before removal; the place-edit flow is parameterised (not 10 screens); no claim of live data; SMS shown as a preference only. |
| Dependencies | 3B, 3C; mock caretaker and place data. |
| Automated tests | Widget/navigation tests, CRUD state changes in mock repository, confirmation dialogs, both locales, 2× text. |
| Manual verification | **Device milestone 3.** Full caretaker walkthrough on the phone. |

### 3F — Account linking and consent

| | |
|---|---|
| Scope | L01–L08 profiles and linking, T10 sharing consent, C03–C05 caretaker link request, pending/approved/declined states. Mock link service with the sample code clearly labelled as sample data. |
| Acceptance criteria | A code alone never shows linked data; the traveller must approve; decline reveals nothing; screens follow the shared header decision (conflict C3). Expired/invalid code and unlink states are added only if the student approves a design. |
| Dependencies | 3B–3E; decision on L-screen header (C3); decision on missing link states (C10). |
| Automated tests | Widget/navigation tests for each state, consent rules in the mock service, both locales. |
| Manual verification | Phone spot-check of the linking flow. |

### 3G — Routes and journey navigation

| | |
|---|---|
| Scope | J01 route choice, J02 trip overview, one data-driven step screen for J03–J06, O01–O18, R01–R07 and NP03–NP06; J07–J08 arrival; P01–P02 late bus; B01–B02 pause and end. Route data comes from labelled sample files (for example `assets/data/`) behind a route service; no live data claims. |
| Acceptance criteria | One instruction per screen; step label; Listen and HELP on each step; no timers; user taps to continue; Nepali text from `app_ne.arb`, not separate screens. Missing route steps (conflict C5) resolved by approved data, not invented screens. |
| Dependencies | 3B, 3D; approved sample route data; decision on R-route steps and O/NP button wording (C4–C6). |
| Automated tests | Step screen driven by data for every sample route; progress and Back behaviour; pause/end confirmation; both locales; 2× text. |
| Manual verification | **Device milestone 4.** Walk through every sample journey on the phone in English and Nepali. |

### 3H — Safety, settings and accessibility

| | |
|---|---|
| Scope | H01–H06 help flow, E01–E09 traveller settings (language, large text, caretaker, sharing, sign out, Listen info), applying the saved large-text preference. Listen (TTS) and real calls need packages such as `flutter_tts` and `url_launcher`, so each needs student approval first. Without approval, these remain UI with clearly disabled or stubbed services. |
| Acceptance criteria | HELP reachable from every traveller screen; safe action offered first; no false "call made" or "alert delivered" message; confirmation for sign-out and end trip; large text works without clipping. |
| Dependencies | 3B–3G; dependency approvals; decision on demo call screens (C7). |
| Automated tests | Help flow navigation, settings persistence (mocked), large-text scaling, semantics audit test across screens. |
| Manual verification | Phone check of help and settings; TalkBack walkthrough; largest system font. |

### 3I — Final frontend verification

| | |
|---|---|
| Scope | Full regression, accessibility audit, string parity, removal of temporary verification routes once real screens replace them (with approval), documentation update, handover notes for integration with the backend (Phase 1F/4+). |
| Acceptance criteria | Full gate passes; every built screen ID recorded in `PROGRESS.md`; no hard-coded strings; no secrets; no private exports tracked; known gaps listed honestly. |
| Dependencies | 3B–3H. |
| Automated tests | Complete suite, l10n key parity, 320 dp/2× sweep of all screens, debug APK build. |
| Manual verification | **Device milestone 5.** Complete traveller and caretaker walkthroughs in both languages on the real phone, recorded by the student. |

## Design baseline (from 3A review)

### Export facts

- The PDF is one 6940 × 23020 page of vectors with no embedded images. The SVG
  matches it, with all text converted to outlines. Both contain all 117 frames
  in a 6-column grid. L01–L08 sit in a separate row at the bottom right.
- A component row at the top of the canvas holds the original illustrations,
  five button variants, a picture card, a labelled text field and a person card.

### Asset inventory

| Asset | Status | Used in (examples) |
|---|---|---|
| Sarthi logo | **Available** `assets/images/sarthi_logo.png` | S01, header, E08 |
| Inter, Noto Sans Devanagari | **Available** `assets/fonts/` with licences | All text |
| House (Home) | **Held, provenance unconfirmed**: `docs/frontend/pending-assets/` | D01, O01, O05, O06 |
| School building, labelled "SCHOOL" | **Held, provenance unconfirmed**: `docs/frontend/pending-assets/` | D01 Work/Centre, J06, C14, O13–O18, NP02, NP06 |
| Market stall | **Held, provenance unconfirmed**: `docs/frontend/pending-assets/` | D01, O07, O11, O12 |
| Map pin with plus (New / saved place) | **Retrieved** `assets/images/artwork_place.png` (+ `2.0x/`, `3.0x/`) | D01, N01, C13, X01, X04, X07 |
| Walking person | **Held, provenance unconfirmed**: `docs/frontend/pending-assets/` | J03, O02, O08, O14, R02, R06, NP03 |
| Blue microbus | **Retrieved** `assets/images/artwork_bus.png` (+ `2.0x/`, `3.0x/`) | J04, J05, P02, C06, O03/O04, R01, R03–R05, R07, NP04–NP05 |
| Gold star | **Retrieved** `assets/images/artwork_done.png` (+ `2.0x/`, `3.0x/`) | T08, T09, N03, J07, J08, H06, Y02, E02, E05, E06, C10, C15, C18, C21, C22, X03, X06, X09, X10, NP07 |
| Warning triangle | **Retrieved** `assets/images/artwork_help.png` (+ `2.0x/`, `3.0x/`) | T03, P01, H01, B02, C09, X02, X05, X08 |
| Person with heart (Traveller) | **Held, licence unconfirmed**: `docs/frontend/pending-assets/` | S02, T04, B01, E07, C03, C05, home profile icon |
| Adult with child (Caretaker) | **Held, licence unconfirmed**: `docs/frontend/pending-assets/` | S02, T10, N02, H02, H04, E03, E04, C02, C04 |
| Phone with arrow (white) | **Held, usage undecided**: `docs/frontend/pending-assets/`. White artwork, invisible on the white panels where Figma places it. Proposed: burgundy panel (FD16) | T06, T07, H03, H05, C11, C20 |
| Audio | None (`assets/audio/` empty); Listen needs TTS or recordings | All steps |
| Icons | None in `assets/icons/`; Material icons available in the SDK | Buttons |

**Retrieval method (Phase 3B preparation, 26/11/2026).** Each "Original
artwork" component was exported read-only from Figma as SVG. Every illustration
appears at 140 × 140 dp in the frames, so 140 dp is the 1× size: 1× = 140 px,
2× = 280 px, 3× = 420 px, in Flutter's `2.0x/` and `3.0x/` variant folders.
Figma's PNG export flattens the canvas background, so the PNGs were rasterised
locally from the SVGs (macOS `sips`) after removing only the canvas-colour
background rectangle the export adds. The market and star outlines were set to
the width Figma draws them at in the 140 dp frames, because Figma does not scale
stroke width when a component is resized. Each variant was checked against
Figma's own render of the 140 dp instance (mean difference ≤ 1.1 of 255) and
for transparency, RGBA mode, exact dimensions and PNG integrity. No temporary
Figma URL is referenced by the app. Only artwork with confirmed usage is
tracked in `app/assets/images/`; everything else stays in the Git-ignored
`docs/frontend/pending-assets/` folder. The assets are not yet registered in
`pubspec.yaml`; registration happens in 3B with the components that use them.

| Asset | Figma component | Frame instance compared |
|---|---|---|
| home | `1:46` | `1:3046` |
| centre | `1:85` | `1:4622` |
| market | `1:100` | `1:3312` |
| place | `1:103` | `1:714` |
| walk | `1:120` | `1:901` |
| bus | `1:126` | `1:992` |
| done (star) | `1:130` | `1:791` |
| help (warning) | `1:133` | `1:4272` |
| phone (held) | `1:136` | `1:506` |
| person (held) | `1:139` | `1:398` |
| caregiver (held) | `1:143` | `1:753` |

**Provenance note.** Figma names all of these "Original artwork". Visually,
the house, school building, market stall and walking person resemble a
published flat emoji style, and the person and caregiver icons resemble a
standard icon set. This has not been verified. The student should confirm the
source of each illustration before release and add any required licence
notices.

### Frame-to-layout map

About 11 reusable layouts cover all 117 frames.

| Layout | Frames |
|---|---|
| Splash | S01 |
| Picture choice (2–4 cards + actions) | S02, D01 (NP01 uses text buttons, see C4) |
| Form (labelled fields + actions) | T01, C01, T04, C13, L04 |
| Status / message (illustration panel, text, 1–4 stacked actions) | T02, T03, T05–T10, N01–N03, J07, J08, P01, P02, H01–H06, B01, B02, Y02, E02–E07, E09, C02–C05, C09–C11, C14, C15, C18, C20–C22, X01–X10, R01, R05, O01, O06, O07, O12, O13, O18, NP07 |
| Route choice | J01 |
| Trip overview (numbered steps) | J02, NP02 |
| Journey step (step label, illustration, instruction, 2 actions) | J03–J06, O02–O05, O08–O11, O14–O17, R02–R04, R06, R07, NP03–NP06 |
| Menu / list | E01, E08, C07, C12, C16, C19, Y01, C17, C08 |
| Caretaker dashboard | C06 |
| Profile cards (no app header) | L01, L02, L06, L07, L08 |
| Code display | L03, L05 |

## Design conflicts and gaps needing student approval

| # | Issue | Frames |
|---|---|---|
| C1 | "Caregiver" and "Caretaker" are both used in the UI ("Ask caregiver for help", "Caregiver account/tools/settings", "Your caregiver", "Trusted caregiver" vs "Caretaker sign in", "I am a caretaker", "Linked caretakers"). Code uses Caretaker; UI wording is preserved until you decide. | T03, T05, N01, E01, E03, C01, C02, C07, C19, L01 |
| C2 | The same "SCHOOL"-labelled building is used for Work/Centre and Library. | D01, J06, O13–O18, NP02, NP06 |
| C3 | L01–L08 have no header, Listen or HELP, and no illustrations, unlike every other screen. D01 and C06 show a profile icon instead of the language pill. | L01–L08, D01, C06 |
| C4 | The Nepali flow differs from English: NP01 is a text list with an English button (not picture cards); every NP step's second button is "सहयोग" (Help) instead of Pause/Bus is late/Missed stop; NP02 shows no step list. The Nepali spelling needs checking. | NP01–NP07 |
| C5 | Alternative routes have no "STEP n OF m" label. The faster route has 2 buses, so more than 4 steps. There are no frames after R04 and R07 (get off, last walk, arrival). | R01–R07 |
| C6 | Button wording differs between J and O journeys ("I got off safely" vs "I got off", "Pause trip" vs "Pause", "Bus is late" vs "Need help", "Walk to the bus stop" vs "Walk to the stop"). | J03–J06, O, R |
| C7 | Demo-only controls and text: "Try incorrect password", "Use sample details", "Send demo code", "Use code 2468", "Show accepted/declined", "Mum answered/No answer", "Fill sample Library", "Save sample changes", "See traveller approval demo", "Demo call. No real call is made.", "… in this demo". These need real or omitted equivalents. | T02, T04, T06–T08, C02, C04, H03, C11, C13, X01–X10, L05 |
| C8 | Outdated authentication screens. No PIN-based frame exists in the exports or docs. The closest are T02 (separate password-entry demo, which the planning spec says must not be on the normal login path) and T07/T08 (fixed 4-digit code 2468). Please confirm which screens are retired. | T02, T03, T07, T08 |
| C9 | Illustration panels look empty. Figma inspection shows they contain the phone artwork (`1:136`), which is white and so invisible on the white panel. | T06, T07, H03, H05, C11, C20 |
| C10 | States the spec requires but no frame shows: expired/incorrect link code, unlink confirmation, no saved places, offline/loading/error, permission denied, caretaker sign-out confirmation. | — |
| C11 | **Closed.** Figma inspection confirms body text is 24 px (the 3A estimate was wrong). Related findings were recorded as FD11–FD14. | — |
| C12 | Names ("Anish", "Mum", "Maya") are hard-coded in titles and buttons ("Call Mum", "Anish's journey"). The app must take names from data. | Many |

### Status after 3A approval

- **C4 resolved in principle** by FD10: the Nepali screens use the same layouts
  as English. Wording differences (for example the "सहयोग" second buttons) and
  Nepali spelling still need checking in 3G.
- **C8 resolved in principle** by FD9: sign-in is password-based. Whether the
  T02 password-entry demo and the fixed code 2468 in T07/T08 appear in the app
  is still to be decided in 3C.
- **C1** is decided for code only (FD1). User-facing wording remains pending.
- **C11 closed** after Figma inspection (body text 24 px).
- **C9 explained:** the panels hold white phone artwork; how to show it is pending.
- All other conflicts stay open as pending requirements, listed below.

## Pending requirements by sub-phase

These must be resolved, or approved as out of scope, before the sub-phase they
belong to can be marked Completed.

| Sub-phase | Pending requirement | Source |
|---|---|---|
| 3B | Confirm source and licence of the Traveller and Caretaker icons (needed for S02 picture cards) | Asset inventory |
| 3B | Confirm provenance of the house, school building, market stall and walking person (needed for D01 cards and journey steps) | Provenance note |
| 3B | Verify the proposed burgundy panel for the white phone artwork on a real device (FD16) | C9 |
| 3B | Register the approved artwork in `pubspec.yaml` when components use it | Asset inventory |
| Before release | Add any licence notices required by the confirmed sources | Provenance note |
| 3C | "Caregiver" vs "Caretaker" UI wording on sign-in and account screens | C1 |
| 3C | Whether T02 and the T07/T08 fixed code appear in the app, and real equivalents for "Try incorrect password", "Use sample details", "Send demo code" | C7, C8 |
| 3C | Phone artwork on T06 and T07 panels (depends on the 3B phone decision) | C9 |
| 3D | Same building used for Work/Centre and Library | C2 |
| 3D | Empty states (no saved places, no trips) | C10 |
| 3D, 3E | Names taken from data rather than fixed text | C12 |
| 3E | Real equivalents for "Fill sample Library", "Save sample changes", "Demo call" (C11 screen) | C7 |
| 3E | Phone artwork on C11 and C20 panels (depends on the 3B phone decision) | C9 |
| 3E | Caretaker sign-out confirmation state | C10 |
| 3F | L01–L08 header, Listen and HELP; profile icon in D01/C06 headers | C3 |
| 3F | Expired/incorrect code and unlink confirmation states; "Show accepted/declined", "See traveller approval demo" | C7, C10 |
| 3G | Step labels and the missing steps after R04 and R07 | C5 |
| 3G | Button wording between J, O and R journeys | C6 |
| 3G | Nepali wording and spelling for NP screens | C4 |
| 3H | Packages for Listen (TTS) and real calls need approval | Plan 3H |
| 3H | "Mum answered / No answer"; phone artwork on H03/H05 panels | C7, C9 |
| 3H | Offline, loading, error and permission-denied states | C10 |
