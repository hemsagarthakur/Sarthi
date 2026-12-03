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

The table above is the final project target, not a claim that every planned
technology is installed. Phase 1 verified this implemented baseline:

| Area | Phase 1 verified technology |
|---|---|
| Mobile foundation | Flutter 3.47.0; Dart 3.13.0; Provider 6.1.5+1; GoRouter 18.1.4; Dio 5.11.1; SharedPreferences 2.5.6; Flutter Secure Storage 11.2.0; Flutter localization and intl 0.20.3 |
| Local API | Node.js 24.13.0; npm 11.6.2; Express 5.3.0; dotenv 18.0.10; cors 2.8.6; Helmet 8.3.0 |
| Database boundary | MySQL Community Server 9.5.0; mysql2 3.24.6 promise API; restricted `sarthi_app@127.0.0.1` account |
| Verification | Flutter test; Jest 29.7.0; Supertest 7.3.2; physical Android 14 device through ADB reverse |

Phase 4 added bcrypt 6.0.0, jsonwebtoken 9.0.3 and libphonenumber-js 1.13.17
to the backend. Socket.IO, maps/GPS, SQLite, TTS, audio, notifications, hosting
and signed release delivery remain assigned to later phases.

## Project structure

```text
sarthi/
├── app/                 # Existing Flutter Android/iOS scaffold
├── backend/             # Express foundation and reusable MySQL data-access boundary
├── database/            # Approved schema, migrations and development-only demo seeds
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

Phase 1 project initialization is Completed across 1A–1F. Phase 1F.3 closed
the evidence and documentation gate on 27/11/2026 without repeating the final
regressions already recorded in 1F.2. Phase 2 is Completed on `main`: Phase 2.1
approved the schema, Phase 2.2 implemented migrations, Phase 2.3 established
development seeds and data access, and Phase 2.4 finalized the architecture
contract. Phase 4 is Completed: backend and Flutter authentication now provide
registration, separate sign-in, refresh rotation, `/me` restoration and logout. The
Phase 5 now provides verified, Flutter-connected self-profile/preferences and
traveller–caretaker linking. Phase 6 now provides verified, Flutter-connected
saved destinations, targeted place requests and read-only verified-route
discovery. Both phases passed their acceptance and actual-HTTP integration
gates and are Completed. Phase 7 now connects verified-route journey start,
ordered bilingual progress, pause/resume/delay/arrival/early ending,
restoration, per-journey consent, caretaker progress and authorized history.
Its isolated lifecycle and actual Flutter HTTP gates passed. The
Phase 8 implementation adds foreground Traveller GPS, authenticated Socket.IO
updates and an authorized caretaker OpenStreetMap view. Its isolated realtime
and actual Flutter–Express–Socket.IO–MySQL gates passed; physical two-device
tracking remains pending. Phase 8.1 independently loads C06 journey and alert
status, so the pending alerts backend cannot hide a valid journey or no-journey
result. Phase 8.2 verifies Flutter 3.50.1/Dart 3.14.0 with AGP 9.1.1,
Gradle 9.3.1 and the development Android APK. Phase 8.3 adds an isolated,
reversible fictional route fixture for the existing linked emulator accounts;
its real route-discovery and journey-start API checks passed. The local
Phase 9 implementation now connects HELP and all five assistance types to
persisted, recipient-scoped alerts, authenticated Socket.IO delivery,
Caretaker history/acknowledgement and time-limited contact access. It supports
appropriate assistance outside a journey without changing location consent.
Phase 10 now keeps the active verified journey and ordered progress events in
account-scoped SQLite storage, restores them after restart, and synchronizes
with the existing idempotent journey API when connectivity returns. Traveller
screens state online/offline/synchronizing/conflict conditions, never claim
offline HELP or GPS delivery, and use only installed Android TTS voices.
The local
`sarthi` database contains the 13 approved
essential tables plus the later authentication, place-request, location,
alert, navigation-configuration and simulation additions in its 25-entry
migration ledger. Fictional development fixtures are clearly namespaced and
kept separate from genuine verified transport information.
The completed frontend implementation from `feature/frontend` is now combined
with this backend on the isolated `integration/sarthi` branch. Authentication
uses the actual Phase 4–7 APIs in backend mode while later services fail
explicitly; prototype mode retains its mocks. The backend-connected build was
installed and launched on a physical Android 14 device through ADB reverse.
Historical frontend records remain under `docs/frontend/`; the
controlled merge baseline is recorded under `docs/integration/`.
On 28/11/2026 a student-requested change (D64) hid HELP before sign-in,
split registration into separate email and mobile fields with a confirm
password, lowered the password minimum to 8 characters and changed link codes
to `SAR-` plus six digits; automated checks passed, device testing is pending.
The local Express process exposes separate liveness and database-readiness
checks. Its reusable pool and data-access helpers connect to local MySQL only as
the restricted runtime account. Express never loads migration credentials.
No live route data, GPS API or realtime feature is claimed. Phase 6 never
exposes the draft demonstration routes or fabricates
transport information. Future backend features must follow
[`backend/ARCHITECTURE.md`](backend/ARCHITECTURE.md).
The detailed phase scope and verification gates are in
[`docs/DEVELOPMENT_PLAN.md`](docs/DEVELOPMENT_PLAN.md).

| Phase | Description | Status |
|---|---|---|
| 1 | Project initialization | Completed |
| 1A | Documentation and project structure | Completed |
| 1B | Git initialisation | Completed |
| 1C | Flutter initialisation | Completed (deferred device checks passed in 1F.2) |
| 1C.1 | Toolchain and baseline verification | Completed (device check deferred to 1C.8) |
| 1C.2 | Modular folder structure | Completed |
| 1C.3 | Essential dependency installation | Completed |
| 1C.4 | Application entry point | Completed |
| 1C.5 | Theme, typography and assets | Completed (visual/device review deferred to 1C.8) |
| 1C.6 | GoRouter navigation | Completed (device check deferred to 1C.8) |
| 1C.7 | Provider and application configuration | Completed (device/API checks passed in 1F.2) |
| 1C.8 | Localization and final verification | Completed (deferred device checks passed in 1F.2) |
| 1C.8A | Localization configuration | Completed (device visual review deferred to 1C.8C) |
| 1C.8B | Language switching and preference verification | Completed (device review deferred to 1C.8C) |
| 1C.8C | Final integration and physical-device verification | Completed checkpoint (deferred device checks passed in 1F.2) |
| 1D | Backend initialisation | Completed |
| 1D.1 | Node.js and npm environment verification | Completed |
| 1D.2 | Backend initialization and modular folder structure | Completed |
| 1D.3 | Essential backend dependency installation | Completed |
| 1D.4 | Express server and health-check endpoint | Completed |
| 1D.5 | Environment configuration and security middleware | Completed |
| 1D.6 | Centralized error handling and response structure | Completed |
| 1D.7 | Automated testing and final backend verification | Completed |
| 1E | MySQL initialisation | Completed |
| 1E.1 | MySQL environment and server verification | Completed |
| 1E.2 | Sarthi database and restricted database user | Completed |
| 1E.3 | MySQL driver installation | Completed |
| 1E.4 | Database configuration and connection pool | Completed |
| 1E.5 | Database connectivity and health verification | Completed |
| 1E.6 | Database testing and final verification | Completed |
| 1F | Integration and verification | Completed |
| 1F.1 | Context recovery, integration preflight and connectivity preparation | Completed |
| 1F.2 | Full-stack integration and native Android verification | Completed |
| 1F.3 | Final documentation and Phase 1 completion | Completed |
| 2 | Database and backend foundation | Completed |
| 2.1 | Database schema design and planning | Completed |
| 2.2 | Migration infrastructure and schema implementation | Completed |
| 2.3 | Seed data and database access layer | Completed |
| 2.4 | Backend foundation finalization | Completed |
| 3 | Flutter UI foundation | Combined on `integration/sarthi`; Phase 4–7 API checks passed |
| 4 | Authentication and registration | Completed (28/11/2026) |
| 5 | Profiles and account linking | Completed (28/11/2026) |
| 6 | Destinations and route management | Completed (28/11/2026) |
| 7 | Step-by-step journey navigation | Completed (28/11/2026) |
| 8 | GPS and real-time caretaker monitoring | Completed (29/11/2026; two-device manual verification pending) |
| 8.1 | Integration bug fix: independent C06 journey and alert status | Completed (29/11/2026) |
| 8.2 | Environment verification and stabilization | Completed (29/11/2026) |
| 9 | Safety and emergency assistance | Completed (29/11/2026) |
| 10 | Accessibility and offline functionality | Completed (29/11/2026; device voice/reconnection review remains in final testing) |
| 11 | Integration and comprehensive testing | In progress |
| 11.1 | Email OTP and password recovery | Implemented — automated verification and development APK passed; real-account email workflow pending manual verification |
| 12 | Deployment and APK generation | In progress — private Railway MySQL TLS/SQL verified; provisioning, API and signing pending |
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
- **1C.1 (26/11/2026):** Verified Flutter/Dart, Android SDK, Java/Gradle,
  project configuration and Git. Analysis, the existing widget test and the
  offline debug APK build passed. Physical-device launch is deferred to 1C.8.
- **1C.2 (26/11/2026):** Added the requested modular `lib/` groups and asset
  directories with trackable `.gitkeep` files. Existing app logic and package
  configuration were unchanged; Flutter analysis and tests passed.
- **1C.3 (26/11/2026):** Added Provider, GoRouter, Dio, secure storage,
  preferences, Flutter localizations and intl. Dependency resolution, analysis,
  tests and debug APK build passed. Android implementation packages were locked
  to compatible pre-JNI releases; see the app README and decision D8.
- **1C.4 (26/11/2026):** Replaced the generated counter app with a minimal
  Sarthi entry point, root widget, temporary foundation screen and matching
  smoke test. Analysis, test and Android debug APK build passed without
  dependency or platform changes.
- **1C.5 (26/11/2026):** Verified Figma tokens and the original logo in read-only
  mode; configured the palette, Inter/Noto Sans Devanagari typography, spacing,
  18 dp component radius, accessible button/card/input styles and one approved
  logo asset. Formatting, analysis, two widget tests and debug APK build passed.
  Narrow-viewport 2× text scaling and asset loading passed in tests. Visual
  inspection and physical Android verification remain for 1C.8.
- **1C.6 (26/11/2026):** Wired GoRouter through `MaterialApp.router` with a
  central route map, the foundation initial route, one temporary verification
  route and a safe unknown-route return. Path, named, Back and error navigation
  tests passed alongside the existing theme/asset tests; analysis and debug APK
  build passed. Future Figma routes remain documented but unregistered.
  Physical-device navigation verification is deferred to 1C.8.
- **1C.7 (26/11/2026):** Added a Provider-backed `ChangeNotifier` for saved
  language and large-text preferences without applying localization yet.
  Added mock-tested preferences and secure-token abstractions, validated
  environment-based API configuration, and configured a Dio client without
  requests or endpoints. Debug Android permits localhost HTTP for future
  `adb reverse` use; production configuration requires HTTPS. All 13 tests,
  analysis and debug APK build passed with unchanged package versions.
  Physical-device and secure-storage checks remain for 1C.8; backend
  connectivity remains for 1F.
- **1C.8A (26/11/2026):** Added Flutter-generated English and Nepali
  localizations for all 13 messages on the temporary foundation, navigation
  and unknown-route views, including accessibility labels. Material, Widgets
  and Cupertino delegates support Nepali in the installed SDK. Generation,
  formatting, analysis, all 18 tests and debug APK build passed. The bundled
  Noto font covers all Devanagari code points used in the ARB. Saved language
  preference behavior is unchanged; interactive switching remains for 1C.8B
  and real-device visual review for 1C.8C.
- **1C.8B (26/11/2026):** Connected the saved language to `MaterialApp.router`
  through Provider and added accessible English/Nepali controls to the
  temporary foundation view. Language changes update immediately, save in
  selection order, and restore before startup; missing or invalid values use
  English. A failed save leaves the current language usable and shows a
  localized retry message. Localization generation, formatting, analysis,
  all 26 tests and the Android debug APK build passed. Navigation history
  survives switching. Physical-device review remains for 1C.8C.
- **1C.8C (26/11/2026):** The automated integration gate passed 26 tests and
  a debug APK build. The student reported successful installation and launch
  on a Realme RMX3471 (Android 14) and verified the logo, theme, typography,
  both languages, switching and navigation screen appearance. Four unverified
  device checks are tracked for Phase 1F.
- **1D.1 (26/11/2026):** Verified Node.js v24.13.0 and npm/npx 11.6.2 on
  macOS ARM64. Runtime execution and npm registry ping passed; the npm cache
  is writable and port 3000 has no listener. The reserved `backend/` contains
  only `.gitkeep`; ignore rules exclude generated and secret files while
  leaving `package-lock.json` trackable. No backend package was initialized.
  Next: 1D.2.
- **1D.2 (26/11/2026):** Initialized private CommonJS package
  `sarthi-backend` v0.1.0 with a planned `src/server.js` entry point, added
  eight source and two test directories, and documented their roles. Metadata
  and Node loading checks passed; `npm ls --depth=0` is empty. No server,
  dependencies or package lockfile exists yet. Ignore rules remain valid.
  Next: 1D.3.
- **1D.3 (26/11/2026):** Installed Express, dotenv, cors and helmet for
  production, plus nodemon, Jest and supertest for development. CommonJS
  imports and tool versions passed; the full and production npm audits found
  zero vulnerabilities. Jest 29.7.0 and nodemon 3.1.11 avoid 19 moderate
  findings in the initial latest-version development graph. Two transitive
  deprecation warnings remain; no server or tests exist yet. The reviewed
  package lockfile is tracked. Next: 1D.4.
- **1D.4 (26/11/2026):** Added a separate Express app and localhost server,
  with `GET /api/health` returning HTTP 200 and the documented JSON body.
  `npm start` and `npm run dev` both served the route; syntax checks and app
  import passed. A deliberate port-conflict check produced an error without a
  false success message, and port 3000 was released afterward. Dependency
  versions and lockfile are unchanged. The route reports only API-process
  responsiveness; no database or authentication health is implied. Run from
  `backend/` with `npm start` or `npm run dev`, then check
  `curl -i http://localhost:3000/api/health`. Next: 1D.5.
