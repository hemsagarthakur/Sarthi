# Sarthi – Flutter App

Source code for **Sarthi – Your Travel Guide**, a step-by-step public transport guide for
people with intellectual and developmental disabilities in Nepal, with a caregiver view.

CIS099-2 Mobile Application Development · University of Bedfordshire (PCPS College)

## Requirements

- Verified: Flutter 3.50.1 / Dart 3.14.0 at `~/development/flutter`
- AGP 9.1.1 / Gradle 9.3.1 / Android Build Tools 36.0.0
- A real Android or iOS phone with developer mode / USB debugging on

## Run

```bash
export SARTHI_FLUTTER="${HOME}/development/flutter"
export SARTHI_ANDROID="${HOME}/Library/Android/sdk"
export PATH="${SARTHI_FLUTTER}/bin:${SARTHI_ANDROID}/platform-tools:${PATH}"
flutter pub get
flutter devices
adb -s <device-id> reverse tcp:3000 tcp:3000
flutter run -d <device-id> \
  --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

## Check

```bash
flutter analyze --no-fatal-infos
flutter test
```

Flutter 3.50.1 currently reports 148 project-wide Material migration info
diagnostics but no warnings or errors. Use `flutter analyze --no-fatal-infos`
for the verified pre-migration gate; do not suppress or bulk-refactor them
without the separate `material_ui` migration review. See the root
environment-verification record for details.

## Phase 3 frontend development

Phase 3 (Flutter UI from the Figma prototype) is developed on branch
`feature/frontend`. Its plan, progress, decisions and AI-use record are in
[`docs/frontend/`](../docs/frontend/):
[plan](../docs/frontend/PHASE_3_PLAN.md) ·
[progress](../docs/frontend/PROGRESS.md) ·
[decisions](../docs/frontend/DECISIONS.md) ·
[AI usage](../docs/frontend/AI_USAGE_LOG.md).

| Sub-phase | Status |
|---|---|
| 3A — Frontend preparation and baseline verification | Completed (26/11/2026) |
| 3B — Shared UI components | Implementation complete — manual accessibility and visual checks outstanding |
| 3C — Onboarding and authentication | Implementation complete — device walkthrough pending |
| 3D — Traveller module | Implementation complete — artwork and phone spot-check outstanding |
| 3E — Caretaker module | Implementation complete — device milestone 3 outstanding; C11 and C19–C22 moved to 3H (approved) |
| 3F — Account linking and consent | Implementation complete — phone check outstanding |
| 3G — Routes and journey navigation | Implementation complete — device milestone 4 and verified route data outstanding |
| 3H — Safety, settings and accessibility | Implementation complete — phone checks (help, settings, TalkBack, largest font, speech and calling) and backend SMS/notification delivery outstanding |
| 3I — Final frontend verification | In Progress — 3I.1 audit done; 3I.2A UI refinement done (FD44 approved); UI implementation complete, subject to device testing, artwork approval, Nepali review and integration corrections; 3I.2B integration foundation done (FD45 approved), no API connected |

3A (26/11/2026): `flutter pub get` left the lockfile unchanged, `flutter
analyze` found no issues and all 26 tests passed. The Figma exports were
reviewed, about 11 reusable layouts were mapped, and missing illustrations and
design conflicts were recorded as pending requirements per sub-phase. No app
code changed and no Figma screen has been built yet.

3B.1 (26/11/2026): the shared components are in `lib/widgets/` (screen
layout, brand header with language pill, buttons, Listen/HELP row, labelled
field, illustration panel, step indicator, linked-person row), with a
debug-only component gallery and 40 component tests. Format, analysis, all 67
tests and the debug APK build pass. 3B stays In Progress until the phone
check below is done.

3B.2 (26/11/2026): picture cards, a responsive picture-card grid and
Traveller/Caretaker role cards were added and shown in the gallery. Format,
analysis, all 74 tests and the debug APK build pass. The student reported that
the gallery launches on the phone; the detailed checks below are still to do.

3C.1 (26/11/2026): S01 welcome, S02 role choice and the shared T01/C01 sign-in
screen, with validation and a temporary in-memory mock sign-in (`lib/mock/`,
no built-in accounts). In debug builds, tap **Welcome screen** on the start
view to open them. Format, analysis, 96 tests and the debug APK build pass.

3C.2 (26/11/2026): registration (T04/C02, review T05, confirmation),
password recovery (T06, T07, T09, confirmation) and the T03 try-again screen.
Mock registration lasts for the app session and allows sign-in; the mock
cannot send codes, so recovery shows "No code was sent". Format, analysis,
125 tests and the debug APK build pass.

3C.3 (26/11/2026): the app now opens on Welcome. Signing in shows a temporary
role placeholder with Sign out; the session is in memory only. The Phase 1C
views and the gallery are debug-only. Format, analysis, 137 tests and the
debug APK build pass.

3D.1 (26/11/2026): signing in as a traveller opens D01 "Where are you
going?" with a greeting, the traveller's saved places (sample places in the
mock) and New place. Choosing a place confirms it; routes, Recent trips and
Settings say they are not ready yet. Format, analysis, 154 tests and the
debug APK build pass.

3D.2 (26/11/2026): New place → N02 asks the linked caretaker (on a device
it says "No caretaker linked" until linking exists in 3F); N03 appears only
after the service confirms. Recent trips → Y01/Y02 (empty until journeys are
recorded in 3G). Format, analysis, 174 tests and the debug APK build pass.

3D.3 (26/11/2026): D01's header has a profile button next to the language
pill; it opens "My profile" (name, email or masked mobile, linked
caretakers, Link a caretaker and Settings not ready yet, Sign out). Format,
analysis, 188 tests and the debug APK build pass.

3E.1 (26/11/2026): signing in as a caretaker opens C06. With no linked
traveller it says so (linking comes in 3F); with several it asks which
traveller to support. The profile button opens "My profile" (account,
linked travellers, Sign out); More opens "Caretaker tools". Journey,
alerts, places, history, calls and settings say they are not ready yet.
Format, analysis, 220 tests and the debug APK build pass.

3E.2 (27/11/2026): Saved places on C06 lists the chosen traveller's places;
a caretaker can add, edit and remove them (removal asks first), and the
traveller's D01 shows the changes. Place requests (C07) lists requests from
linked travellers; adding the place answers one, or it can be closed. On a
device no traveller is linked yet, so the lists are empty until 3F. Format,
analysis, 260 tests and the debug APK build pass.

3E.3 (27/11/2026): C06 shows the chosen traveller's latest journey update
(marked "may be out of date" after 10 minutes) and any new alert. View
progress shows each step as Completed, Now, Next or Then; Alerts lists alerts
and lets the caretaker mark one as seen; Journey history lists finished
trips. On a device there are no journeys or alerts until 3G/3H. Format,
analysis, 292 tests and the debug APK build pass.

3F.1 (27/11/2026): a traveller can make a short code (Profile → Link a
caretaker), a caretaker enters it (Link a traveller), and the traveller
approves after seeing what will be shared. Only approved links give access.
In this test version links exist only on this phone while the app is open:
register both accounts, then sign in as each in turn. Format, analysis, 315
tests and the debug APK build pass.

3F.2 (27/11/2026): tapping a linked person on a profile opens their account
page, where either side can unlink after a confirmation; access stops at
once and each account keeps its own data. An automated test runs the whole
flow (register both, link, place request, add/edit/remove a place, unlink).
Format, analysis, 334 tests and the debug APK build pass.

3G.1 (27/11/2026): tapping a saved place (or Repeat trip) opens "Choose
your route". There is no verified route data yet, so on a phone it says no
route is ready; with route data it lists Easiest/Fastest/Less walking, the
overview lists the steps, and only a complete route can be started. Format,
analysis, 352 tests and the debug APK build pass.

3G.2 (27/11/2026): starting a complete route shows one step at a time
("STEP 1 OF 4", the instruction, one button) until "You have arrived!".
Nothing moves on by itself. "Practice a trip" on the home screen runs a
made-up journey labelled "Practice mode — not real directions" on every
screen; it is not saved or shared. Format, analysis, 368 tests and the
debug APK build pass.

3G.3 (27/11/2026): a trip can be paused and continued at the same step,
the traveller can say the bus is late, end the trip (after confirming) or
arrive, and can turn journey sharing off. Linked caretakers see the
confirmed step and these reports on C06/C08 with the time, a late-bus
alert, and the trip in history. Practice trips report nothing. Format,
analysis, 390 tests and the debug APK build pass.

3H.1 (27/11/2026): HELP works on every traveller screen. It opens "Help
is here" with Send help request and I feel lost; during a trip, "I missed my
stop" and "I cannot find it" give calm guidance. Requests go to linked
caretakers' alerts in Sarthi (nothing is sent outside the app), and every
help screen says Sarthi is not an emergency service. Format, analysis, 409
tests and the debug APK build pass.

3H.2 (27/11/2026): Listen reads the current screen aloud with the phone's
own voice (English or Nepali, if installed) and can be stopped; Call opens
the phone app with a linked person's number, and the person presses call.
Packages added: flutter_tts 4.2.5 and url_launcher 6.3.3. Format, analysis,
432 tests and the debug APK build pass (tests use fakes for speech and the
dialler).

3H.3 (27/11/2026): Settings for travellers (language, text size, journey
sharing, trusted caretakers) and caretakers (language, text size, SMS
updates, linked travellers), with a "Sign out?" confirmation for both. Large
text adds to the phone's own text size and never reduces it. A traveller can
choose whether new trips are shared; the SMS choice is saved but no SMS is
sent yet. Format, analysis, 465 tests and the debug APK build pass.

3I.1 (27/11/2026): Audit only, with no app changes. Documents in
`docs/frontend/`:
- FRONTEND_AUDIT.md
- FIGMA_COVERAGE_MATRIX.md
- BACKEND_INTEGRATION_READINESS.md
- FINAL_TESTING_CHECKLIST.md

New ARM64 testing APK in
`build/sarthi-testing/checkpoint-3h3-fd9c5ca/`. No build has run on a phone
yet.

3I.2A (27/11/2026):
- After a failed sign-in, **Ask a caretaker for help** gives guidance only.
- HELP works before sign-in (guidance) and for caretakers (guidance and
  Alerts).
- Listen stops when the app leaves the screen.
- The launcher shows the SARTHI logo and the name "SARTHI".
- Version 1.0.0+2.
- Network error wording is localized.
- A responsive sweep tests every screen template at 320/412/480 dp with
  normal, 2× and Large text in both languages.
- Format, analysis, 543 tests and the debug APK pass.
- Testing APKs (ARM64 and universal) are in
  `build/sarthi-testing/checkpoint-3i2a-build2/`. Not run on a phone.

3I.2B (27/11/2026), integration foundation; no API is connected yet:
- Build modes with `--dart-define=SARTHI_MODE=…`:
  - `prototype` (the default): mocks, as in the tester builds;
  - `development`: a local backend at `http://localhost:3000` through
    `adb reverse tcp:3000 tcp:3000`, or HTTPS;
  - `production`: a future release build.
