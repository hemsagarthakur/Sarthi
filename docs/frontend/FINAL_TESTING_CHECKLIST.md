# Testing audit and final testing checklist (Phase 3I.1, updated 3I.2A)

Audit date 27/11/2026, code at `fd9c5ca`.

**Part 1** reviews the automated tests (465 at 3I.1; 543 after 3I.2A, adding
`lifecycle_help_test` (21) and `responsive_sweep_test` (56) plus one
localization test). **Part 2** is the manual checklist
for a physical Android phone.

**Nothing in Part 2 has been performed yet.** Mark an item passed only after
doing it on a phone, and record the phone model, Android version, APK file and
date. Never record participant feedback here; that belongs in the student's
evaluation, from real participants only.

## Part 1 — Automated test audit

### What exists (465 tests, all passing)

| Group | Files (tests) |
|---|---|
| Foundation, config, localization, navigation | application_foundation (6), language_switching (7), localization (6), navigation (4), provider_navigation (1), widget_test (2) |
| Shared widgets | 12 files (49): buttons, header, cards, rows, fields, step indicator, layout, gallery |
| Onboarding and authentication | onboarding (6), sign_in (6), register (7), password_recovery (9), auth_navigation (11), unit_auth (7) |
| Traveller | traveller_home (12), traveller_profile (12), traveller_requests_trips (17), unit_places (4) |
| Caretaker | caretaker (22), caretaker_places (24), caretaker_monitoring (26), unit_caretaker_places (13), unit_monitoring (5), unit_traveller_selection (6) |
| Linking | linking (8), unlink (10), integration_link_places (1, 13 steps), unit_account_link (10), unit_unlink (5) |
| Routes and journeys | route (12), journey (10), journey_lifecycle (14), unit_route (5), unit_journey (5), unit_journey_lifecycle (10) |
| Help, speech, calling | assistance (12), speech_call (16), unit_assistance (3), unit_speech_call (6) |
| Settings | settings (20), unit_settings (8) |

Counts are test declarations. Loops over languages and roles expand them to the
465 test cases that run.

### Tests that rely on mocked native services

These prove app logic only. **They are not evidence that the feature works on a
phone.**

- `FakeSpeechService`: speech_call, settings, unit_speech_call, and every
  `pumpApp` test by default.
- A fake flutter_tts engine: unit_speech_call. It checks the adapter's calls,
  not real speech.
- `FakeCallService`: speech_call and assistance. The real `tel:` launch is
  never exercised.
- SharedPreferences mock values: all preference tests.
- Secure storage backend fake: application_foundation.
- The in-memory mocks for every backend service (`lib/mock/`).

### Tests that need a real backend (none exist yet)

There are no API-backed services. When they are added, they need:
- contract tests against a local backend (never production): auth login,
  register, refresh rotation and logout;
- error-code mapping;
- link authorization (a stranger is refused);
- caretaker reads without consent are refused;
- idempotent journey events.

### Behaviour that needs a physical Android device

- Native text-to-speech in English and Nepali (voice availability, Stop,
  stopping on navigation).
- The real dialler hand-off.
- TalkBack reading order and labels; system font at maximum; display size
  (zoom).
- Release-mode start-up with the HTTPS placeholder; install and update over
  the previous build.
- App backgrounding during speech; rotation; low-end performance.
- The real Nepali font rendering (conjuncts) on device fonts.

### Critical workflows with gaps in automated coverage

| Gap | Priority |
|---|---|
| Sweep of every route template: **added in 3I.2A** (`responsive_sweep_test`: 320/412/480 dp × normal/2×/Large × EN/NE); journey steps, arrival and confirmation results rely on module tests | Covered |
| Speech on app background/resume: **handled and tested with fakes in 3I.2A** (`lifecycle_help_test`); native behaviour needs E5 | Device check |
| No test of system Back on root screens (D01/C06 close the app) | Low |
| Release-mode behaviour (`AppConfig` HTTPS only) is unit-tested; release UI is not run | Covered by the device check |
| No visual or golden comparison against Figma | Low; covered by the manual visual pass |
| Multi-account flows run inside one app session (mock limitation); cross-device is untestable until the backend exists | Blocked by backend |

### Safety-critical behaviour needing human review

Automated tests assert the wording and logic. A person must still judge it.

1. Help and assistance guidance: H02, H01 lost, missed stop, cannot find. It
   must be calm, give no directions, and include the "not an emergency
   service" note.
2. Call and help-sent messages never claim a call was answered or an alert
   was delivered.
3. Sharing explanations: what a caretaker sees, no location, practice never
   shared, sharing default.
4. Linking consent (T10, L06): "Only approve someone you know".
5. End-trip and sign-out confirmations: the safe option comes first.
6. All Nepali wording (native-speaker review).
7. Practice labelling: never confusable with a real trip.

## Part 2 — Manual testing checklist (physical Android phone)

**Setup**
- APK (3I.2A, version 1.0.0 build 2): `app/build/sarthi-testing/checkpoint-3i2a-build2/sarthi-prototype-1.0.0-build2-3i2a-arm64-v8a.apk`
  (or the universal APK in the same folder). Check its SHA-256 against
  `SHA256SUMS.txt` in that folder.