- **1D.5 (26/11/2026):** Centralized validated `NODE_ENV`, `HOST`, `PORT`
  and browser CORS origins with local defaults and an ignored `.env` file.
  Added Helmet, removed `X-Powered-By`, restricted browser origins, and set a
  100 KB JSON limit. On a controlled alternate localhost port, health stayed
  HTTP 200 with its original body; security headers, allowlisted preflight,
  denied origins, invalid settings and the body limit were verified. `npm
  start` and `npm run dev` passed. No dependencies or lockfile changed. The
  existing process on port 3000 was not terminated. Express's default error
  output for oversized bodies remains until 1D.6. Next: 1D.6.
- **1D.6 (26/11/2026):** Added shared success/error response helpers, a
  validated `AppError`, and not-found/error middleware after the health route.
  The health JSON remains unchanged. Controlled HTTP checks passed for 200,
  400 `INVALID_JSON`, 404 `NOT_FOUND` and 413 `PAYLOAD_TOO_LARGE`; an isolated
  async harness verified safe 422 application errors and generic 500 responses.
  Helmet, absent `X-Powered-By` and allowlisted/denied CORS behavior remained
  intact. Syntax checks and `npm ls --depth=0` passed; dependencies and lockfile
  are unchanged. The full Jest suite remains for 1D.7. Android checks remain
  deferred to 1F. Phase 1D is in progress. Next: 1D.7.