- A backend mode never uses mock data. Until the API services exist
  (3I.2C), it stops at start-up.
- The API client, localized error mapping and a session manager that keeps
  tokens in secure storage are ready and tested with a fake network.
- Link codes now look like the backend's (`SAR-7K3M-P9Q2`).
- Too many linking tries shows a calm "please wait" message.
- Format, analysis, 570 tests and the debug APK pass.

### External testing APKs (27/11/2026)

Build from `app/` (the define is required: release builds refuse a non-HTTPS
API address; the prototype makes no network calls):

```bash
flutter build apk --release --split-per-abi --dart-define=SARTHI_API_BASE_URL=https://api.sarthi.invalid
```

Recommended for testers: the arm64-v8a APK (19.6 MB); universal 54.2 MB.
Instructions, checklist and feedback template:
[`docs/frontend/testing/EXTERNAL_TESTING.md`](../docs/frontend/testing/EXTERNAL_TESTING.md).

### Speech and calling check on Android (3H.2; not yet done)

Automated tests do not prove these work on a phone. On the phone:
1. Settings → System → Text-to-speech: note the engine and whether English
   and Nepali voices are installed.
2. In Sarthi (English): tap Listen on the home screen — it reads "Where are
   you going?"; the button shows Stop; tap Stop — speech stops.
