# Phase 3 frontend decisions

> Authorship and AI assistance: see [AI_USAGE_LOG.md](AI_USAGE_LOG.md).

Frontend-specific decisions for `feature/frontend`. Project-wide decisions
D1–D22 stay in [`docs/DECISIONS.md`](../DECISIONS.md) and are read-only on
this branch. Numbering uses an `FD` prefix to avoid clashes.

### FD1 — Use "Caretaker" consistently in code
Status: Approved by student (26/11/2026)
Decision: Code identifiers, files and route names use `Caretaker`. Approved
Figma UI wording is kept as designed, and inconsistencies are reported (plan
conflict C1) rather than changed without approval.
Reason: One term in code avoids confusion; changing user-facing wording is a
design decision.

### FD2 — Follow the AGENTS.md screen folder structure
Status: Approved by student (26/11/2026)
Decision: Screens go in `lib/screens/{onboarding,authentication,traveller,caretaker,common}/<screen>/`.
The folder hints in `docs/design/screens.md` (`auth/`, `home/`, `journey/`…)
are not used.
Reason: AGENTS.md is the governing project rule set.

### FD3 — Record frontend progress only in app/README.md and docs/frontend/
Status: Approved by student (26/11/2026)
Decision: Phase 3 status, decisions and AI use are recorded here and in
`app/README.md`. The root README, `docs/design/screens.md` and the shared
decision and AI logs are not edited on this branch.
Reason: Shared documents are owned by the `main` workstream; this avoids
merge conflicts. The student reconciles shared records when branches merge.

### FD4 — Original artwork only; design exports read-only
Status: Approved by student (26/11/2026)
Decision: The Figma PDF/SVG and design docs are reference only. Illustrations
come from manual exports of the original Figma artwork. No replacement or
placeholder illustrations are added without approval.
Reason: Preserves the Assignment 1 visual identity and avoids unlicensed or
invented artwork.

### FD5 — Preserve the existing foundation and dependencies
Status: Approved by student (26/11/2026)
Decision: Reuse the existing theme, GoRouter, Provider state, localization and
service abstractions. No package is added or upgraded without approval.
Reason: The foundation is verified (26 tests, device check) and decision D8
locks Android implementation packages.

### FD6 — Phase 3 breakdown and device milestones
Status: Approved by student (26/11/2026)
Decision: Sub-phases 3A–3I as listed in [PHASE_3_PLAN.md](PHASE_3_PLAN.md),
with major physical-device checks after 3B, 3C, 3E, 3G and 3I.
Reason: Small, separately verified checkpoints with regular real-phone checks.

### FD7 — Build about 11 reusable layouts instead of 117 screens
Status: Approved by student as a planning decision (26/11/2026)
Decision: Implement the layouts listed in the plan's frame-to-layout map.
Journeys (J/O/R/NP) use one data-driven step screen, and X01–X10 use one
parameterised edit/remove flow. Nepali uses the same screens with `app_ne.arb`.
Reason: Matches `screens.md` guidance and reduces duplicated code.

### FD8 — Isolate mock data in a separate directory behind service interfaces
Status: Approved by student as a planning decision (26/11/2026)
Decision: Screens depend on service interfaces in `lib/services/`. Mock
implementations and sample data (prototype names, places and routes, labelled
as sample data) are kept in a separate mock-data directory, never mixed into
production services. The exact path is recorded when it is first created.
Real API implementations replace them in Phases 4+ without screen changes.
Reason: Keeps sample data out of production paths and avoids inventing API
contracts before Phase 2 defines them.

### FD9 — Password-based authentication
Status: Approved by student (26/11/2026)
Decision: Traveller and Caretaker sign-in uses email or mobile plus password
(T01/C01 layout). Phase 3C builds the interface against a mock service; real
JWT/bcrypt authentication arrives in Phase 4. Whether the T02 password-entry
demo and the fixed demo code in T07/T08 appear in the app is decided in 3C.
Reason: Matches the finalised stack and the planning specification, which says
the separate password-entry demo must not be on the normal login path.

### FD10 — Equivalent English and Nepali layouts
Status: Approved by student (26/11/2026)
Decision: Nepali uses the same screens, widgets and actions as English, with
text from `app_ne.arb`. The NP01–NP07 frames are a translation reference, not
separate layouts. Their differences (text list on NP01, "सहयोग" second buttons)
are recorded as pending wording checks for 3G.
Reason: Gives Nepali users the same features and keeps one code path per screen.