- **1D.7 (26/11/2026):** Added isolated CommonJS Jest configuration and
  focused environment, error, response, health, security and CORS tests. All
  4 suites and 31 tests pass, including a repeat run. Coverage (excluding the
  listener-only `server.js`) is 97.59% statements, 95.58% branches, 100%
  functions and 98.76% lines. `npm start` and `npm run dev` each returned the
  unchanged health JSON on separate controlled localhost ports; both stopped
  cleanly. Syntax checks and dependency listing passed. Full and production
  npm audits found 0 vulnerabilities. Newer Jest and nodemon releases are
  available but remain intentionally pinned; no package or lockfile changed.
  Phase 1D is completed. Run from `backend/`: `npm test`,
  `npm run test:coverage`, or `npm start`, then
  `curl -i http://127.0.0.1:3000/api/health`. The backend has no database,
  authentication or application APIs yet. Android checks remain in 1F.
  Next: Phase 1E — MySQL initialisation.

### Phase 1E.1 verification checkpoint (26/11/2026)

The official MySQL Community Server installation supplies client and server
binaries version 9.5.0 for macOS ARM64 at `/usr/local/mysql/bin/`; installer
receipts and the MySQL preference pane are present. Homebrew has no MySQL
service entry. The student subsequently authenticated as root against MySQL
9.5.0 at `127.0.0.1:3306`. The read-only checks confirmed server character
set `utf8mb4`, collation `utf8mb4_0900_ai_ci` and a successful `SELECT 1`.
`SHOW DATABASES LIKE 'sarthi'` returned an empty set, so no existing project
database was detected at that checkpoint.

`database/` contains only tracked `.gitkeep`; SQL and documentation remain
trackable while `.env` and logs are ignored. Backend regression passed: 4
suites and 31 tests, with the existing seven dependencies unchanged. Phase
1E.1 is completed. Phase 1E.2 prepares the database and restricted account for
manual creation and verification. The four deferred physical Android checks
remain assigned to Phase 1F.

### Phase 1E.2 completion checkpoint (26/11/2026)

`database/initialize.sql` and `database/README.md` define manual creation of
the `sarthi` database using `utf8mb4` and `utf8mb4_0900_ai_ci`, plus the
loopback-only account `'sarthi_app'@'127.0.0.1'`. The account receives only
`SELECT`, `INSERT`, `UPDATE` and `DELETE` on `sarthi.*`; it receives no global,
administrative, schema-changing or grant privileges. The tracked SQL contains
only `REPLACE_WITH_STRONG_LOCAL_PASSWORD`, never a real password.

The database README includes preflight checks that must return no existing
database or account before creation, followed by root and application-account
verification commands. No table or migration is included. The student confirmed creation, the exact restricted grants,
successful `sarthi_app` authentication, `SELECT 1`, and an empty `SHOW TABLES`
result. Phase 1E.2 was completed before driver work proceeded in Phase 1E.3.

`backend/.env.example` is the single runtime configuration template; the
actual `backend/.env` remains ignored. Administrative credentials use the
separate ignored `database/.env.admin`, documented by its tracked example.
The application must use `sarthi_app`, while root or another administrator is
reserved for explicitly approved initialization and migration work. Any
previously disclosed password must be rotated manually before automated use.

### Parallel development ownership

Backend, database and shared progress records are developed on `main` in
`/Users/harshitthakur/Desktop/sarthi`. Phase 3 Flutter UI work is being
developed independently by Claude Code on `feature/frontend` in
`/Users/harshitthakur/Desktop/sarthi-frontend`. The frontend work is unmerged,
so its phase remains In Progress. Codex will not edit `app/`, `app/README.md`
or `docs/frontend/`, and will not switch, merge, rebase or push either branch
without explicit student authorization. Phase 1F changes that require Flutter
files must be coordinated before implementation. Phase 1E is complete; Phase
1F is the next pending checkpoint and has not started.

### Phase 1E.3 completion checkpoint (26/11/2026)

The backend now includes stable `mysql2` 3.24.6 as a production dependency.
Its declared Node requirement is `>=8`, and it loads through CommonJS on Node
24.13.0. The `mysql2/promise` entry point exposes `createPool` as expected.
Installation added the driver and seven required transitive packages without
changing the resolved versions of existing direct dependencies.

All 31 backend tests pass. Full and production-only npm audits report zero
vulnerabilities. No credential was read, no pool was created and no database
connection or SQL operation was attempted. MySQL 9.5 server connectivity and
authentication through the driver remained for later checkpoints. Phase 1E.4
followed as the next checkpoint.

### Phase 1E.4 completion checkpoint (26/11/2026)

The backend resolves its ignored `.env` deterministically from the backend
module directory while preserving external environment-variable precedence.
Database configuration validates `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`,
`DB_PASSWORD`, `DB_CONNECTION_LIMIT` and `DB_CONNECT_TIMEOUT`. Non-sensitive
defaults are `127.0.0.1`, `3306`, `sarthi`, `10` connections and a 10000 ms
timeout. Runtime user and password are required, and only `sarthi_app` is accepted.

A single `mysql2/promise` pool is created only when requested, reused across
callers, configured for `utf8mb4`, and supports controlled acquisition,
release and shutdown. Importing the Express app does not validate database
credentials or create a pool. Six suites and 62 tests pass; coverage is 98.54%
statements, 96.03% branches, 100% functions and 99.23% lines. The exact health
response still works without database credentials. Dependencies and lockfile
are unchanged. No live connection or SQL operation occurred in that checkpoint;
Phase 1E.5 followed after rotated `sarthi_app` credentials were configured.

### Phase 1E.5 completion checkpoint (26/11/2026)

After the student confirmed password rotation, the restricted runtime
configuration passed validation without exposing values. The existing pool
completed a mysql2 handshake with MySQL 9.5.0, returned `1`, selected `sarthi`,
authenticated as `sarthi_app@127.0.0.1`, found no application tables, reused
the pool and sequential connection, released acquisitions and shut down cleanly.

`GET /api/health` remains database-independent and retains its exact HTTP 200
contract. A bounded readiness service now backs `GET /api/ready`: it returns
HTTP 200 with `{"success":true,"message":"Sarthi API is ready","status":"ready"}`
when `SELECT 1` succeeds, or safe HTTP 503 `DATABASE_UNAVAILABLE` JSON when
acquisition, query or timeout fails. Controlled live processes verified real
200 readiness and isolated 503 readiness while liveness stayed 200.

Eight suites and 69 tests pass. Coverage is 98.32% statements, 93.85%
branches, 100% functions and 99.4% lines. Full and production npm audits find
zero vulnerabilities; dependencies and lockfile are unchanged. No table,
record, user, password or grant changed. Phase 1E.6 followed as the final
database-foundation checkpoint. Parallel ownership and Phase 1F Android
deferrals remained unchanged.

### Phase 1E.6 completion checkpoint (26/11/2026)

Phase 1E is complete across all six checkpoints. The database foundation uses
MySQL 9.5.0 through mysql2 3.24.6, one validated lazy pool, and only the
loopback-bound `sarthi_app` account. Runtime credentials remain in ignored
`backend/.env`; administrative credentials remain isolated from Express.

`npm run test:db` now performs repeatable read-only verification through the
same environment loader, configuration and pool used by the server. It passed
`SELECT 1`, active database/account, server-version availability,
`utf8mb4`/`utf8mb4_0900_ai_ci`, exact `SELECT`, `INSERT`, `UPDATE`, `DELETE`
grants, zero-table inspection, connection release/reuse and pool shutdown.
The zero-table state is Phase 1E evidence only; the reusable command permits
future Phase 2 tables.