3. Start a practice trip; tap Listen — it reads the practice label, step
   count and instruction; tap the step button while speaking — speech stops.
4. Tap Listen, then open another screen — speech stops; tap Listen, then
   switch to नेपाली — speech stops.
5. In Nepali: tap Listen — Nepali is spoken, or the "no Nepali voice"
   message appears if none is installed (record which).
6. Confirm nothing is spoken without tapping Listen, and that the sign-in
   screen never reads a typed password.
7. Register a traveller and a caretaker with mobile numbers (use your own
   test numbers), link them, then as the traveller tap HELP → Call: the phone
   app opens with the caretaker's number and no call starts until you press
   call. Return to Sarthi — it says only "The phone app was opened."
8. As the caretaker: More → Call: the traveller's number opens in the phone
   app.
9. With an account registered by email: Call says there is no phone number.
10. During a practice trip, Call never opens the phone app.

### Settings check on Android (3H.3; not yet done)

1. As a traveller: Settings → Language → नेपाली; the header shows EN and the
   app is in Nepali; restart the app — still Nepali; switch back with the
   header pill — Settings shows English selected.
2. Settings → Text size → Large: text grows; set the phone's font to the
   largest size — Sarthi's text is never smaller than the phone's; scroll
   each settings screen and check nothing is cut off.
