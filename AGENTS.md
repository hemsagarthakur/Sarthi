# AGENTS.md — AI Guidelines for Sarthi

Read this file in full before helping with this project. It applies to every AI tool
(Claude, Copilot, Cursor, ChatGPT, Gemini, etc.).

---

## 1. How AI agents work on this project

AI agents may write and edit code, tests and documentation in this repository.

- Follow the design docs in `docs/design/` and the rules in this file.
- Keep `flutter analyze` clean and run `flutter test` after changes.
- Make small, focused changes; mark finished screens as built in `docs/design/screens.md`.
- Record important decisions in [`docs/DECISIONS.md`](docs/DECISIONS.md).
- Record each AI session in [`docs/AI_USAGE_LOG.md`](docs/AI_USAGE_LOG.md).
- After each development phase is completed and verified, update its status in the
  root [`README.md`](README.md) and add a short summary of the completed work.
  Never mark an incomplete or unverified phase as Completed.
- Never invent user feedback, survey results or participant data — only use real data
  collected from participants.

---

## 2. Project summary

**Sarthi – Your Travel Guide** is a mobile app that helps people with intellectual and
developmental disabilities travel independently on public transport (buses and
microbuses) in Nepal, with support from caregivers.

| Users | Who |
|---|---|
| Primary (Traveller) | Teenagers and adults with intellectual/developmental disabilities who need simple travel instructions |
| Secondary (Caregiver) | Parents, family members, teachers, support-centre staff |

**Assessment route:** Option 1 — build a working app, run it on a **real device**
(not an emulator), collect feedback from 5–10 participants.

**Deadline:** 11/12/2026, 10:00.

---

## 3. Core features

| Feature | Purpose |
|---|---|
| Easy navigation | One simple travel step at a time |
| Language selection | Nepali and English |
| Listen button | Reads the current instruction aloud (text-to-speech) |
| Route selection | Choose an *easy* or *fast* route |
| Late alerts | Tell the traveller about delays |
| Help button | Call / message a caregiver in one tap |
| Caregiver dashboard | See journey progress, trip history, notifications, add places |

The final plan includes a backend, database, GPS, real-time updates, offline storage
and safety assistance in later phases. These are not implemented in Phase 1A.
Route and transport information must be verified before it is presented as live data;
prototype examples are only sample data.

**Finalised stack:** Flutter + Dart; Node.js + Express.js; MySQL via `mysql2`;
Provider; GoRouter; REST + Dio; JWT + bcrypt; Socket.IO; OpenStreetMap +
Flutter Map; Geolocator; SQLite + sqflite; Flutter TTS + Audioplayers;
Flutter Local Notifications; English and Nepali localization. Planned deployment
is Render plus MySQL-compatible hosting, with an Android APK as the final output.
See [`docs/DEVELOPMENT_PLAN.md`](docs/DEVELOPMENT_PLAN.md) for phase boundaries.

---

## 4. App flow (screens)

```
Welcome → Choose Role → Login / Register
   ├── Traveller: Dashboard → Select Destination → Choose Route
   │               → Trip Overview → Step-by-Step Navigation → Journey Completed
   └── Caregiver: Caregiver Dashboard (journey progress, history, alerts, places)
```

The visual design comes from the Figma prototype (117 frames). Before working on any
screen, read:

- [`docs/design/figma.md`](docs/design/figma.md) — overview, scope, sample data
- [`docs/design/design-system.md`](docs/design/design-system.md) — colours, type, spacing, components
- [`docs/design/user-flows.md`](docs/design/user-flows.md) — navigation between screens
- [`docs/design/screens.md`](docs/design/screens.md) — every screen with an ID (S01, J03, C06…)

Refer to screens by these IDs. Journeys, place edits and Nepali screens reuse the same
layouts, so the app needs about 40 unique screens, not 117.

---

## 5. Repository layout