Controlled HTTP checks preserved exact 200 liveness and readiness responses,
Helmet headers and the absence of `X-Powered-By`. An isolated unavailable-port
configuration returned safe 503 `DATABASE_UNAVAILABLE` readiness in 0.193
seconds while liveness remained 200. Nine suites and 73 tests pass; coverage
is 98.32% statements, 93.85% branches, 100% functions and 99.4% lines. Full
and production-only audits report zero vulnerabilities. Dependency versions
and `package-lock.json` are unchanged. No schema object, record, account,
password, privilege or grant changed. Known limits: application schema,
migrations, seed data and application APIs remain for later phases; Phase 1F
was the next checkpoint and had not started when Phase 1E closed.

### Phase 1F.1 completion checkpoint (26/11/2026)

The Phase 1F preflight recovered the project from clean `main` at `1dad4a9`
and confirmed the separate `feature/frontend` worktree. That worktree contains
active committed and uncommitted Phase 3 Flutter changes, so `app/`,
`app/README.md` and `docs/frontend/` remained read-only and no branch, merge,
rebase, cherry-pick or push operation was performed.

Read-only inspection confirmed that `AppConfig` accepts
`SARTHI_API_BASE_URL`, debug Android permits cleartext only for `localhost`,
and the Dio `ApiClient` is configured but deliberately has no endpoint method
or request call. Express keeps exact, separate contracts:
`GET /api/health` returns HTTP 200 with
`{"success":true,"message":"Sarthi API is running","status":"healthy"}`;
`GET /api/ready` returns HTTP 200 with
`{"success":true,"message":"Sarthi API is ready","status":"ready"}` when
MySQL is available, or safe HTTP 503 `DATABASE_UNAVAILABLE` JSON otherwise.
The existing `npm run test:db` script uses only the restricted runtime account
and read-only queries.

Backend regression passed 9 suites and 73 tests. Live database verification
passed `SELECT 1`, restricted identity, MySQL 9.5.0, database encoding and
collation, the exact four DML grants, zero-table inspection, pool reuse and
shutdown. `npm ls --depth=0` resolved the eight reviewed direct packages. A
controlled server on `127.0.0.1:43117` returned the exact health and readiness
HTTP 200 bodies, was stopped by its owning check, and released the port.

The available development toolchain is Flutter 3.47.0 on the existing unknown
`[user-branch]`, Dart 3.13.0, Android SDK 36.0.0 with command-line tools 21.0,
ADB 37.0.1, Android Studio OpenJDK 25.0.4.1, Node.js 24.13.0, npm 11.6.2 and
MySQL 9.5.0. The physical Android phone was detected during preflight but was
not used for 1F.2 checks. Existing warnings remain: the Flutter channel is
unknown, some Android licences are unaccepted, two ADB installations are
present, and iOS setup is incomplete. No installation, upgrade or tracked
Flutter command was run.

Use the SDK-owned ADB consistently for the approved 1F.2 run. First ensure no
student-owned listener is using port 3000; never terminate one implicitly.
Start the backend in one terminal:

```bash
cd /Users/harshitthakur/Desktop/sarthi/backend
lsof -nP -iTCP:3000 -sTCP:LISTEN
HOST=127.0.0.1 PORT=3000 npm start
```

In a second terminal, substitute the serial reported by `devices -l` without
recording the full serial in Git:

```bash
SARTHI_ADB=/Users/harshitthakur/Documents/Build_with_ai/.tooling/android-sdk/platform-tools/adb
"$SARTHI_ADB" devices -l
SARTHI_DEVICE_ID='<phone-serial>'
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" reverse tcp:3000 tcp:3000
"$SARTHI_ADB" -s "$SARTHI_DEVICE_ID" reverse --list
cd /Users/harshitthakur/Desktop/sarthi/app
flutter run --debug --no-pub -d "$SARTHI_DEVICE_ID" -t lib/main.dart \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

The normal app currently makes no network request, so launching it cannot
prove Flutter-to-Express connectivity. Before 1F.2, the student must approve
and coordinate one new frontend-owned file,
`app/tool/api_connectivity_probe.dart`. The proposed debug-only entry point
will reuse `AppConfig` and `ApiClient`, call `/api/health` and `/api/ready`,
validate their exact success and expected 503 contracts, report only safe
PASS/FAIL output, close Dio, and store no data. A compile-time diagnostic mode
will distinguish `success`, `server-unavailable` and `database-unavailable`
expectations. It will then run with the same ADB reverse and API URL command by
replacing `-t lib/main.dart` with `-t tool/api_connectivity_probe.dart` and
adding `--dart-define=SARTHI_CONNECTIVITY_EXPECTATION=<mode>`. No permanent
screen, route, package or production behavior is proposed.

```bash
cd /Users/harshitthakur/Desktop/sarthi/app
flutter run --debug --no-pub -d "$SARTHI_DEVICE_ID" \
  -t tool/api_connectivity_probe.dart \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000 \
  --dart-define=SARTHI_CONNECTIVITY_EXPECTATION=success