3. Settings → Journey sharing → Do not share my trips; open a route (J02) —
   it says sharing will be off; change it from J02; start a trip and check
   the caretaker sees updates only when sharing is on.
4. Sign out → Stay signed in (still signed in); Sign out → Sign out (sign-in
   screen; language and text size unchanged). Start a trip and sign out —
   "End this trip?" appears instead.
5. As a caretaker: Settings → SMS updates → on: it says no SMS is sent yet;
   no SMS arrives.
6. Repeat 1–5 with TalkBack on: options are read as selected / not selected.

### Journey walkthrough on Android (device milestone 4)

Pending. Use Practice a trip (no verified routes exist yet), in English and
Nepali with the largest font: confirm each step, go back a step, pause and
continue, open Journey sharing, end the trip (Keep travelling first), and
try signing out during a trip. With a linked caretaker and route data, also
check C06/C08, the late-bus alert and both trip histories.

### Linking walkthrough on Android (3F phone check)

Not yet performed. Links exist only while the app stays open, so do not
close it between steps. In English, then Nepali, with the largest font:
1. Register a traveller and a caretaker (Create account on each sign-in).
2. As the traveller: Profile → Link a caretaker; note the code.
3. Sign out; as the caretaker: Link a traveller → enter the code → "Request
   sent"; C06 still shows no traveller.
4. Sign out; as the traveller: Profile → the request → Yes → read what is
   shared → Yes, share → "Accounts linked".
5. As the traveller: New place → ask the caretaker → "Request sent".
6. As the caretaker: C06 shows the traveller; More → Place requests → Add a
   place; then edit and remove it; check the traveller's home each time.
7. As either: Profile → the linked person → Unlink → Keep link (nothing
   changes) → Unlink again → Unlink → "Accounts unlinked"; the caretaker's
   C06 is empty and the traveller's places remain.

### Caretaker walkthrough on Android (device milestone 3)

Not yet performed. On the phone, with English and Nepali and the largest
font: sign in as a caretaker; check C06 says no traveller is linked; open the
profile (account details, Sign out), and check each "not ready yet" screen
has Back. Linked travellers, places, requests, journeys and alerts can only
be exercised on a device after linking (3F) and journeys (3G).

### 3C account walkthrough on Android (device milestone 2)

Mock accounts last only until the app closes. Password recovery cannot finish
without the backend and says "No code was sent".

1. Install: `flutter run --debug -d <phone-serial>` from `app/`.
2. Welcome → Start → Who are you? → I am travelling → Traveller sign in.
3. Login with empty fields, then a bad email: friendly messages with icons.
4. Create account → fill name, email or mobile, password (8+) → Continue →
   check the masked details → Edit details keeps them → Create account →
   "Your account is ready" → system Back goes to sign in.
5. Sign in with that account → "You are signed in" → system Back does not
   reopen sign in → Sign out returns to Traveller sign in.