### FD11 — Keep 24 dp body and 34 dp heading sizes
Status: Approved by student (26/11/2026)
Decision: Figma inspection confirms 24 px body text (C11 closed) and shows
30 px headings. The app keeps its existing 24 dp body and 34 dp headings.
Reason: Larger headings support the users' accessibility needs and stay within
the design system's documented 30–36 px heading range.

### FD12 — Use the existing accessible theme for authentication fields
Status: Approved by student (26/11/2026)
Decision: Sign-in fields and supporting text use the existing theme (18 dp
field labels, 20 dp field text, 24 dp body) rather than the smaller 19 px and
17 px sizes found in the T01 frame.
Reason: Keeps supporting text readable and consistent across screens.

### FD13 — Bold burgundy journey step labels
Status: Approved by student (26/11/2026)
Decision: "STEP n OF m" labels use bold burgundy styling as documented in
`design-system.md`, not the regular ink text found in the frames.
Reason: A distinct label helps travellers see their progress at a glance.

### FD14 — Follow the actual Figma header design
Status: Approved by student (26/11/2026)
Decision: The shared header follows the frames: 52 dp logo tile, "Sarthi" in
26 dp bold burgundy, and a 158 × 56 dp blue language pill (radius 28) with
20 dp bold Noto Sans Devanagari "EN / नेपाली". Below it, Listen and HELP are
two 184 × 68 dp buttons with a 16 dp gap. Existing branding and theme
configuration are unchanged.
Reason: Matches the verified design while reusing the existing tokens.

### FD15 — Illustration assets: 140 dp base, transparent PNG variants
Status: Approved by student (26/11/2026), including the naming convention,
PNG resolution variants and conversion method (proposed by Claude Code)
Decision: Original artwork is stored as transparent PNG at 140/280/420 px in
`app/assets/images/` with `2.0x/` and `3.0x/` variants, named
`artwork_<figma name>.png`. PNGs are rasterised locally from the Figma SVG
export with only the export's canvas background removed. Artwork whose
provenance, licence or usage is unresolved (home, centre, market, walk,
person, caregiver, phone) is held in the Git-ignored
`docs/frontend/pending-assets/` folder and is neither bundled nor committed. The existing
logo is reused unchanged. No new package is added.
Reason: PNG needs no SVG package; 140 dp is the largest on-frame size; Figma's
PNG export is not transparent; separating unresolved assets prevents them
from shipping by accident.

### FD16 — Proposed: burgundy panel for the white phone artwork
Status: Deferred by student (26/11/2026) until the phone artwork is first needed
Decision: Show the white phone artwork (`1:136`) on a burgundy (`#671313`)
illustration panel instead of the white panel used in Figma. White on
burgundy has a 12.5 : 1 contrast ratio (design-system.md), matching the
existing HELP button. Applies to T06, T07, H03, H05, C11 and C20.
Reason: The Figma panels show white artwork on white, so the picture is
invisible. Visual verification is needed before adoption, because a dark
panel differs from the other illustration panels.

### FD17 — Icon with every action button
Status: Approved by student (26/11/2026)
Decision: Every shared button shows a Material icon before its label
(for example `volume_up` for Listen, `arrow_back` for Back). Icons are
decorative because the visible label is the semantics label.
Reason: AGENTS.md §7 requires an icon or picture with every action; the
Figma buttons are text-only. Material icons come with the Flutter SDK, so no
package is added.

### FD18 — Responsive brand header
Status: Approved by student (26/11/2026)
Decision: The header keeps the Figma order (logo, "Sarthi" wordmark as in
Figma, language pill).
When the pill cannot fit beside the wordmark (narrow screens, large text), it
moves to its own full-width line below rather than shrinking or clipping.
Reason: The Figma widths (52 + 150 + 158 dp) exceed the content width of a
320 dp screen; AGENTS.md requires respecting the phone's text size.

### FD19 — Temporary debug-only component gallery
Status: Approved by student (26/11/2026)
Decision: One gallery screen shows every shared component and state for
visual and device checks. It is reachable only in debug builds and is
removed or excluded before 3I.
Reason: Lets the 3B device milestone check components before real screens
exist, without shipping a test screen.

### FD20 — Temporary Material icons for unconfirmed artwork
Status: Approved by student (26/11/2026)
Decision: `AppArtwork` (`lib/constants/app_artwork.dart`) lists every
illustration. Only confirmed artwork (place, bus, done, help) has an asset
path; home, centre, market, walk, traveller, caretaker and phone show a
burgundy Material icon until their original artwork is approved. Replacing one
later means adding its asset path to the enum and registering it in
`pubspec.yaml`; no screen changes.
Reason: Lets components and screens be built and tested now without shipping
artwork whose source or licence is unconfirmed.