```

Replace only the final value with `server-unavailable` or
`database-unavailable` for those controlled checks.

For 1F.2, run the probe first with `success`. Stop only the backend started in
the owning terminal with Ctrl+C, run `server-unavailable`, restart the normal
backend and rerun `success`. To isolate database unavailability without
stopping or changing MySQL, stop the verification backend, confirm port 65534
has no listener, and start a temporary verification-owned process:

```bash
cd /Users/harshitthakur/Desktop/sarthi/backend
lsof -nP -iTCP:65534 -sTCP:LISTEN
HOST=127.0.0.1 PORT=3000 DB_PORT=65534 DB_CONNECT_TIMEOUT=250 npm start
```

Run the probe with `database-unavailable`; it must observe health 200 and the
exact readiness 503 error. Stop that process with Ctrl+C, restart the normal
backend, and rerun `success`. Reinstall `lib/main.dart` after the probe. These
steps change no database state and never require administrative credentials.

Phase 1F.2 must verify successful device connectivity; backend-unavailable
failure and recovery; database-unavailable readiness 503 while health remains
200, followed by recovery; native secure-storage write/read/delete; English
and Nepali restoration after force-stop/reopen; large system text without
overflow or unreachable content; path-based and named forward navigation;
on-screen Back and Android system Back; and stability throughout. Only
processes started for the check may be stopped. Phase 1F.3 then reruns final
regressions and closes Phase 1 only if all evidence passes. Phase 2 remains
out of scope.

### Phase 1F.2 completion checkpoint (26/11/2026)

The student approved one Flutter ownership exception on `main`:
`app/tool/api_connectivity_probe.dart`. No overlapping diagnostic existed in
either worktree. The new debug-only entry point reuses `AppConfig` and
`ApiClient`, stores nothing, closes Dio and supports exact `success`,
`server-unavailable` and `database-unavailable` expectations. No other Flutter
file, package, normal route, screen or production behavior changed, and the
active `feature/frontend` worktree was not modified.

On the physical Realme RMX3471 running Android 14, SDK-owned ADB reverse
connected `localhost:3000` to a verification-owned Express process. The probe
made real Android-to-Express requests and passed the exact HTTP 200 contracts
for both `/api/health` and `/api/ready`. After that server was stopped, the
probe passed the expected safe connection-failure category; restarting the
normal backend restored both 200 responses. A separate backend process using
unused `DB_PORT=65534` and a 250 ms connection timeout preserved health 200
while readiness returned the exact sanitized 503 `DATABASE_UNAVAILABLE`
contract. Stopping that process and restoring the normal configuration returned
both endpoints to 200. MySQL, credentials and database state were unchanged.

The existing secure-storage entry point reported
`SARTHI secure-storage probe PASS: write, read, delete`. English and Nepali
each persisted after selection, force-stop and full restart. Both path-based
Next and named By name navigation reached the check view; its visible Back
action and the Android system Back action returned to the foundation view.
UIAutomator exposed labels for the logo, headings, selected language and all
four actions. The phone's normal Font settings temporarily applied Very large
text (`font_scale=1.6`): the foundation remained scrollable, all actions were
reachable, the navigation screen fit without overflow, and semantics remained
available. The original `font_scale=1.0`, English preference and normal
`lib/main.dart` application were restored. Debug startup could take several
seconds, so restart evidence was captured only after Android reported the
activity fully drawn; no crash or instability occurred during the walkthrough.

Final 1F.2 regression found no Flutter analysis issues; all 26 Flutter tests
and all 73 backend tests passed. `npm run test:db` again passed restricted
identity, MySQL 9.5.0, encoding/collation, exact DML grants, zero-table
inspection, pool reuse and shutdown. The eight reviewed direct packages
remain unchanged. Cleanup removed ADB reverse, released ports 3000 and 65534,
and stopped every verification-owned backend process. Phase 1F.2 is Completed;
at the close of 1F.2, overall Phase 1 remained In Progress until 1F.3 performed
its separate final closure. Phase 2 was not started.

### Phase 1F.3 and Phase 1 completion checkpoint (27/11/2026)

Phase 1F.3 reviewed the committed Phase 1 records and used the existing final
evidence from 1F.2 as instructed; no test, build, database command or Android
walkthrough was repeated. The review confirmed that every Phase 1 gate is
satisfied: documentation/structure (1A), Git baseline (1B), Flutter foundation
and native Android verification (1C), Express foundation (1D), restricted
MySQL foundation (1E), and preflight plus physical full-stack integration
(1F.1–1F.2). Working-tree ownership, ignored credentials and database state
also remained protected.

The verified local integration is Android debug app → ADB reverse → loopback
Express → restricted MySQL, with separate exact liveness/readiness contracts
and controlled failure/recovery evidence. It is a development configuration,
not a deployed or release-signed production system. The connectivity probe is
debug-only and the normal app remains on the temporary Phase 1 foundation UI
on `main`.

Known limits at Phase 1 completion: the database has no application tables,
migrations or seed data; the API has no authentication or application routes;
the target-stack features assigned to later phases are not implemented; iOS
was not verified; Phase 3 Flutter UI work is unmerged; and existing toolchain
warnings remain documented. Default launcher/release signing and deployment
remain for Phase 12. Phase 2 — database and backend foundation — is next and
will define the first application schema, migrations and API contracts. Phase
1 is Completed; no Phase 2 implementation was started in this checkpoint.

### Phase 1 completion gate

- **1F.2 native checkpoint (26/11/2026):** Physical Android connectivity,
  controlled failure/recovery, secure storage, both-language restoration,
  Very large system text, semantics, path/named forward navigation, on-screen
  Back, Android system Back and stability passed on the Realme RMX3471.
- **Regression checkpoint:** Flutter analysis is clean; 26 Flutter tests and
  73 backend tests pass; the live restricted database verifier passes. Normal
  device settings/application state were restored and verification networking
  was removed.
- **Toolchain warnings:** Flutter remains on unknown `[user-branch]`; some
  Android licences are unaccepted; two ADB binaries are present; Gradle emits
  a Java native-access warning. None blocked this debug build. The CMake
  3.22.1 directory remains incomplete but was not needed. Earlier Android SDK
  XML warnings did not recur in this verification. Xcode/CocoaPods warnings
  concern iOS rather than the Android baseline.
- **1F.3 evidence review (27/11/2026):** All Phase 1 records and acceptance
  criteria reconcile with committed verification evidence. Phase 1 and 1F are
  Completed; Phase 2 was the next phase at that checkpoint.
- **1C.3 build note:** Two interrupted build attempts tried to prepare CMake
  3.22.1 and Android Platform 34. Platform 34 completed installation before the
  process stopped; CMake remains incomplete. The final build succeeded without
  JNI/CMake using the reviewed lockfile. No SDK or toolchain version was changed
  manually. See decision D8 before upgrading the locked Android implementations.

### Phase 2.1 approved schema design (27/11/2026)

Phase 2 is divided into four checkpoints: 2.1 schema design and planning, 2.2
migration infrastructure and schema implementation, 2.3 seed data and the
database access layer, and 2.4 backend foundation finalization. The proposed
schema and complete data dictionary are in
[`database/SCHEMA_DESIGN.md`](database/SCHEMA_DESIGN.md) and
[`database/DATA_DICTIONARY.md`](database/DATA_DICTIONARY.md).

The essential proposal covers accounts and accessibility preferences;
caretaker-initiated link requests with traveller-only decisions; unique
many-to-many traveller/caretaker links; traveller-owned places, verified route
options and bilingual ordered steps; journey state and idempotent progress
events; per-journey/per-link sharing consent; and alerts with per-caretaker
delivery/acknowledgement. Authentication tokens, refresh sessions, place
requests and raw journey locations are documented as optional later-phase
tables rather than included in the essential Phase 2.2 migration.

The approved privacy boundary keeps GPS disabled by default and separate from
account linking. Location requires explicit consent for one journey and one
approved link, is valid only while the journey and link remain active, and can
be revoked by the traveller. Raw samples must be deleted when the journey ends
or no authorized location consent remains; journey summaries and minimal
consent audit fields contain no coordinates and may remain. Historical GPS
trails are prohibited.

The student approved the architecture, and a final consistency review tightened
cross-owner foreign keys, account-link/request uniqueness, one-active-journey
enforcement and append-only consent intervals. Optional later tables depend on
the essential core; no essential table depends on an optional table. No SQL was
executed and no automated test was run in 2.1, as required. Phase 2.1 is
**Completed**.

### Phase 2.2 migration infrastructure and schema implementation (27/11/2026)

Phase 2.2 added 13 ordered, forward-only SQL migrations under
[`database/migrations/`](database/migrations/) and an isolated migration runner
at [`backend/scripts/migrate-database.js`](backend/scripts/migrate-database.js).
The runner parses only the ignored `database/.env.admin`, hard-codes the target
database as `sarthi`, uses the existing mysql2 dependency, acquires an advisory
lock and records file plus live-schema checksums in `_schema_migrations`.
Express and its runtime pool continue to load only `backend/.env`.

Credential-safe preflight confirmed the expected empty `sarthi` schema using
`utf8mb4_0900_ai_ci`. The migrations then created exactly the approved tables:
`users`, `user_preferences`, `link_codes`, `link_requests`,
`traveller_caretaker_links`, `places`, `routes`, `route_steps`, `journeys`,
`journey_events`, `journey_sharing_consents`, `alerts` and
`alert_recipients`. No deferred table or data row was created.

`npm run migrate:verify` confirmed 13 migration records and essential tables,
matching migration/live-schema checksums, 137 columns, 70 indexes, 30 foreign
keys, 30 check constraints, zero seed/application rows and the unchanged
restricted runtime grants (`SELECT`, `INSERT`, `UPDATE`, `DELETE`; no grant
option). A second `npm run migrate` performed no DDL, proving duplicate
execution prevention.

MySQL DDL uses implicit commits. Migrations are intentionally one table per
file, but the full set is not an atomic transaction and has no automatic down
operation. On any future failure, stop immediately, run `npm run
migrate:status`, inspect the reported tables/ledger, and resolve the actual
partial state through a separately reviewed migration—never claim an automatic
rollback.

Phase 2.2 is **Completed**. No dependency, seed, authentication, application
API, automated test suite or Flutter file changed. Phase 2.3 remains Pending
and was not started.

### Phase 2.3 seed data and database access layer (27/11/2026)

Phase 2.3 added the versioned development fixture in
[`database/seeds/`](database/seeds/) and a restricted-runtime runner at
[`backend/scripts/seed-database.js`](backend/scripts/seed-database.js).
`npm run seed` is development-only, requires the complete 13-version migration
ledger and exact `sarthi`/`sarthi_app` runtime configuration, and performs all
inserts in one transaction. It never loads administrative credentials. A rerun
does not update or duplicate records: matching stable-key records are retained,
while different existing data causes the transaction to stop and roll back.

The applied fixture contains four fictional `.example` users and four
preference rows, three consumed link codes, three traveller-approved requests,
three active many-to-many account links, six places, four routes and 20
bilingual ordered steps: 47 records total. All routes are inactive `draft`
records with an explicit fictional-data provenance note. Password hashes have
no distributed plaintext credential. The fixture contains no journey, event,
sharing-consent, alert, alert-recipient or raw GPS record.

Reusable helpers under [`backend/src/database/`](backend/src/database/) now
provide parameterized execution, guaranteed connection release, transaction
commit/rollback and sanitized driver errors. The empty feature repository
boundary is documented under [`backend/src/repositories/`](backend/src/repositories/);
no feature business logic, authentication or API was implemented. Initial seed,
idempotent rerun and read-only `npm run seed:verify` checks passed. Per the
checkpoint restriction, no automated test suite was run and no dependency,
schema, migration, Flutter file or frontend worktree changed. Phase 2.3 is
**Completed**; Phase 2.4 remains Pending and was not started.

### Phase 2.4 backend foundation finalization (27/11/2026)

Phase 2.4 reviewed the approved schema, all 13 migrations, seed boundary,
restricted runtime account, shared database helpers and existing Express
request/error flow as one architecture. No inconsistency remained. The final
contract in [`backend/ARCHITECTURE.md`](backend/ARCHITECTURE.md) fixes the
one-way route → validator/auth middleware → controller → service → repository
→ database dependency flow and defines input validation, safe responses,
parameterized queries, transaction ownership, keyset pagination, scoped
ownership checks and privacy enforcement for later features.

The closure review also identified the prerequisites for Phase 4: choose the
supported login identifier and real verification/reset delivery channel;
approve password, bcrypt, rate-limit and JWT policies; decide refresh-session
behavior; migrate hashed verification/session storage when selected; and add
authentication, disabled-account and role-denial tests with the feature. The
Phase 2.3 demonstration hashes are not login credentials.

Phase 2 acceptance is limited to the verified foundation: approved schema and
privacy rules, applied/checksummed migrations, restricted DML account,
repeatable fictional seeds, reusable parameterized access/transaction helpers,
and documented API/authorization conventions. Feature validators,
repositories, authentication, application endpoints and their access-control
tests remain mandatory in their implementation phases. No prior check was
repeated in 2.4, and no source, dependency, schema, database state, Flutter file
or frontend worktree changed. Phase 2 and 2.4 are **Completed**; Phase 4 was not
started.

### Phase 4 authentication and registration (Completed 28/11/2026)

Phase 4 now implements the approved backend boundary at `/api/auth`: unified
traveller/caretaker registration, normalized email or E.164 mobile login,
15-minute HS256 access JWTs, 30-day rotating refresh sessions, current/all
session logout and authenticated user details. Registration immediately creates
a refresh session for the local prototype while keeping `verified_at` null.
Production registration remains disabled until genuine email or SMS
verification exists; password recovery and delivery are also deliberately
deferred, with no fake OTP behavior.

The backend enforces 15-character/72-byte password limits, bcrypt cost 12, a
local compromised-password blocklist, duplicate-account prevention, strict
request shapes and generic authentication failures. Login protection applies
the approved rolling limits: five failures per normalized identifier, ten
total attempts per identifier/IP pair and 50 total attempts per IP in 15
minutes. The in-memory limiter is for single-instance development only.

Migrations 014–016 separate account activation from contact verification, add
hashed rotating refresh sessions and require the service to supply their UTC
creation time. The first 014 attempt exposed MySQL's
implicit-commit boundary after the ledger index and `activated_at` column were
committed but before the old check constraint allowed the data correction. The
migration was made repeat-safe for that exact forward-recovery state, then
014–015 applied successfully. A final timezone review found the local MySQL
session is `SYSTEM` (+05:30), so the empty refresh table was hardened by 016
before any session data existed. The ledger now contains 16 versions. No atomic
rollback is claimed.

The complete request/response, status, error and authentication contract is in
[`backend/AUTH_API.md`](backend/AUTH_API.md). Flutter must exchange refresh
tokens through JSON, store both tokens only in Flutter Secure Storage and keep
them out of logs, analytics and caches. Server responses carry `no-store`.
`JWT_ACCESS_SECRET` must be an ignored base64url secret decoding to at least 32
random bytes; rotation requires revoking all refresh sessions.

Phase 4 is **Completed**. The isolated MySQL/Supertest gate passes 17/17 auth
acceptance tests and the existing backend regression remains 73/73. Flutter now
uses the real API for registration, separate sign-in, `/me`-validated session
restoration, refresh rotation and logout in backend-connected mode. An actual
HTTP check against `sarthi_auth_test` passed those operations, including token
rotation; prototype mode remains mock-only. The defect where a refresh response
returned the refresh-session row ID as `user.id` was corrected. Phase 5 and 6
services are now connected; later services remain explicitly unavailable.

### Phase 5 profiles and account linking backend (27/11/2026)

Phase 5 implements authenticated self-profile and preference APIs plus the
approved many-to-many traveller–caretaker workflow. Only `displayName` is
mutable on a profile; authentication identifiers and roles remain unchanged.
English/Nepali, large-text, audio-guidance and SMS preference fields use the
existing `user_preferences` row.

Travellers can generate one current `SAR-XXXX-XXXX` code with eight random
Crockford Base32 characters and a ten-minute lifetime. Lowercase/uppercase
input and optional hyphens or spaces normalize to the same code. The database
stores only HMAC-SHA-256 digests under a separate ignored 256-bit secret.
Generation revokes earlier unused codes without affecting already-created
pending requests.

Caretakers can submit a code and cancel their own pending request. Travellers
alone can approve or decline. Request creation and code consumption are atomic;
approval and relationship creation/reactivation are also atomic and row-locked.
An unlinked pair needs a new code, request and traveller approval, and previously
revoked sharing consent is never restored. Pending requests and active links
use bounded keyset pagination and reveal only minimal counterpart data.

Either participant can unlink. The relationship and every active progress or
location consent are revoked in the same transaction while request,
relationship and consent history remains. Linking itself grants neither
journey-progress nor GPS access. No live GPS storage or subscriptions were
introduced.

The complete Flutter-facing contract and independent verification commands are
in [`backend/PROFILE_LINKING_API.md`](backend/PROFILE_LINKING_API.md). Link-code
limits are in-memory for local development only; persistent distributed limits
and trusted proxy handling are production prerequisites. Phase 5 is
**Completed** as of 28/11/2026. The isolated feature suite and actual Flutter
HTTP workflow verify profile persistence, code expiry/single use, request
decisions, multiple links, authorization and unlink revocation. Backend-mode
Flutter screens use these APIs without changing prototype mode.

### Phase 6 destinations and route management backend (27/11/2026)

Phase 6 implements authenticated saved-destination create/list/search/update/
remove operations for travellers and their actively linked caretakers. Every
caretaker operation is scoped to the specified traveller and relationship;
mutations lock and recheck the link. Removal is soft and retires or deactivates
affected route discovery without deleting the route or ordered bilingual steps
needed by historical journeys.

The approved migration 017 adds targeted place requests. A traveller chooses
one `traveller_caretaker_link_id`; only that caretaker may list or fulfil the
request. Fulfilment rechecks the active relationship, creates the destination
and makes the request terminal in one transaction. Traveller cancellation and
automatic unlink cancellation preserve history, and relinking cannot reopen a
cancelled request.

Route endpoints are read-only and return only active, approved/verified route
versions between explicitly supplied active destinations in the authorized
traveller scope. Route types use the existing `easiest`, `fastest` and
`less_walking` values. Stored nullable estimates and ordered English/Nepali
steps are returned as-is; drafts, inactive/retired versions, schedules,
availability and invented transport data are never exposed. No available
verified route is a successful empty result.

The complete Flutter-facing contract and independent verification commands are
in [`backend/DESTINATION_ROUTE_API.md`](backend/DESTINATION_ROUTE_API.md).
Migration 017 was applied through the isolated administrative runner, leaving
17 ledger entries and restricted runtime privileges unchanged. Phase 6 is
**Completed** as of 28/11/2026. Acceptance and actual-HTTP tests verify
destination persistence, authorization, search/update/removal, cancellation,
transactional fulfilment, concurrency, unlink cleanup and route filtering.
Flutter uses a saved `home` as its current honest origin; otherwise it shows
the empty route state.

Phase 7 reuses the approved migrations 009–011, so the migration ledger stays
at 17. It persists one unfinished journey, confirmed idempotent step events,
terminal history and append-only consent intervals. Flutter backend mode uses
the real API while prototype journeys remain isolated in memory. No GPS,
realtime location, emergency alert delivery or offline navigation was added.

### Phase 8 GPS and real-time caretaker monitoring (29/11/2026)

Phase 8 adds Android foreground Traveller location collection through
Geolocator, authenticated Socket.IO delivery and a Flutter Map/OpenStreetMap
view on C08. Updates use a seven-second interval plus a ten-metre movement
filter. Caretakers see tracking state, last-update time and a stale warning;
journey progress remains Traveller-confirmed and is never GPS-driven.

Migration 018 stores only the latest coordinate per active journey. Every
submission, REST read and realtime delivery rechecks account role, journey,
active link and exact `live_location` consent. Existing progress-only consent
does not gain GPS access. Disabling sharing or ending a journey deletes the
coordinate; unlinking immediately revokes that caretaker and deletes it when
no authorized consent remains. Prototype mode remains local and GPS-free.

The contract and two-device commands are in
[`backend/LOCATION_TRACKING_API.md`](backend/LOCATION_TRACKING_API.md). Focused
realtime and live Flutter integration, regression, analysis and debug APK gates
passed. Physical two-device tracking with screen-off/background behavior is
still pending and must not be claimed as completed evidence.

### Phase 8.1 integration bug fix (29/11/2026)

C06 now loads, renders and retries journey status and alert status independently.
A valid journey response, including no active journey, remained visible when
the Phase 9 alert service was unavailable at that checkpoint. Alert
unavailability is stated explicitly
in English and Nepali and is never represented as an empty alert list. Focused
C06 accessibility/responsive tests and all 580 non-live Flutter tests passed.
Flutter 3.50.1 analysis reported no errors or warnings, but its new project-wide
Material deprecation rule produced 148 pre-existing info diagnostics; the
separate SDK/toolchain follow-up remains outside this integration fix.

### Phase 8.2 environment verification (29/11/2026)

The local Android environment is verified with Flutter 3.50.1, Dart 3.14.0,
AGP 9.1.1, Gradle 9.3.1, Android Build Tools 36.0.0, NDK 28.2.13676358 and
Java 25 while compiling application bytecode for Java 17. Offline dependency
resolution reproduces the SDK-driven lockfile, and the development APK builds
with compile/target SDK 36 and minimum SDK 24. Direct dependencies did not
change. The full evidence, analyzer assessment and forward-compatibility
warnings are in
[`docs/integration/ENVIRONMENT_VERIFICATION.md`](docs/integration/ENVIRONMENT_VERIFICATION.md).

### Phase 8.3 controlled test route preparation (29/11/2026)

The development database can now prepare one clearly labelled fictional route
for an existing linked Traveller/Caretaker pair without creating users,
changing links, or touching genuine route data. Guarded setup, actual Express
API verification and soft cleanup are repeat-safe. Traveller and Caretaker
route discovery, six exact English/Nepali steps, journey initiation, consented
Caretaker visibility and journey ending passed against local MySQL; temporary
verification journeys and auth sessions were removed. A fresh selectable
fixture remains in the local development database. Physical two-emulator
GPS/background testing remains manual. Commands and coordinates are in
[`docs/integration/PHASE_8_3_MANUAL_TEST_ROUTE.md`](docs/integration/PHASE_8_3_MANUAL_TEST_ROUTE.md).

### Phase 8.4 Flutter route-discovery correction (29/11/2026)

Flutter now recognizes the saved `home` origin after trimming whitespace and
normalizing case. Existing `Home`, `home`, `HOME`, and whitespace-padded names
therefore use the same authenticated route request. Focused adapter and J01
regressions confirm that the Phase 8.3 route is discovered, its six bilingual
steps are parsed, and `Easiest · 8 min` is displayed, while genuine empty
results and API failures keep their existing empty and retryable states.

### Phase 9 safety assistance and realtime alerts (29/11/2026)

Traveller HELP, lost, bus-delay, missed-stop and cannot-find-destination flows
now create real MySQL alerts for active linked Caretakers. HELP, lost and
cannot-find requests work without an active journey; journey-specific types
retain their journey requirement. UUID and short retry deduplication prevent
repeat inserts. C06 and the Caretaker alert screens load real REST history and
refresh on authorized Socket.IO events; acknowledgement is recipient-specific.

Alert creation never grants location access. An accepted assistance request
retains its existing 24-hour, recipient-owned contact scope, and every lookup
rechecks recipient ownership and the active link. Calling a linked Caretaker is
shown only when that active Caretaker account has a saved number; the action
opens the phone dialler and never claims an answer or emergency-service contact.
Offline recipients retain a pending alert for later REST history; only an
acknowledged socket event is marked notified. The API and safety boundaries are documented in
[`backend/ALERT_API.md`](backend/ALERT_API.md).

### Phase 10 accessibility and offline functionality (29/11/2026)

Backend-connected Traveller journeys now cache the verified destination,
route instructions, confirmed step, journey state and sharing choice in an
app-private, account-keyed SQLite row. Every pending event retains its original
UUID and order until the Phase 7 API accepts it; ambiguous failures therefore
retry safely without advancing twice. Reopening with an unexpired secure
session restores the matching account and cached journey even when `/me` is
temporarily unreachable. Expired, revoked and explicit sign-out paths clear
the secure profile and matching journey cache.

Localized live-region notices distinguish online, offline, synchronizing,
failed, conflict and ended-session states. Offline navigation remains usable,
while HELP submission and live GPS transmission stop and are described as not
reaching Caretakers. Android speech now accepts only a locally installed voice.
Focused persistence, ordering, retry, isolation, session, TTS and accessibility
tests pass; native voice availability and OS-level reconnection/background
behavior remain part of final physical-device testing. The full Flutter pass
completed with 603 tests passing and five opt-in live tests skipped; the final
focused offline/session pass added 42 passing checks. All 73 backend regressions,
the 148-info/no-warning analyzer gate and the development debug APK build also
passed.

### Journey navigation enhancement and simulation (30/11/2026)

Caretakers can configure Home, Work, Market and custom places with map-selected
coordinates, named origins or a Traveller-current-location origin. Work and
Market default to Home when available. Walking and Walking + Bus previews use
Valhalla pedestrian routing; the bus variant joins exact configured boarding
and exit points and never invents a service or stop. Caretakers preview the
generated bilingual cards before saving them.

Journeys now persist a fixed Real GPS or Simulation mode. Current-location
routes resolve only after the Traveller chooses Real GPS and grants permission.
Simulation instead advances through stored route waypoints after confirmed
cards, never starts Geolocator, and stores/sends its positions separately. C08
renders the route, endpoints and progress immediately and labels the marker
Live GPS or Simulation. Existing account/link/location-sharing authorization
continues to gate every Caretaker update.

The public FOSSGIS Valhalla endpoint is the development default and requires no
key; set `PEDESTRIAN_ROUTING_URL` to a controlled or self-hosted endpoint for
production. Demonstration fixtures are clearly labelled and development-only:

```bash
cd backend
npm run fixture:navigation -- setup --traveller-id 5
npm run fixture:navigation -- verify --traveller-id 5
npm run fixture:navigation -- cleanup --traveller-id 5
```

### Navigation visualization and realtime synchronization (30/11/2026)

The Traveller dashboard and Caretaker journey monitor now subscribe to
authorized Socket.IO invalidations and refresh their REST-backed state after
destination changes, confirmed progress and reconnection. C08 keeps the route
visible, shades completed geometry lightly, keeps remaining geometry dark and
shows separate confirmed-progress, Live GPS and Simulation markers. Home now
supports a saved named origin, Traveller-current GPS origin or map-selected
origin while retaining its configured coordinates as the destination.

### Navigation progress and realtime stabilization (01/12/2026)

Journey, live-location and alert Socket.IO connections now use isolated
clients, reconnect and resubscribe independently, and reconcile C08 through a
lightweight REST refresh only while journey realtime is unavailable. Confirmed
progress uses each navigation card's monotonic route boundary from the first
card through arrival; completed and remaining geometry, marker position and the
instruction list update together without remounting or recentering the map.
Actual GPS remains distinct from confirmed progress and Simulation, and
Traveller status now reports permission, connection and backend rejection
states instead of claiming delivery before acknowledgement. Native tracking
also waits for the authenticated socket handshake and coalesces repeated start
notifications so its first stationary GPS sample is not discarded. Authorized
terminal-journey lookup preserves the arrival update, and backend timestamps
are consistently interpreted as UTC before display in the device timezone.
Completed journeys are now released from C08 after the confirmed terminal
update is shown. Traveller cache dismissal is ordered behind the final event,
and only a fully synchronized terminal cache may be replaced by the next trip;
active or unsent journey data remains protected. If an already-affected device
meets a different active server journey, synchronization restores that
authoritative journey instead of leaving the unaccepted new route on screen.

The Welcome screen no longer exposes the internal component gallery. Failed
Traveller and Caretaker sign-in screens now offer only Try again and Forgot
password; retry keeps the identifier, clears the password and immediately
re-enables submission for the next attempt.

### Phase 11.1 email OTP password recovery (02/12/2026)

Traveller and Caretaker recovery now uses a six-digit Brevo email OTP with a
five-minute lifetime, a 60-second resend cooldown and five verification
attempts. OTPs and request identity/IP values are stored only as keyed hashes;
verification returns a ten-minute, single-use authorization whose hash is
consumed when the existing bcrypt password policy succeeds. Completion revokes
all account sessions. Generic request replies, durable account/IP limits and a
configurable daily provider limit reduce enumeration, replay and abuse.

Flutter connects T06, T07 and T09 to the real API, keeps the authorization only
in memory, offers resend countdown/expiry/lockout/network states, requires
password confirmation and supports English and Nepali. Migration 026 is
applied and verified. Automated provider, backend and Flutter checks pass; the
implementation and build gates are complete. Real-account email delivery,
old/new-password sign-in and device review remain a manual verification gate;
they are not claimed as passed.

Hosted environments require `EMAIL_PROVIDER=brevo`, `BREVO_API_KEY`,
`EMAIL_FROM`, `EMAIL_FROM_NAME`, and a dedicated random base64url
`PASSWORD_RESET_HMAC_SECRET` (32 decoded bytes minimum). Optional controls are
`EMAIL_REQUEST_TIMEOUT_MS`, `PASSWORD_RESET_ACCOUNT_HOURLY_LIMIT`,
`PASSWORD_RESET_IP_HOURLY_LIMIT`, and `PASSWORD_RESET_DAILY_EMAIL_LIMIT`.
Never reuse the JWT/link-code secrets or expose any secret in a client build.
The service requires HTTPS deployment and trusts exactly one front-proxy hop in
production. Registration email verification remains outside this phase.

### Saved-place and Traveller navigation corrections (02/12/2026)

Traveller home now shows one Home, Work/Centre or Market category card when
several physical destinations share that category. The next screen lists the
caretaker-supplied short names, then opens the existing route choices. A second
Walking or Walking + Bus configuration for the same short name, category and
coordinates is stored under the same destination, so both routes are offered
without a duplicate top-level card. Different coordinates require different
short names and are never silently merged.

The pre-trip screen no longer exposes sharing controls or says sharing can be
disabled during the trip. A verified route geometry replaces the Traveller
step illustration with a live map whose accepted GPS/simulation marker moves
independently of deliberate step completion. Destination Socket.IO changes,
reconnect refresh and disconnected REST fallback update cards without another
sign-in. Session rejection now ignores a late 401 for an access token that a
concurrent request has already replaced.

### Emulator journey synchronization and map delivery correction (03/12/2026)

Backend reachability now determines journey synchronization. Android's general
connectivity result is used only to trigger another attempt, so an emulator
that reaches `localhost:3000` through ADB reverse is not incorrectly treated as
offline. A successfully started journey is therefore persisted before the
Caretaker receives its realtime invalidation and location subscription.

Backend-connected maps request bounded OpenStreetMap tiles through the same
Sarthi API, with a compliant identifying user agent and seven-day cache.
Traveller and Caretaker maps fit the complete verified
route instead of opening around only the current marker. Run `adb reverse
tcp:3000 tcp:3000` separately for every connected emulator.

## Local backend-connected Android development

Prerequisites are the verified Flutter 3.50.1 SDK at `~/development/flutter`,
Node 24+, local MySQL, the ignored credential
files described in `backend/README.md` and an Android phone with USB debugging.
Put the repository-compatible SDKs first on `PATH` in each terminal. From the
repository root:

```bash
export SARTHI_FLUTTER="${HOME}/development/flutter"
export SARTHI_ANDROID="${HOME}/Library/Android/sdk"
export PATH="${SARTHI_FLUTTER}/bin:${SARTHI_ANDROID}/platform-tools:${PATH}"
brew services start mysql
cd backend
npm ci
npm run migrate:status
npm start
```

In a second terminal:

```bash
export SARTHI_FLUTTER="${HOME}/development/flutter"
export SARTHI_ANDROID="${HOME}/Library/Android/sdk"
export PATH="${SARTHI_FLUTTER}/bin:${SARTHI_ANDROID}/platform-tools:${PATH}"
curl --fail http://localhost:3000/api/health
curl --fail http://localhost:3000/api/ready
adb devices
adb reverse tcp:3000 tcp:3000
cd app
flutter pub get
flutter run -d <device-id> --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