- Use made-up names. Use a mobile number only for a phone you own.
- Data is lost when the app closes, so do each section in one sitting.

Record each item as **Pass / Fail / Not done**, with notes.

### A. Install and start (release build)
- [ ] A1 Installs on Android 7.0+; "Install unknown apps" prompt understood.
- [ ] A2 Opens on Welcome with no error screen (checks the release HTTPS
  placeholder).
- [ ] A3 Launcher shows the SARTHI logo and the name "SARTHI"; on Android 8+
  the icon is not cropped badly in round or squircle masks; with themed
  icons on (Android 13+), the monochrome icon is recognisable.
- [ ] A5 Installs over the previous build (build 1) without uninstalling;
  Settings → Apps → SARTHI shows version 1.0.0.
- [ ] A4 Close and reopen: signed out, language and text size kept.

### B. Onboarding and accounts (both roles)
- [ ] B1 Start → role choice → each role's sign-in.
- [ ] B2 Register a traveller (T04 → T05 → registered) and sign in.
- [ ] B3 Wrong password → T03 → Try again; Forgot password → says not available.
- [ ] B6 T03 → Ask a caretaker for help: guidance only, no account details or
  numbers, nothing claimed as sent; Back to sign in and Forgot password work.
- [ ] B7 HELP before sign-in (role choice, sign-in): general guidance only.
- [ ] B4 Register a caretaker by email and by mobile.
- [ ] B5 A traveller account cannot sign in on caretaker sign-in (and the reverse).

### C. Traveller
- [ ] C1 D01: picture cards, New place, Practice, Recent trips, Settings, profile.
- [ ] C2 New place → ask caretaker: no-caretaker message before linking; request after.
- [ ] C3 Practice: every step, Back a step, Pause/Continue, Bus is late,
  Waiting, Missed my stop, Cannot find it, Arrival; the practice label is
  always visible; nothing reaches the caretaker.
- [ ] C4 End trip: Keep travelling first; Yes ends it.
- [ ] C5 Recent trips and trip detail after a trip (with routes; practice records none).
- [ ] C6 HELP on every traveller screen → H02 → Send help request → H06; I feel lost.
- [ ] C7 Profile → Link a caretaker → code shown.

### D. Caretaker
- [ ] D1 Link a traveller with the code → Request sent → waiting row on L02.
- [ ] D2 (As the traveller) approve → T10 consent → linked.
- [ ] D3 C06: chooser (if several), no journey state, Alerts, Saved places, More.
- [ ] D4 Saved places: add, check, save, edit, remove; appears on the traveller's D01.
- [ ] D5 Place requests: open, add the place, close the request.
- [ ] D6 Alerts: the traveller's help request appears; Mark as seen; the wording
  does not claim the traveller was told.
- [ ] D7 Journey progress and history (needs a shared, non-practice trip; not
  possible without route data — record as Not done).
- [ ] D8 L08 connected account → Unlink → confirm; the other side loses access.
- [ ] D9 Caretaker HELP: guidance screen; Open alerts goes to Alerts; no
  alert is created.

### E. Listen (native speech)
- [ ] E1 Listen reads the screen in English; the button shows Stop; Stop works.
- [ ] E2 Speech stops on navigation, language change and step change.
- [ ] E3 Nepali: spoken, or the "no Nepali voice" message (record which, and the engine).
- [ ] E4 Nothing is spoken without a tap; the password is never read.
- [ ] E5 Press Home while speaking: speech stops and does not restart on
  return; Listen shows again. Repeat with the screen lock and an incoming
  call.

### F. Calling (native dialler)
- [ ] F1 Traveller HELP → Call: the dialler opens with the caretaker's number;
  no call starts until you press call.
- [ ] F2 Caretaker More → Call: the traveller's number.
- [ ] F3 Email-registered account: "no phone number" message.
- [ ] F4 During practice the dialler never opens.

### G. Settings and sign-out
- [ ] G1 Settings → Language ↔ header pill stay in sync; survive a restart.
- [ ] G2 Text size Large: text grows; never smaller than the phone's setting.
- [ ] G3 Journey sharing off → J02 says off; change from J02; in-trip switch still works.
- [ ] G4 Caretaker SMS on: says no SMS is sent; no SMS arrives.
- [ ] G5 Sign out → Stay signed in / Sign out (both roles); during a trip → End this trip?

### H. Accessibility on device
- [ ] H1 TalkBack: every button and icon has a sensible label; options say
  selected / not selected; the reading order follows the screen.
- [ ] H2 Largest font and largest display size: nothing cut off or overlapping;
  all buttons reachable by scrolling (both languages).
- [ ] H3 Buttons easy to tap (≥48 dp; main 68 dp); no white text on gold.
- [ ] H4 No timed steps, flashing or countdowns anywhere.
- [ ] H5 Nepali text renders correctly (conjuncts, no missing glyphs).

### I. Robustness
- [ ] I1 Rotate the phone on a few screens (record behaviour).
- [ ] I2 Double-tap submit buttons: no duplicate request, place, alert or call.
- [ ] I3 Airplane mode: no change expected (mock-only build); record any error.

### Recording template

```
Date:            Tester (initials):
Phone / Android: APK file + SHA-256 checked (yes/no):
Section/item | Result (Pass/Fail/Not done) | Notes
```