### FD21 — 3B scope moves and picture card values
Status: Approved by student (26/11/2026)
Decision: The list/menu row moves to 3E, the code display to 3F, and the
confirmation layout is built when a screen first needs it. The 96 dp picture
and dark label were provisionally accepted; inspection of S02 (`1:208`) then
gave 88 dp, a 1.5 dp border and a 12 dp gap, which the card now uses.
Reason: Build components when a real screen uses them; follow measured Figma
values.

### FD22 — "Caretaker" in all user-facing text
Status: Approved by student (26/11/2026)
Decision: The UI uses "Caretaker" everywhere, including where Figma says
"Caregiver" (for example C01 "Caregiver sign in" → "Caretaker sign in").
Resolves conflict C1.
Reason: One term is easier to understand and matches the code (FD1).

### FD23 — No demo-only controls in normal flows
Status: Approved by student (26/11/2026)
Decision: Demo-only controls, fixed verification codes and simulated success
actions (conflicts C7/C8, e.g. "Try incorrect password", "Use code 2468",
"Use sample details") are excluded from normal production flows.
Reason: They would mislead real users and bypass real behaviour.

### FD24 — Visible Start button on the welcome screen (S01)
Status: Approved by student (26/11/2026)
Decision: S01 keeps the Figma layout (logo centred) but adds a full-width
"Start" button with an arrow icon instead of making the whole frame an
unlabelled tap area. Nothing advances automatically.
Reason: An invisible whole-screen tap is hard to discover and has no clear
screen-reader label (AGENTS.md §7: icon/picture with every action, no timed
steps).

### FD25 — Authentication service boundary and temporary mock
Status: Implemented in 3C.1 (26/11/2026), following FD8 and FD9
Decision: Screens depend on `AuthService` (`lib/services/auth_service.dart`).
Until the backend authentication API is defined, the app provides
`MockAuthService` from `lib/mock/` (the FD8 mock directory): in-memory only,
no built-in accounts, no network, no storage, no token. It is replaced by an
API implementation in Phase 4 without screen changes.
Reason: Lets the interface be built and tested without inventing endpoints or
presenting mock sign-in as real.

### FD26 — Sign-in entry points for registration and recovery
Status: Approved by student (26/11/2026)
Decision: T01/C01 show "Forgot password?" below the password field and
"Create account" below the sign-in button once those flows exist (3C.2).
Listen and HELP stay disabled until 3H. Welcome becomes the app entry point
in 3C.3.
Reason: Figma's T01 has no recovery link (only the excluded T02 demo does);
these placements keep both actions close to where they are needed.