6. Wrong password → T03 → Try again (password cleared) → Forgot password? →
   Send reset code → "No code was sent".
7. Repeat 4–5 as a caretaker; a traveller account must not sign in as a
   caretaker.
8. Switch to Nepali on several screens; check text and layout.
9. Largest system font: every button reachable by scrolling, nothing cut off.
10. TalkBack: fields read with their labels; errors are announced.
11. Record phone, Android version, date and issues in
    `docs/frontend/PROGRESS.md`.

### 3B component check on Android

Once the shared components and the debug-only gallery (FD19) exist:

1. Connect the Realme phone with USB debugging and run
   `flutter run --debug -d <phone-serial>` from `app/`.
2. Tap **Component gallery** under Start on the Welcome screen (debug builds
   only; route `/debug/components`).
3. Check criteria V1–V9 from the
   [component guide](../docs/frontend/PHASE_3B1_COMPONENT_GUIDE.md#6-visual-acceptance-criteria)
   in English and Nepali.
4. Repeat at the largest system font size (Settings → Display → Font size).
5. Turn on TalkBack and check that each control is read once with a clear label.
6. Record the phone model, Android version, date and any issue in
   `docs/frontend/PROGRESS.md`.

### Illustration assets

Original Figma artwork is in `assets/images/` as transparent PNGs named
`artwork_<name>.png`, at 140 dp base size with `2.0x/` and `3.0x/` variants:
place, bus, done (star) and help (warning), registered in `pubspec.yaml` and
listed in `lib/constants/app_artwork.dart`. Home, centre, market, walk,
Traveller, Caretaker and phone artwork are held outside the app in the
Git-ignored `docs/frontend/pending-assets/` folder until provenance, licence
and usage are confirmed; components show a temporary Material icon for them
(FD20). See
FD15 in [frontend decisions](../docs/frontend/DECISIONS.md).

## Current state

The Android and iOS Flutter scaffold exists. `lib/main.dart` loads non-sensitive
preferences and launches `SarthiApp` from `lib/app.dart`. A temporary
`screens/common/foundation_screen.dart` displays the original logo, three
verification labels and temporary language controls using the Sarthi theme.
Widget tests check loading, theme values and a narrow screen at 2× text scale.
Navigation tests cover the initial route, path and named forward navigation,
Back, and unknown paths.
These are temporary checks, not Figma screens or travel features. English and
Nepali resources cover every current temporary-view message. GoRouter and
Provider are wired into the root app. English/Nepali selection is active and
persisted; secure storage and Dio are prepared, but no API endpoint or
authentication flow is active. Other modular directories still contain only
`.gitkeep` files. See the root
[README](../README.md) for the full stack and phase tracker.

## Application state and configuration

`AppState` holds the saved language code (`en`/`ne`) and large-text preference
with safe defaults (`en`, off). It notifies listeners when values change.
`PreferencesService` persists only these non-sensitive settings through
SharedPreferences and falls back on missing or invalid stored values. The root
provides stable `AppState`, `AppConfig`, `ApiClient` and `SecureTokenStore`
instances without recreating GoRouter on state changes. The saved language
drives `MaterialApp.router` through Provider, so a selection updates the app
immediately without resetting the route or Back history. Writes are serialized
to keep rapid choices in order. If saving fails, the chosen language remains
active for this session and a localized message invites a retry; on the next
launch, the last saved language is restored. Missing or invalid saved values
default to English. The temporary foundation controls display both choices,
the selected choice and its screen-reader selected state. Since 3H.3 the
Settings screens choose language and text size for both roles (device-wide,
kept after sign-out); the journey sharing default and SMS preference are
saved per account id in the same store.

## Localization

`l10n.yaml` configures `flutter gen-l10n` with `lib/l10n/app_en.arb` and
`app_ne.arb`. Generated `AppLocalizations` classes live in
`lib/l10n/generated/` and are registered in `MaterialApp.router` with English
and Nepali supported locales. The installed Flutter SDK supplies Nepali
Material, Widgets and Cupertino delegates. The temporary foundation,
navigation-check and unknown-route views use generated strings for visible
text and accessibility labels; SARTHI remains the brand wordmark in both
languages. No actual Figma screen has been translated.

Run from `app/` after editing an ARB:

```bash
flutter gen-l10n
flutter analyze --no-pub
flutter test --no-pub
```

The iOS Info.plist declares `en` and `ne`; iOS device behavior was not tested.
Automated tests verify key parity, both locale views, 320 dp layout at 2× text
scale, the bundled font registration and the Devanagari characters in use.
Tests also cover live switching, persistence, save failure, route history and
both language controls at 320 dp/2× text scaling. Actual visual glyph shaping,
readability and storage behavior still need a physical-device check in 1C.8C.

`SecureTokenStore` reserves read, write and delete methods for a future access
token using FlutterSecureStorage. Tests use a fake backend; no token or login
flow exists, and Android secure storage needs physical-device verification in
1C.8. The Dio client has a base URL and 10-second connect/15-second receive
timeouts, plus safe error categories. It makes no requests yet.

The API URL comes from `SARTHI_API_BASE_URL` via `--dart-define`. Debug builds
default to `http://localhost:3000` for future Android USB development:

```bash
adb reverse tcp:3000 tcp:3000
flutter run --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

No backend exists yet, so these commands describe the future integration
setup; network connectivity is deferred to Phase 1F. The debug Android
network policy permits cleartext only for `localhost`. Production requires a
real HTTPS API URL; an insecure URL causes configuration validation to fail
at app startup:

```bash
flutter build apk --release --dart-define=SARTHI_API_BASE_URL=https://api.example.org
```

Replace the example host when deployment is configured. Never put tokens or
credentials in `--dart-define` or SharedPreferences.

## Active navigation

`lib/routes/app_route_names.dart` holds active names and paths;
`lib/routes/app_router.dart` registers them and handles unknown paths.
`SarthiApp` uses `MaterialApp.router` and owns its router for the app lifetime.

| Path | Name | View |
|---|---|---|
| `/` | `foundation` | Temporary logo and navigation check entry |
| `/navigation-check` | `navigationCheck` | Temporary forward/Back verification view |

The foundation view offers a path-based and a named-route action. An unknown
path shows a friendly fallback with a Home action. Future onboarding,
authentication, traveller, caretaker, profile, linking, journey and settings
routes are documented in the [development plan](../docs/DEVELOPMENT_PLAN.md),
but are not registered. Physical-device navigation review is deferred to 1C.8.

The theme in `lib/theme/` uses Figma's peach background (`#F7E4DB`), gold
action (`#E59D46`), burgundy brand (`#671313`), dark ink (`#25282A`), mint
Listen colours (`#E2F3E9`/`#225338`), blue info (`#3B6E8C`) and the remaining
documented accent/surface colours. Shared buttons are at least 68 dp high;
text fields are at least 58 dp high. Inter renders Latin text, with Noto Sans
Devanagari as the Nepali fallback. Both font licenses are in `assets/fonts/`.
`assets/images/sarthi_logo.png` is an export of original Figma node `1:41`;
the full academic prototype exports remain excluded from Git. No other artwork
was registered. Real-device visual and language review is deferred to 1C.8.

## Phase 1C.8C physical Android check

The automated gate passed: `flutter gen-l10n`, formatting, analysis with no
issues, all 26 tests and the Android debug APK build. The APK contains the
original logo and both bundled fonts. During the automated session no phone
was connected. The student subsequently reported successful installation and
launch on a Realme RMX3471 (Android 14), with visual checks of the logo,
theme, typography, English/Nepali text, switching and navigation screen.
The remaining checklist items are deferred to Phase 1F. Enable USB debugging,
connect and unlock the phone, and accept its authorization prompt. Use the
serial shown by `devices -l` in place of `<phone-serial>`:

```bash
cd /Users/harshitthakur/Desktop/sarthi/app
SARTHI_ADB=/Users/harshitthakur/Documents/Build_with_ai/.tooling/android-sdk/platform-tools/adb
"$SARTHI_ADB" devices -l
flutter devices
SARTHI_DEVICE_ID='<phone-serial>'
flutter build apk --debug --no-pub -t lib/main.dart
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" install -r build/app/outputs/flutter-apk/app-debug.apk
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" shell am start -n com.sarthi.sarthi/.MainActivity
```

The selected phone must show `device`, not `unauthorized`, in ADB output.
To view live Flutter logs, run
`flutter run --debug --no-pub -d "$SARTHI_DEVICE_ID" -t lib/main.dart`.
For the persistence check, select Nepali, then force-stop and reopen the app:

```bash
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" shell am force-stop com.sarthi.sarthi
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" shell am start -n com.sarthi.sarthi/.MainActivity
```

Repeat after selecting English. Record the phone model, Android version,
date, result and any screenshot or error for each item; omit the full device
serial and private data from Git.

- [ ] APK installs and the application launches without a crash.
- [ ] Original Sarthi logo, peach background, gold buttons and typography look correct.
- [ ] English text is readable; Nepali glyphs are complete and readable.
- [ ] English → Nepali and Nepali → English switching updates every visible label.
- [ ] The chosen language survives force-stop and reopening in both directions.
- [ ] Next and By name reach the navigation check; its Back action returns.
- [ ] The Android system Back gesture/button returns from the navigation check.
- [ ] At a large system font size, all content is reachable by scrolling and no text overflows.
- [ ] The app remains stable throughout the walkthrough.
- [ ] The native secure-storage probe below reports PASS and leaves no test value.

For the native secure-storage check, run the separate debug-only entry point
with the same phone. It writes a fixed, non-sensitive value under a dedicated
test key, reads it, deletes it in `finally`, then checks it is absent. It
clears any leftover test key at the start of a rerun. No real token or
credential is used and the normal app has no probe screen.

```bash
flutter run --debug --no-pub -d "$SARTHI_DEVICE_ID" -t tool/secure_storage_probe.dart
```

Wait for `SARTHI secure-storage probe PASS: write, read, delete` in the
terminal. If it fails or the run is interrupted, rerun the probe to clear its
dedicated key and report the error. The probe temporarily replaces the normal
debug app binary; reinstall the normal entry point afterward:

```bash
flutter run --debug --no-pub -d "$SARTHI_DEVICE_ID" -t lib/main.dart
```

Native secure storage, full language preference persistence, large system
font behavior and complete forward/Back navigation have not been confirmed;
verify them in Phase 1F. Do not treat the APK build or mocked widget tests as
physical-device evidence.

## Modular code layout

```
lib/
├── main.dart
├── app.dart
├── config/  constants/  theme/  routes/
├── models/  providers/  services/
├── screens/
│   ├── onboarding/  authentication/  traveller/
│   └── caretaker/  common/
├── widgets/  utils/
└── l10n/         # English and Nepali ARBs plus generated classes
assets/
├── images/  icons/
└── audio/  fonts/
test/             # unit and widget tests
```

The verification views use generated English and Nepali strings. They remain
temporary and do not count as implemented Figma frames.

Create individual screen folders within the appropriate `screens/` group when
implementing them. `assets/data/` can be added when route data is needed.

## Installed foundation packages

| Package | Resolved version | Planned role |
|---|---|---|
| provider | 6.1.5+1 | App state |
| go_router | 18.1.4 | Navigation |
| dio | 5.11.1 | REST requests |
| flutter_secure_storage | 11.2.0 | Sensitive local values |
| shared_preferences | 2.5.6 | Non-sensitive preferences |
| flutter_localizations | Flutter SDK | English/Nepali localization support |
| intl | 0.20.3 | Locale-aware formatting; matches Flutter SDK constraint |
| connectivity_plus | 6.1.5 | Reconnection signal for pending journey progress |
| sqflite | 2.4.6 | Account-scoped active-journey cache and durable event queue |

The lockfile holds `shared_preferences_android` at 2.4.28 and
`path_provider_android` at 2.2.23. These stable pre-JNI implementations use
the existing Android SDK for the debug build. A generic `flutter pub upgrade`
may select JNI-based releases that require Android CMake; review this before
upgrading. A build attempt also installed Android Platform 34 automatically
before it could be stopped; the final successful build did not use CMake.

Later integration phases now use Flutter Map, Geolocator, sqflite, Flutter TTS
and Socket.IO. Audioplayers and Flutter Local Notifications remain deferred;
do not infer delivery from a local network signal or a queued journey event.