Build and install the same backend-connected APK:

```bash
cd app
flutter build apk --debug --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
adb -s <device-id> install -r build/app/outputs/flutter-apk/app-debug.apk
adb -s <device-id> shell monkey -p com.sarthi.sarthi 1
```

Prototype mode is separate and never calls the API:

```bash
cd app
flutter run -d <device-id> --dart-define=SARTHI_MODE=prototype
```

The backend run and test commands are in `backend/README.md`; database setup
and verification commands are in `database/README.md`. The final assessment requires a working app on a real
device and feedback from 5–10 actual participants; never fabricate results.

### Final pre-deployment verification (03/12/2026)

The complete automated release gate now passes after adding verified remote
MySQL TLS support, patched transitive backend dependencies, remote runtime-grant
verification, release-keystore configuration and the missing offline-screen
test providers. Backend regressions and all database-backed acceptance suites
pass, all 26 migrations and schema checks pass, the full Flutter suite passes,
and compilation-only universal plus three ABI release APKs were generated.

Deployment is in progress. Private Railway MySQL authenticated SQL with a
trusted CA is verified; remote provisioning/migrations, hosted HTTPS/WSS,
Brevo delivery, the real API URL, private non-debug Android signing and
final real-device/participant checks remain explicit gates. Deployment evidence
is in [`docs/integration/PHASE_12_DEPLOYMENT.md`](docs/integration/PHASE_12_DEPLOYMENT.md). Pre-deployment evidence,
APK hashes/sizes and provider configuration are in
[`docs/integration/PRE_DEPLOYMENT_VERIFICATION.md`](docs/integration/PRE_DEPLOYMENT_VERIFICATION.md).