### FD27 — Real equivalents for the demo account screens
Status: Approved by student (26/11/2026), including both confirmation screens,
the T07 resend action and the provisional 8-character minimum (subject to
the backend's rule)
Decision: T04/C02 collect name, email or mobile and password (Figma shows
only "Use sample details"); T05 shows the person's own details with the
mobile number partly hidden; T06 asks for the email or mobile and requests a
code; T07 accepts the code from the message and "Send a new code" replaces
T08; T09 adds the new-password field its text implies; T03's "Ask caregiver
for help" waits for HELP (3H) and "Forgot password?" takes its place. Two
confirmation screens ("Your account is ready", "Password changed") use the
status layout. New passwords need at least 8 characters (client check only;
the server's rule will take precedence). The mock never reports a recovery
code as sent.
Reason: Keeps the approved layouts while removing demo shortcuts, fixed codes
and simulated success from normal flows.

### FD28 — Deferred account items after 3C.2
Status: Approved by student (26/11/2026)
Decision: T10 sharing consent moves to 3F; "Ask caretaker for help" on T03
moves to 3H; password recovery stays explicitly unavailable until a real
backend supports it; temporary Material icons remain for unresolved artwork.
Reason: Each belongs to the phase that provides its real behaviour.

### FD29 — App entry, in-memory session and route guards
Status: Implemented in 3C.3 (26/11/2026) from the student's 3C.3 scope
Decision: Welcome is the entry point; Phase 1C views and the gallery are
debug-only. A `SessionState` keeps the signed-in role in memory only, and
GoRouter guards role homes, account screens, flow results and incomplete
steps. Temporary role placeholders with Sign out stand in for D01 and C06.
Every build still uses `MockAuthService`, because no real service exists.
Backend integration must provide: sign-in, registration and password-recovery
endpoints (including code delivery), the password rule, a JWT kept in
`SecureTokenStore`, session restore and sign-out on the server, and the
switch from the mock to the API service in `app.dart`.
Reason: Gives complete, testable navigation without fake persistent sessions
or invented endpoints.

### FD30 — Traveller dashboard (D01) choices for 3D.1
Status: Approved by student (26/11/2026), including all items marked *;
sample destinations stay strictly inside `lib/mock/`
Decision:
- Greeting "Hello, <name>." under the title, from the signed-in account
  (requested; not in Figma). Without a name it says "Hello."
- * The header keeps the language pill instead of Figma's profile icon until
  conflict C3 is decided in 3F.
- * Temporary Sign out below Settings until Settings (E01, 3H) holds it.
- * No-places state: "You have no saved places yet. Your caretaker can add
  them." with only the New place card (conflict C10).
- Recent trips, Settings and the N01 request open a "Not ready yet" screen;
  choosing a place opens "Going to <place>" with "Route choices are not
  ready yet" until J01 (3G).
- Mock places are kept per traveller id; travellers without places get
  three unnamed sample kinds for the session (FD8). Real places come from
  the caretaker through the backend.
Reason: Delivers D01 and selection without inventing routes, data or
endpoints, and without dead ends.

### FD31 — New-place requests and recent trips (3D.2)
Status: Approved by student (26/11/2026), including all items marked *; Repeat
trip appears only while the destination is still a saved place
Decision:
- N02/N03 use the linked caretaker's name from the service instead of
  "Mum" (C12). * N03's text is "<name> can now see your request to add a
  place." rather than Figma's promise "Mum will help you add a place."
- * Without a linked caretaker, N02 shows "No caretaker linked" with Back;
  a waiting request shows "Request already sent". Neither is in Figma.
- Y01 rows reuse the linked-person row (title and status with a chevron) for
  "From → To" and "Day · Outcome"; the 3E list row may replace it.
- * Y02 titles a trip ended early "Trip ended" and shows no star; Figma
  only shows a completed trip.
- * "Repeat <place> trip" appears only when the last trip went to one of
  the traveller's saved places and opens that destination.
- Mock trips start empty and mock requests have no linked caretaker, so on a
  device Y01 shows "no trips yet" and N02 "No caretaker linked".
Reason: Follows the frames without inventing journeys, links or delivered
notifications.

### FD32 — Traveller profile and D01 header (3D.3)
Status: Approved by the student (26/11/2026) after 3D.3 review, including
the responsive profile button beside the language pill, masked identifiers,
the empty linked-caretaker state and Sign out on the profile; sign-out
confirmation deferred to 3H; linking state to be consolidated in 3F
Decision: D01's header keeps the language pill and adds Figma's round
profile button after it; on narrow screens or large text both move
together to a second line. L01 uses the standard header with Listen and HELP
(resolves conflict C3 for D01 and L01; other L screens follow in 3F). L01
shows only the signed-in name, role and email or masked mobile, and linked
caretakers from the service (none invented). Sign out moves from D01 to L01;
a sign-out confirmation (Figma 1:1832) comes with Settings in 3H.
Reason: Keeps language switching on every screen, matches the Figma profile
entry, and keeps HELP visible on traveller screens.

### FD33 — Caretaker dashboard, profile and traveller selection (3E.1)
Status: Approved by the student in full (27/11/2026), including automatic
selection of a single traveller, the chooser for several, L08 on C06, the
no-journey-information state, Place requests in C07, the shared account
card and the responsive header
Decision:
- C06 and L02 follow FD32: C06's header keeps the language pill and adds
  the profile button; L02 uses the standard header with Listen and HELP.
- A caretaker with one linked traveller has them chosen automatically;
  with several, C06 first asks "Choose a traveller", and L02 rows also
  choose. The choice is held in memory for the session only.
- L08 ("Maya's account", `77:2691`) is not a separate screen: a chosen
  traveller with no journey is shown on C06 itself.
- C06 shows "No journey information yet" and a traveller picture instead of
  Figma's sample bus and microbus update; Alerts shows no count.
- C07 uses the new menu row; Call, Journey history, Place requests and
  Settings are not ready yet. Place requests is added to C07 (not in Figma)
  so the caretaker side has an entry point for N02 requests.
Reason: Supports several travellers without inventing data, keeps HELP and
language switching visible, and keeps every entry point honest until its
checkpoint.

### FD34 — Caretaker saved places and incoming requests (3E.2)
Status: Approved by the student (27/11/2026), including the add, edit,
review and removal flows, the 40-character limit (provisional), duplicate
names, the request screens, requests from all linked travellers, per-call
access checks, closing a request only after success, and deferring location
and familiar-route fields to journey and backend integration
Decision:
- C13 has picture and place name only. Figma's "Destination" and
  "Familiar route" fields are deferred (map location and routes come with
  the backend and 3G), and the screen says so. "Fill sample Library" is
  replaced by the real form.
- "Other place" is chosen first and needs a name; Home, Work / Centre and
  Market may keep their default label. Names are up to 40 letters and
  unique per traveller (ignoring case).
- Edit (X01) saves directly to X10, as in Figma; adding keeps the C14 check.
- Requests have no Figma frame: a menu-row list from C07, a detail screen
  (status layout) with Add a place or Close request, a close confirmation
  and "Request closed". A request closes only after the place is saved; if
  closing then fails, C15 says the request is still open.
- The request list shows every linked traveller's requests, not only the
  chosen one; Add a place chooses that traveller.
Reason: Follows Figma where it exists, avoids invented addresses and demo
controls, and never reports a change that the service did not confirm.

### FD35 — Journey monitoring, alerts and history (3E.3)
Status: Approved by the student in full (27/11/2026), including moving C11
and C19–C22 to 3H, Mark as seen, the honest C10 wording, the alert list,
the outdated-information warning with a provisional 10-minute threshold,
shared trip history and link-based access checks
Decision:
- Journeys are snapshots with an update time. After 10 minutes without an
  update C06 and C08 say the information may be out of date; nothing is
  labelled live. Steps show Completed / Now / Next / Then in words and
  icons. Check again reloads C08.
- C06 announces a new alert in words in its status card ("There is a new
  alert.") instead of a count on the Alerts button.
- An alert list (no Figma frame) sits between C06 and C09. "Acknowledge
  alert" is "Mark as seen". C10 says the alert is marked as seen and that
  the traveller is not told automatically, instead of "Anish knows you saw
  it", because nothing is sent until 3H.
- Call stays not ready on C07, C08, C09 and C10. C11 (demo call) and
  C19–C22 (settings and SMS preferences) move to 3H with calling,
  notifications and Settings, so 3E has no demo call or settings screens.
- When a screen finds that a link was removed, Back to dashboard drops the
  chosen traveller and C06 reloads the links.
Reason: Never presents old or invented journey data as current, never
claims a delivery that did not happen, and keeps calling and notification
work together in 3H.

### FD36 — Account linking and sharing consent (3F.1)
Status: Approved by the student (27/11/2026), including the single shared
link service, random six-digit single-use 10-minute codes, two-step approval
and consent, waiting/declined rows on the profiles, no demo controls, native
Share code deferred, the standard header, and the first linked caretaker as
the temporary place-request recipient
Decision:
- One `AccountLinkService` holds every relationship and answers the older
  read interfaces, so all screens and access checks use the same links. Only
  active (approved) links give access.
- The mock keeps links only inside the running app; L03 and L04 say so.
  Linking across phones needs the backend.
- Codes are random "SAR-" plus six digits, last 10 minutes, work once, and
  a new code replaces the old one. The screen shows when the code stops
  working; there is no countdown.
- Figma's "Share code" (would need a share package), "Demo code" and the
  approval demo button are left out.
- Approval takes two screens: L06 says who is asking, T10 says what will be
  shared; only "Yes, share" approves. Decline needs no confirmation because
  it grants nothing. "Not now" leaves the request waiting.
- C04/C05 (caretaker waiting/declined) are shown as "Waiting for approval" /
  "Not approved" rows on L02 rather than separate screens.
- L04's button is "Back" (it opens from C06 or L02); L05 always returns to
  the caretaker profile.
- N02 names the first linked caretaker when a traveller has several.
Reason: Consolidates links as planned, keeps consent explicit and
understandable, and avoids implying cross-device communication or adding
dependencies.

### FD37 — Connected accounts and unlinking (3F.2)
Status: Approved by the student in full (27/11/2026), including L08 for both
roles with Support, the unlink confirmation and result screens, immediate
revocation, keeping traveller data, closing requests when the last caretaker
is unlinked, preserving other links and the shared link architecture
Decision:
- L08 (`77:2691`) is the connected-account page for both roles, opened from
  the profile rows. On L02 this replaces choosing a traveller directly from
  the row (FD33): the row opens L08, whose main action is "Support <name>".
- Unlinking uses an explicit confirmation in the X02 layout (Keep link
  first) and a status result; Figma has no unlink frame.
- Either side may end its own link. Unlinking keeps both accounts' own data
  and other links; a caretaker's choice of that traveller is dropped.
- When a traveller's last caretaker is unlinked, their open place request is
  closed; with other caretakers left it stays open for them.
- Protected screens re-check links when shown again (C06) or reloaded; old
  links show "no longer linked" or lead to C06.
- The router refreshes only on sign-in and sign-out; route guards still read
  the current state on every navigation.
- Journey sharing on/off (E05–E07) is not unlinking and stays with journeys
  (3G/3H).
Reason: Gives each person control over their own links with a clear,
reversible-by-relinking confirmation, stops access immediately, and avoids
stale screens showing data after a link ends.

### FD38 — Route selection and journey preparation (3G.1)
Status: Approved by the student (27/11/2026), including the three route
kinds, the shared J02 overview, completeness validation, blocking incomplete
routes, the empty real-route service until verified data exists, and a
separate, clearly labelled practice mode for demonstrations and testing
(built in 3G.2)
Decision:
- No route data ships: the default route mock is empty because the Figma
  routes are illustrations and no verified Nepal route data exists. On a
  phone, every place says "No route is ready yet". **Open choice:** add a
  clearly labelled practice route (generic wording, no real stops, marked
  "Practice route: these are not real directions") so 3G.2 can be tried on
  the phone, or keep it empty until real data is approved.
- Three route kinds as in Figma (Easiest, Fastest, Less walking). The first
  route is shown in blue (Figma's route button); figures (time, buses,
  changes, walk minutes) appear only when the data supplies them; the step
  count comes from the steps.
- J02 is used for every route; R01/R05's picture-and-summary overview is
  not a separate screen.
- A route must board and leave each bus and end with the walk to the
  destination. Incomplete routes (like Figma's R routes, conflict C5) say
  "Not complete yet" and cannot be started.
- Start trip opens a journey entry point that accepts only a complete route;
  it is replaced by J03 in 3G.2.
- Figma's "Sample route and time." line is replaced by the practice label,
  used only for practice data.
Reason: Never presents illustrative or partial directions as real, keeps
choices simple, and gives 3G.2 a safe, validated starting point.

### FD39 — Step-by-step guidance and practice mode (3G.2)
Status: Approved by the student (27/11/2026), including the reusable step
screen, ride and transfer steps, manual confirmation with duplicate-tap
protection, the practice entry and labelling, the arrival wording and
practice separation; going back a step is approved provided progress stays
consistent, and leaving or ending an active journey must be confirmed
(built in 3G.3)
Decision:
- One step screen for all step kinds (J03–J06 and R02–R07 share the
  layout). Two step kinds are added: ride (when route data supplies it) and
  change buses (R04). Headings are generic by kind ("Get off the bus"); stop
  names appear only in the route's own instruction text.
- Each step has one confirm button; Figma's second buttons and "Tell Mum"
  wait for 3G.3 (pause, cancel, caretaker updates) and 3H (help).
- Progress moves only on the traveller's tap of the step shown; no timers
  or location. Arrival says "You said you are at <place>" rather than
  claiming the app knows.
- System Back goes back one step, leaves the journey from step 1 (pause and
  a cancel confirmation come in 3G.3) and finishes from arrival.
- Practice mode opens from D01 "Practice a trip", explains that the steps
  are made up and are not saved or shared, and shows "Practice mode — not
  real directions" on every screen. Its five generic, localized steps live
  in `lib/mock/practice_journey.dart`. Practice routes are never listed for
  saved places and create no trip records, alerts or caretaker events.
- Finished real journeys are not yet recorded in trip history; recording
  comes with 3G.3 journey events.
Reason: Keeps one instruction per screen with explicit control, never
implies GPS confirmation, and lets the flow be practised safely without
real or fabricated directions.

### FD40 — Journey lifecycle, sharing and caretaker integration (3G.3)
Status: Approved by the student (27/11/2026), with two refinements made
before the 3G.3 commit: J02 shows the sharing status before a trip starts,
and the arrival line about caretakers appears only when sharing is on, a
caretaker is linked and the journey service confirmed the arrival update
Decision:
- Journey sharing is on by default for linked caretakers (they were
  approved with T10) and can be turned off and on for the current journey
  from the pause screen. Off withdraws the current journey at once and
  stops delay alerts; it never ends the journey or unlinks. A trip with
  sharing off for any part is kept only in the traveller's history.
- E05/E06 ("Sharing is on/off") are a status line on the E04 screen, not
  separate screens; E04 is reached from the pause screen during a trip
  rather than from Settings (3H).
- "Bus is late" appears while boarding or changing buses (Figma J04) and
  raises one `runningLate` alert per report when sharing; nothing is
  generated from schedules. P01 offers Keep waiting and Choose another
  route; its "Call Mum" waits for 3H.
- J08 "Mum has been told" and "Tell Mum" are replaced by a line on J07,
  "Your caretaker can see in Sarthi that you arrived", only when sharing
  and a caretaker is linked: nothing is delivered outside the app yet.
- Caretaker wording follows the traveller's reports ("said they arrived",
  "said the bus is late"); C08 states that steps are marked by taps and
  location is not tracked. The no-journey text becomes "is not sharing a
  journey right now", so turning sharing off reveals nothing.
- Back during a journey goes back a step; from the first step, a break or a
  delay, and before signing out, it asks "End this trip?". Only one
  unfinished journey at a time.
- Each real journey creates one trip record (arrived or ended early);
  trips without a known start show only the destination.
Reason: Keeps control and consent with the traveller, gives caretakers
accurate, timestamped, traveller-confirmed information, and never claims
tracking or delivery that does not exist.

### FD41 — HELP, journey assistance and caretaker alerts (3H.1)
Status: Approved by the student (27/11/2026), with one revision before the
3H.1 commit: missed-stop guidance now says to stay calm and stay on the bus
for now, ask the driver or conductor for help, and contact the caretaker
before getting off somewhere unfamiliar (no recovery directions)
Decision:
- HELP opens H02 for signed-in travellers on every screen; for caretakers
  and before sign-in it stays visible but inactive.
- H02 has three choices: Send help request, I feel lost, Back. "Call Mum"
  waits for calling (3H.2).
- One assistance screen serves lost (H01), missed stop (J05), cannot find it
  (J06) and asking for help, with calm, direction-free guidance. The missed
  stop text says to stay calm, ask the driver or conductor, and contact the
  caretaker before getting off somewhere unfamiliar.
- Every help screen says Sarthi is not an emergency service and to ask a
  nearby adult or the police if in danger; it never says a call was made.
- Requests re-check links, use the existing alert service (new kinds: lost,
  missedStop, cannotFind) and are shown as sent only after it accepts them.
  H06 says the caretaker can see it in Sarthi instead of Figma's "Demo: Mum
  sees your request".
- With sharing on, the current step goes with the request; with sharing off,
  only if the traveller ticks "Also send my current step".
- Practice shows the same screens, labelled, and sends nothing.
Reason: Gives quick, calm help without inventing directions or claiming
emergency response or delivery, and keeps journey information under the
traveller's control.

### FD42 — Text-to-speech and phone calling (3H.2)
Status: Approved by the student in full (27/11/2026), including flutter_tts
4.2.5 and url_launcher 6.3.3, immediate Listen, the Android dialler, removing
the simulated answered/no-answer screens, authorized contact lookup with
revalidation, honest call messages and practice isolation; native-device
verification remains pending
Decision:
- Packages: flutter_tts 4.2.5 and url_launcher 6.3.3 (approved in
  principle; licences MIT and BSD-3-Clause). Both sit behind
  `SpeechService` and `CallService` so tests use fakes.
- Listen speaks the current screen's main text directly (no E09 screen),
  shows "Stop" while speaking, and stops on navigation, language change and
  journey changes. A missing Nepali/English voice is explained in a dialog;
  the person can add a voice in the phone's settings.
- Calling opens Android's dialler with the number (`tel:`); the person
  presses call. No CALL_PHONE permission. H03/C11's demo controls and H04/H05
  (answered / no answer) are not built, because the app cannot know the
  outcome; the call screen says so and offers Send help request.
- Phone numbers are the mobile numbers people signed up with, kept on the
  link and given only to the other side of an active link. Email sign-ups
  have no callable number ("<name> has no phone number in Sarthi"). The
  number is shown masked.
- Traveller call buttons sit where Figma has "Call Mum" (H02, H01/assistance,
  P01 late bus, H06); caretaker calls from C07, C08, C09, C10.
- Practice never opens the dialler.
Reason: Uses the phone's own speech and dialler with no paid or cloud
services, keeps the person in control of every call, and never claims an
outcome the app cannot see.

### FD43 — Settings, accessibility and communication preferences (3H.3)
Status: Approved by the student in full (27/11/2026); phone-number editing
deferred until the backend services exist
Decision:
- E01 (traveller) and C19 (caretaker) settings replace the "not ready"
  screen; language (E08), text size (E02) and the sign-out confirmation
  (E07) are shared by both roles. No phone number or account editing.
- Language and text size are device-wide and kept after sign-out. Large
  text adds 20% to the phone's own text size, never reduces it, and adds
  nothing beyond 2×.
- The journey sharing default and the SMS preference are per account,
  stored on the phone under the account id; they do not reach the server
  yet.
- Journey sharing default stays on (FD40); the traveller can turn it off in
  Settings or from J02 before starting. Linking and sharing are explained as
  separate; practice is never shared; the in-trip switch is unchanged.
- C20–C22 become one SMS screen that stores the preference only and says no
  SMS is sent yet; in-app alerts always stay on. No notification, Firebase
  or SMS package and no new permission.
- Every Sign out asks "Sign out?" with Stay signed in first; during a trip
  the existing end-trip confirmation is used instead. Sign-out stops speech.
Reason: Gives each role simple, honest settings that respect the phone's
accessibility settings and the traveller's control over sharing, without
claiming delivery the prototype cannot perform.

### FD44 — HELP by role, speech lifecycle, launcher branding and build numbers (3I.2A)
Status: Approved by the student in full (27/11/2026), including temporary
Material artwork until licensing is confirmed and no new dependencies
Decision:
- **HELP by role.**
  - Signed-in travellers keep H02 and help requests (FD41).
  - Caretakers get a guidance screen that links to the chosen traveller's
    Alerts and never raises an alert.
  - Before sign-in, HELP and T03's **Ask a caretaker for help** open general
    guidance: ask a trusted person (caretaker, family, teacher) and show
    them the screen.
  - It shows no account data or numbers and sends nothing.
  - From an account screen it offers Back to sign in and Forgot password.
  - HELP is inactive on the help screens themselves.
- **Speech lifecycle.** Speech stops whenever the app is not in the
  foreground (inactive, hidden, paused, detached) and never restarts by
  itself; the person taps Listen again.
- **Launcher.**
  - The icon is the SARTHI logo (`1:41`), redrawn from its vector with
    Pillow (no package).
  - The adaptive icon uses the logo's own tile colour #DAD0C7 as background
    and adds a monochrome layer.
  - The label is "SARTHI"; the application ID is unchanged.
- **Versions.**
  - versionName stays 1.0.0 until a release; versionCode goes up by one for
    every APK given to testers (now 2).
  - Each tester build goes in its own `checkpoint-<phase>-build<code>`
    folder.
  - PROGRESS.md records the base commit and checksums.
  - Signing is unchanged (debug key; not a production release).
- **Network errors.**
  - `ApiClient` returns a technical category (`ApiErrorKind`).
  - Screens show the localized wording.
Reason:
- Gives every role an honest HELP that never pretends to contact anyone.
- Stops speech from talking in the background.
- Makes the app recognisable on the home screen.
- Lets testers tell builds apart and update in place.

### FD45 — Integration modes, API foundation and session design (3I.2B)
Status: Approved by the student (27/11/2026), together with the contract
recommendations listed in BACKEND_CONTRACT_DECISIONS.md §0. The additional
conditions of A1–A4, L1–L2 and P1–P3 listed there remain open for explicit
review.
Decision:
- **Modes.** `SARTHI_MODE` selects `prototype` (default; session-only
  mocks; current tester builds), `development` (backend only; HTTP only to
  `localhost` over ADB reverse, otherwise HTTPS; never `.invalid`) or
  `production` (release build, public HTTPS host).
  - A backend mode never falls back to mock data. A missing API service
    stops start-up.
- **Errors.** Every API failure becomes an `ApiFailure`: a category, the
  backend's stable code, the status and `Retry-After`.
  - Screens show localized wording only, never server text.
  - 429 shows a calm wait message with no countdown.
- **Session.**
  - Tokens live only in secure storage, as one record.
  - The access token is refreshed shortly before it expires, or once after
    a 401. One refresh runs at a time and each request retries once.
  - A refused refresh ends the session. A network failure keeps it.
  - Sign-out revokes the session on the server (best effort) and always
    clears the phone.
  - Prototype mode keeps FD29 until decision A4.
- **Contract alignment without backend changes.**
  - Link codes use the backend format `SAR-XXXX-XXXX`.
  - Linking has rate-limit results.
  - Identifier normalization to email or E.164 is prepared for the
    adapters.
- The decisions that need the student or the backend are listed in
  BACKEND_CONTRACT_DECISIONS.md and are not assumed.
Reason: Prepares integration against the real token contract without
connecting unverified endpoints. Keeps the external testing build unchanged.
Makes it impossible for mock data to appear as real data in a
backend-connected build.