```
Sarthi/
├── AGENTS.md          # this file
├── CLAUDE.md          # points Claude Code to this file and phase rule
├── README.md          # living development status and instructions
├── .gitignore         # generated and sensitive files
├── docs/              # brief, proposal, spec, design, decisions, AI log
├── backend/           # Node.js + Express.js (initialisation in Phase 1D)
├── database/          # MySQL migrations and seeds (initialisation in Phase 1E)
└── app/               # existing Flutter project
    ├── lib/
    │   ├── main.dart
    │   ├── config/    # application configuration
    │   ├── constants/ # shared constants
    │   ├── l10n/      # app_en.arb, app_ne.arb
    │   ├── theme/     # colours, text sizes, spacing
    │   ├── routes/    # GoRouter configuration
    │   ├── models/    # User, Route, Trip, TravelStep, Caregiver
    │   ├── providers/ # application state
    │   ├── services/  # tts, routes, alerts, local storage
    │   ├── screens/   # onboarding, authentication, traveller,
    │   │              # caretaker, common; one folder per screen within group
    │   ├── widgets/   # shared widgets (big buttons, listen button, help button)
    │   └── utils/     # small shared utilities
    ├── assets/        # images, icons, audio, fonts; data/ when needed
    └── test/
```

The Flutter directories are established in Phase 1C.2; most are empty until
their implementation phases. Keep new files in this layout. One screen per
folder under the appropriate `screens/` group.

---

## 6. Commands

Run from the `app/` folder:

```bash
flutter pub get        # install packages
flutter devices        # check the phone is connected
flutter run            # run on the phone
flutter analyze        # lint — must show "No issues found"
flutter test           # run tests
```

Flutter version: 3.47. Platforms: Android and iOS. Package id: `com.sarthi.sarthi`.

---

## 7. Accessibility and design rules

The users may find complex screens confusing or stressful, so these rules are
requirements, not suggestions. Flag any code that breaks them.

- **One instruction per screen** during navigation. Short sentences, plain words.
- **Icon or picture with every action** — never text alone.
- **Large tap targets:** main buttons 68 dp high, secondary 56 dp, full-width (never below 48 dp).
- **Large text:** body 24, headings 30–36 (from the design); respect the phone's text-size setting.
- **Never white text on the gold button** (contrast 2.3:1 fails) — use dark text.
- **No timed steps** — the user always taps to continue.
- **High contrast:** text/background contrast ≥ 4.5:1. Do not use colour as the only signal.
- **Listen button** on every travel step.
- **Help button** always visible on traveller screens.
- **No hard-coded text:** every string goes in both `app_en.arb` and `app_ne.arb`.
- **Semantics labels** on icons and buttons so screen readers work.
- **Calm feedback:** no flashing, no countdown pressure, friendly error messages.
- **Few choices per screen** (ideally 2–3).

---

## 8. Code conventions

- Dart style: `lowerCamelCase` variables, `UpperCamelCase` classes, `snake_case.dart` files.
- Keep `flutter analyze` clean.
- Keep widgets small; move logic into `services/`.
- No secrets or API keys in the code.
- Keep credentials out of Git. Use environment templates without real values;
  validate backend input and enforce authorization for caregiver access.
- Comment *why*, not *what*.

---

## 9. Key documents

| File | Contents |
|---|---|
| `docs/CIS099-2- MOBILE APPLICATION DEVELOPMENT - Assignment Brief - 02.html` | Assignment brief and marking rubric |
| `docs/Sarthi.pdf` | Project proposal (problem, survey, aims, features, flow) |
| `docs/Sarthi_Project_Planning_Specification.docx` | Full planning specification |
| `docs/design/figma.md` | Design overview, Figma link, scope, sample data |
| `docs/design/design-system.md` | Colours, typography, spacing, components |
| `docs/design/user-flows.md` | Flow diagrams |
| `docs/design/screens.md` | Screen inventory with IDs and build status |
| `docs/design/*.pdf`, `*.svg` | Full Figma export |
| `docs/DECISIONS.md` | Design and technical decisions with reasons |
| `docs/AI_USAGE_LOG.md` | Record of AI use |
| `docs/DEVELOPMENT_PLAN.md` | Phase roadmap and verification criteria |
