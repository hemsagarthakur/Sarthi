# Sarthi – Your Travel Guide

Sarthi is an accessible public transport guide for people with intellectual and
developmental disabilities travelling in Nepal, with support from trusted
caretakers. This README tracks development and will be redesigned for the final
project release.

## Problem and objectives

Public transport journeys can be difficult to follow when instructions are
complex, routes change, or help is hard to reach. Sarthi aims to give travellers
one clear step at a time, spoken guidance in English or Nepali, route choices,
and a simple way to ask for help. With the traveller's approval, a caretaker
can view journey progress and manage familiar places. Route information and
user feedback must be verified; prototype data is illustrative.

## Roles

- **Traveller:** selects a destination and route, follows large visual and spoken
  steps, and requests help when needed.
- **Caretaker:** supports linked travellers, reviews progress and alerts, and
  manages saved places. Linking requires the traveller's approval.

## Finalised technology stack

| Area | Technology |
|---|---|
| Mobile frontend | Flutter + Dart; Provider; GoRouter |
| API and authentication | REST + Dio; Node.js + Express.js; JWT + bcrypt |
| Database and offline storage | MySQL + mysql2; SQLite + sqflite |
| Live journey support | Socket.IO; Geolocator; OpenStreetMap + Flutter Map |
| Accessibility and communication | Flutter TTS; Audioplayers; Flutter Local Notifications; English and Nepali localization |
| Delivery | Render + MySQL-compatible hosting; Android APK |

The stack is a plan, not a list of installed dependencies. Package selection,
hosting and operational details are covered by later phases.

## Project structure

```text
sarthi/
├── app/                 # Existing Flutter Android/iOS scaffold
├── backend/             # Reserved for Node.js + Express.js
├── database/            # Reserved for MySQL migrations and seeds
├── docs/                # Assignment, design, decisions and development plan
├── AGENTS.md            # Project rules for AI-assisted work
├── CLAUDE.md            # Claude entry point and phase update rule
├── README.md            # This living development tracker
└── .gitignore           # Generated, local and sensitive files
```

The [Figma prototype](https://www.figma.com/design/P28J8SqayXLxend6sMRFpS/Sarthi-%E2%80%94-Assignment-1-Complete-Prototype?node-id=0-1)
has 117 frames. Its PDF/SVG exports and design guidance are in
[`docs/design/`](docs/design/). About 40 distinct app layouts are expected
because variants reuse layouts.

## Current development status

Phases 1A and 1B are complete: the monorepo structure and documentation are
prepared, and a local Git repository is initialized on `main` with a reviewed
baseline. The Flutter app remains the generated counter demo. Backend and MySQL
are not initialized, and no Sarthi feature is built.
The detailed phase scope and verification gates are in
[`docs/DEVELOPMENT_PLAN.md`](docs/DEVELOPMENT_PLAN.md).

| Phase | Description | Status |
|---|---|---|
| 1A | Documentation and project structure | Completed |
| 1B | Git initialisation | Completed |
| 1C | Flutter initialisation | Pending |
| 1D | Backend initialisation | Pending |
| 1E | MySQL initialisation | Pending |
| 1F | Integration and verification | Pending |
| 2 | Database and backend foundation | Pending |
| 3 | Flutter UI foundation | Pending |
| 4 | Authentication and registration | Pending |
| 5 | Profiles and account linking | Pending |
| 6 | Destinations and route management | Pending |
| 7 | Step-by-step journey navigation | Pending |
| 8 | GPS and real-time caretaker monitoring | Pending |
| 9 | Safety and emergency assistance | Pending |
| 10 | Accessibility and offline functionality | Pending |
| 11 | Integration and comprehensive testing | Pending |
| 12 | Deployment and APK generation | Pending |
| 13 | User evaluation and documentation | Pending |

### Completed phase summaries

- **1A (26/11/2026):** Reserved backend/database directories, added root
  ignore rules, reconciled architecture guidance, and documented the roadmap.
  Verified file presence and documentation consistency without installing or
  initializing later-phase components.
- **1B (26/11/2026):** Initialized local Git on `main`, reviewed trackable files
  and ignore behavior, excluded private academic originals and generated files,
  and committed the development baseline. Flutter analysis and the existing
  counter-demo test passed without fetching dependencies.

## Basic development instructions

Prerequisites for the existing app are Flutter 3.47 or newer, Dart, an Android
or iOS toolchain, and a physical phone for assessment. From `app/`, run:

```bash
flutter pub get
flutter devices
flutter run
flutter analyze
flutter test
```

The backend and database have no run commands yet. Their setup will be added
in Phases 1D and 1E. The final assessment requires a working app on a real
device and feedback from 5–10 actual participants; never fabricate results.
