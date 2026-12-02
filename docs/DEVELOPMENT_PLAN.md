# Development plan

The root [README](../README.md) is the source of truth for phase status and
short completion summaries. Mark a phase Completed only after its work has
been verified. Follow [AGENTS.md](../AGENTS.md) for accessibility, security,
testing and academic integrity requirements. The Figma prototype is a design
reference, not evidence that a feature works.

| Phase | Scope | Completion evidence |
|---|---|---|
| 1 — Project initialization | Complete documentation, Git, Flutter, Express, MySQL and local native integration foundations through 1A–1F. | Every sub-phase gate is recorded and verified; deferred Android checks pass; Phase 1 limitations and next phase are explicit. |
| 1A — Documentation and project structure | Keep the Flutter scaffold; reserve backend and database directories; align docs and ignore rules. | Structure and links inspected; historical decisions retained; no later-phase initialization. |
| 1B — Git initialisation | Initialize the repository, review ignore behavior and stage a clean baseline. | Git status shows only intended source/docs, with generated and credential files excluded; baseline commit recorded. |
| 1C — Flutter initialisation | Complete sub-phases 1C.1–1C.8 in order. | Each sub-phase is verified; final analysis, tests and Android build pass. |
| 1C.1 — Toolchain and baseline verification | Check Flutter/Dart, SDK channel, Android/Java/Gradle, licences, ADB, device detection and the unchanged scaffold. | Analysis, tests and debug APK build pass; document warnings and defer physical Android launch to 1C.8. |
| 1C.2 — Modular folder structure | Create the planned Flutter source and asset directories without app features. | Structure matches project guidance and remains analyzable. |
| 1C.3 — Essential dependency installation | Add only selected frontend packages and record versions/permissions. | Dependencies resolve and lockfile is reviewed. |
| 1C.4 — Application entry point | Replace the generated counter entry point and baseline test with Sarthi bootstrap. | App starts and a meaningful smoke test passes. |
| 1C.5 — Theme, typography and assets | Implement design tokens, text scaling and essential visual assets. | Contrast, asset loading and large-target checks pass. |
| 1C.6 — GoRouter navigation | Add central route names/paths, initial route, one temporary navigation check and unknown-route fallback. | Tests cover initial, path and named forward navigation, back and unknown paths; no unfinished screen routes are registered. |
| 1C.7 — Provider and application configuration | Wire app preference state, safe storage boundaries, compile-time API URL validation and a no-request Dio client. | Mocked state, persistence, secure storage, configuration, Dio and router-stability tests pass; debug APK builds without new dependencies. |
| 1C.8 — Localization and final verification | Complete checkpoints A–C in order. | English/Nepali resources, language switching, final integration and physical-device checks pass. |
| 1C.8A — Localization configuration | Generate English/Nepali resources and externalize temporary-view strings without changing preference behavior. | Generation, translation coverage, both-locale widget tests, analysis and debug APK build pass. |
| 1C.8B — Language switching and preference verification | Wire selected language to Provider and persistent preferences; add temporary accessible controls. | Switching, restoration, invalid-value fallback, save-failure, rapid-change, navigation-history and narrow-layout tests pass; analysis and debug APK build pass. |
| 1C.8C — Final integration and physical-device verification | Audit the foundation and perform an initial physical Android check. | Automated checks and APK asset inspection pass; student confirms install, launch and visual basics on a real phone; remaining native checks are tracked for 1F. |
| 1D — Backend initialisation | Create Express project, scripts, environment template, health endpoint and test foundation. | Server starts with documented configuration; health and test commands pass. |
| 1D.1 — Node.js and npm environment verification | Check local Node/npm/npx, registry/cache, port 3000, backend placeholder and ignore rules. | Runtime and registry checks pass; backend remains uninitialized and port status is recorded. |
| 1D.2 — Backend initialization and modular folder structure | Establish package metadata, scripts and modular source/test directories. | Intended structure and metadata are reviewed without installing application dependencies. |
| 1D.3 — Essential backend dependency installation | Add the approved Express foundation packages. | Dependency graph and lockfile resolve cleanly with documented versions. |
| 1D.4 — Express server and health-check endpoint | Start the minimal server and health route. | Health response and startup behavior pass focused checks. |
| 1D.5 — Environment configuration and security middleware | Add validated configuration and baseline security middleware. | Development and production settings reject unsafe values; middleware checks pass. |
| 1D.6 — Centralized error handling and response structure | Standardize API success and failure responses. | Errors are safe, consistent and covered by tests. |
| 1D.7 — Automated testing and final backend verification | Run the complete backend test and startup gates. | Tests, health endpoint and documented local commands pass. |
| 1E — MySQL initialisation | Verify MySQL, create the empty project database and restricted runtime account, install the driver, and establish safe connectivity. | All six checkpoints pass with repeatable read-only verification and no credential exposure. |
| 1E.1 — MySQL environment and server verification | Inspect the existing client/server installation, service, port and database placeholder without modifications. | MySQL server responds and authenticated read-only queries confirm version, port, character set, collation and any existing `sarthi` database. |
| 1E.2 — Sarthi database and restricted database user | Create only the project database and least-privilege local account after verified access. | Database and user permissions are independently checked without storing credentials in Git. |
| 1E.3 — MySQL driver installation | Add the compatible `mysql2` backend driver. | Lockfile, module loading and security audit pass. |
| 1E.4 — Database configuration and connection pool | Add validated non-secret settings and a bounded connection pool. | Safe configuration and pool behavior pass focused checks. |
| 1E.5 — Database connectivity and health verification | Verify database reachability through the backend using the restricted account. | Local connection and truthful health reporting pass without leaking credentials. |
| 1E.6 — Database testing and final verification | Complete database foundation tests and documentation. | Repeatable database and backend checks pass; remaining limitations are recorded. |
| 1F — Integration and verification | Complete checkpoints 1F.1–1F.3 without expanding into Phase 2. | Preflight, native full-stack checks and final regressions all pass; Phase 1 evidence is documented. |
| 1F.1 — Context recovery, integration preflight and connectivity preparation | Recover repository state; inspect Flutter, Express and MySQL boundaries; regress backend/database; verify the toolchain; prepare the Android plan. | Read-only architecture findings, 73 tests, live database verification, controlled HTTP checks and tool versions are recorded; native gaps and approvals are explicit. |
| 1F.2 — Full-stack integration and native Android verification | Use local Express, ADB reverse and a physical Android device to verify success, failure/recovery and deferred native checks. | Approved device-side connectivity evidence and every deferred Android checklist item pass without exposing secrets or disturbing unrelated processes. |
| 1F.3 — Final documentation and Phase 1 completion | Review the committed final regressions from 1F.2 and reconcile Phase 1 records without repeating verified work. | Every acceptance gate maps to recorded evidence; limitations and next phase are explicit; Phase 1 is marked Completed. |
| 2 — Database and backend foundation | Define core accounts, places, routes, journeys, alerts and the backend/API architecture contract. | Approved schema, migrations, restricted access, deterministic seeds and shared data helpers are verified; validation, ownership, privacy and API conventions are documented for mandatory feature-phase implementation/tests. |
| 2.1 — Database schema design and planning | Reconcile requirements; propose essential and future tables, relationships, authorization boundaries, indexes, deletion policy, Mermaid ER diagram and data dictionary. | Student accepts the documentation-only proposal and its privacy rules; no SQL, tables, seeds, APIs or tests are created/run. |
| 2.2 — Migration infrastructure and schema implementation | Select a migration mechanism and implement the approved essential schema through an authorized migration workflow. | Forward-only status/apply/verification matches the approved dictionary, reports partial DDL honestly and leaves the runtime account DML-only. |
| 2.3 — Seed data and database access layer | Add clearly labelled non-production seed data and the shared parameterized database/repository boundary. | Deterministic seed and database checks pass; prototype routes are not represented as verified production data. |
| 2.4 — Backend foundation finalization | Reconcile the implemented foundation and document validation, transactions, authorization, pagination, privacy, API contracts and Phase 4 prerequisites. | Existing verification records satisfy the foundation scope; no feature API/auth behavior is claimed, and its access-control tests remain required in the implementing phase. |
| 3 — Flutter UI foundation | Build shared accessible components and app flows from the design system. | Screens match documented IDs; semantics, contrast, scaling and widget tests reviewed. |
| 4 — Authentication and registration | Implement traveller/caretaker sign-up and sign-in using JWT and bcrypt. | Auth tests cover success, failure, token handling and role authorization. |
| 5 — Profiles and account linking | Implement profiles and consent-based linking. | Traveller approval and revocation are enforced and tested. |
| 6 — Destinations and route management | Manage familiar places and easy/fast route choices. | Verified route data provenance, route choice and place permissions tested. |
| 7 — Step-by-step journey navigation | Present one instruction per screen, audio, progress and completion. | Real-device journey walkthrough and accessibility checks pass. |
| 8 — GPS and real-time caretaker monitoring | Add location permissions, map views and Socket.IO progress updates. | Consent, connection loss and location update paths tested on a real device. |
| 8.1 — Integration bug fix | Decouple C06 journey status from the pending alert service. | Journey/null and alert loading, errors and retries are independently rendered and regression tested in both languages. |
| 8.2 — Environment verification and stabilization | Verify the replaced Flutter/Dart SDK, AGP patch, dependency resolution and Android build without feature or dependency expansion. | Tool versions and warnings are documented; dependency resolution is reproducible; the development APK builds. |
| 9 — Safety and emergency assistance | Add help contact, alerts and safe fallback flows. | Help actions, confirmation and failure states tested without misleading success messages. |
| 10 — Accessibility and offline functionality | Polish English/Nepali, text scaling, semantics, audio and SQLite fallback. | Accessibility review and offline/reconnect scenarios pass on a real device. |
| 11 — Integration and comprehensive testing | Run frontend, backend, database and end-to-end checks together. | Automated checks pass and observed defects are resolved or documented. |
| 11.1 — Email OTP and password recovery | Add Brevo email OTP recovery for both roles, durable limits, single-use authorization and the complete Flutter flow. | Migration and focused tests pass; a controlled email resets a password, revokes sessions, and old/new sign-in is verified; Flutter analysis and a development APK pass. |
| 12 — Deployment and APK generation | Deploy API and compatible MySQL hosting; produce Android APK. | Deployment health and signed/tested APK documented, with secrets kept out of Git. |
| 13 — User evaluation and documentation | Evaluate with 5–10 real participants and complete academic report. | Real consented feedback and findings recorded; no invented participant data. |

Plan phases in sequence, adjusting details through recorded decisions when
evidence warrants it. Prototype sample routes and account details must not be
treated as production data or credentials.

Phase 11.1 was implemented on 02/12/2026. Migration 026, provider failure
handling, OTP expiry/resend/attempt/rate limits, reset authorization, session
revocation, localized Flutter integration, focused tests, analysis and a
development APK are verified. Real Brevo delivery and complete old/new-password
checks on newly registered Traveller and Caretaker accounts remain a manual
gate and must not be marked completed until observed.

Phase 1C.2 establishes only directories. New screen implementations belong in
individual folders within the five `app/lib/screens/` groups. No actual asset,
localization, route, theme or state files are part of this checkpoint.

Phase 1C.3 adds only the seven requested foundation dependencies. The resolved
Android preference and path-provider implementations are intentionally locked
to pre-JNI versions so the Android APK builds with the existing toolchain.
Review that lockfile choice before any broad dependency upgrade.

Phase 1C.4 uses a temporary common foundation screen to verify the app entry
point. Its English labels are replaced by localized resources in 1C.8; it does
not count as a built Figma screen.

Phase 1C.5 centralizes the Figma palette, type, spacing, radii, button/card/input
styles and theme. It bundles the approved original logo plus licensed Inter and
Noto Sans Devanagari fonts. Automated checks cover asset loading, contrast,
large targets and 2× text scaling on a narrow test viewport. Visual and
physical-device review remain for 1C.8. GoRouter is configured in 1C.6 and
Provider in 1C.7.

Phase 1C.6 registers only `/` (`foundation`) and `/navigation-check`
(`navigationCheck`). The second path and unknown-path fallback use the same
temporary verification view. These are test surfaces, not Figma screens. Add
the following routes when their actual views and behavior are implemented;
the IDs follow [user-flows.md](design/user-flows.md) and
[screens.md](design/screens.md):

| Planned area | Figma flow and screen IDs | Intended navigation group |
|---|---|---|
| Onboarding | S01–S02 launch and role choice | `/welcome`, `/choose-role` |
| Authentication | T01–T09, C01–C02 sign-in, registration and reset | `/auth/...` |
| Traveller home and destinations | D01, N01–N03 | `/traveller/...` |
| Route choice and journeys | J01–J08, O01–O18, R01–R07, NP01–NP07 | `/journeys/...`; reuse layouts with route data and locale |
| Help, pause and history | P01–P02, H01–H06, B01–B02, Y01–Y02 | `/traveller/help/...`, `/journeys/...`, `/traveller/history/...` |
| Caretaker dashboard and tools | C06–C22, X01–X10 | `/caretaker/...`; reuse place-edit flow |
| Profiles and account linking | L01–L08, T10, C03–C05 | `/profiles/...`, `/links/...`; require traveller approval |
| Settings | E01–E09, C19–C22 | `/settings/...`, `/caretaker/settings/...` |

These path groups are planning notes only. They confer no access and require
real screens, data contracts, and later authentication/consent guards before
registration. Physical Android navigation verification remains deferred to
1C.8.

Phase 1C.7 loads non-sensitive preferences before app startup and exposes one
stable `AppState` through Provider. It stores the planned language code and
large-text flag but does not yet apply either setting to the UI. The preference
service defaults invalid values safely; secure token storage is isolated from
SharedPreferences and tested with a fake backend. The Dio client has no API
methods or network calls. `SARTHI_API_BASE_URL` defaults to
`http://localhost:3000` for debug development with
`adb reverse tcp:3000 tcp:3000`; release startup rejects HTTP and requires an
HTTPS override. The
Android debug manifest permits localhost cleartext only. Real Android secure
storage and physical-device behavior remain for 1C.8. Backend connectivity
remains for 1F; no server is available in this phase.

Phase 1C.8A generates `AppLocalizations` from the paired English/Nepali ARBs
and registers the generated app delegate alongside Flutter's Material,
Widgets and Cupertino delegates. The installed Flutter SDK supports `ne` in
all three. All temporary-view visible and accessibility strings are covered;
the SARTHI wordmark remains unchanged. The device locale may select a
language, but the stored `AppState.languageCode` is deliberately not wired to
`MaterialApp.router` until 1C.8B. Tests cover key parity, both-locale screens,
unknown paths, font registration and 320 dp/2× layout. The bundled font's
cmap contains all Devanagari code points used in the current ARB. Tests do
not establish physical-device glyph appearance; visual, pronunciation and
secure-storage checks belong to 1C.8C. No finished Figma screen is claimed.

Phase 1C.8B applies `AppState.languageCode` to `MaterialApp.router` through
Provider. The temporary foundation view offers full-width English and Nepali
choices with visible and semantic selection state. A choice updates the UI
before persistence completes; writes are serialized so rapid changes retain
the final saved value. Missing or invalid saved values default to English.
If storage fails, the current session keeps its chosen language and displays
a localized retry message; the next launch restores the last saved choice.
The stable GoRouter retains the current route and Back history. Generated
translations, formatting, analysis, 26 tests and the Android debug APK build
passed. Real-device font appearance, readability, navigation and storage
behavior remain for 1C.8C; Phase 1C remains in progress.

Phase 1C.8C automated verification passed on 26/11/2026: localization
generation, formatting, clean analysis, all 26 tests and an Android debug APK
build. APK inspection found the original logo and both bundled font files.
No dependency, package version or lockfile changed. The audit found one
normal application entry point, one router, one Provider-backed preference
state and separate SharedPreferences, secure-storage and Dio abstractions.
Only the working temporary routes are registered. The debug-only storage probe in
`app/tool/` is a separate entry point and is not part of normal navigation.
No Android phone was connected, so physical launch, font appearance, language
restoration, system Back, large system text and native storage remain pending.
The student subsequently reported installation and launch on a Realme
RMX3471 (Android 14), plus visual verification of the original logo, theme,
typography, English/Nepali text, language switching and navigation screen.
This closes the Phase 1C foundation checkpoint for backend work. Native
secure-storage probing, full language preference restoration, large system
font accessibility and complete forward/Back navigation remain unverified
and are deferred to 1F; no pass is claimed for them.
The scaffold's generic package description, default Android launcher icon
and debug release signing remain delivery polish for Phase 12; they do not
affect this debug verification and must not be mistaken for a release-ready
configuration.

Phase 1D.1 environment verification on 26/11/2026: Node.js v24.13.0,
npm/npx 11.6.2, `darwin`/`arm64`, executable `/usr/local/bin/node` and npm
`/usr/local/bin/npm`. The runtime smoke test passed. The registry is
`https://registry.npmjs.org/` and `npm ping` returned PONG in 379 ms; the
cache at `/Users/harshitthakur/.npm` exists and is writable. No process was
listening on port 3000. `backend/` still contains only `.gitkeep`; the root
ignore rules cover Node dependencies, environment secrets, logs and coverage,
while `package-lock.json` remains trackable. Node 24 exceeds
[Express 5's documented Node 18 minimum](https://expressjs.com/en/5x/starter/installing/).
No backend package or dependency was created.
Proceed next to 1D.2.

Phase 1D.2 initialized the private `sarthi-backend` v0.1.0 CommonJS package
with planned entry point `src/server.js`. It created `src/config`,
`controllers`, `routes`, `middleware`, `services`, `models`, `validators`,
`utils`, and `tests/unit` and `tests/integration`, each tracked with `.gitkeep`.
The redundant root backend placeholder was removed. `npm pkg get` reported
the expected fields, Node loaded `package.json`, and `npm ls --depth=0`
reported no dependencies. The root ignore rules exclude generated packages,
secrets, logs and coverage while leaving a future `package-lock.json`
trackable. No server or API implementation exists. Proceed next to 1D.3;
Phase 1D remains in progress. The four Android checks deferred to 1F remain
open.

Phase 1D.3 installed production dependencies Express 5.3.0, dotenv 18.0.10,
cors 2.8.6 and helmet 8.3.0, and development dependencies nodemon 3.1.11,
Jest 29.7.0 and supertest 7.3.2. Node 24/CommonJS loading and development
tool invocations passed. The initial latest Jest/nodemon graph produced 19
moderate audit findings in development-only glob/minimatch dependencies; a
targeted version choice reduced the final full and production audits to zero
without overrides or `audit fix --force`. `npm outdated` lists newer Jest
30.5.2 and nodemon 3.1.14, deliberately deferred pending a safe dependency
graph. Transitive `glob@7` and `inflight` deprecation warnings remain. The
lockfile is tracked and `node_modules` remains ignored. No server, endpoint
or application test was implemented. Proceed to 1D.4; 1D remains in progress.

Phase 1D.4 separates the importable Express app (`src/app.js`) from the local
listener (`src/server.js`). The app parses JSON and mounts one health route;
`GET /api/health` returns HTTP 200 with `success: true`, message
`Sarthi API is running`, and status `healthy`. It measures API-process
responsiveness only. Syntax checks and no-listener import passed. Both
`npm start` and nodemon-backed `npm run dev` served the expected JSON over
localhost; a deliberate occupied-port check failed clearly without reporting
successful startup. The listener was stopped and port 3000 released. `npm ls` matched
the Phase 1D.3 versions and the lockfile did not change. No security middleware,
database health, authentication, application API or actual test suite is
claimed. Next: 1D.5; Phase 1D remains in progress.

Phase 1D.5 uses dotenv without overriding external variables and validates
the environment, host, port and exact CORS origins. The default remains
`127.0.0.1:3000` with no browser origins; production needs explicit host and
port and HTTPS browser origins. Helmet supplies default security headers,
`X-Powered-By` is removed, and JSON bodies are limited to 100 KB. Controlled
HTTP checks on an alternate port confirmed the unchanged health JSON, Helmet
headers, native/no-Origin access, approved and denied browser origins, 204
preflight, and 413 on oversized JSON. Invalid port and environment values
failed clearly; external PORT overrode `.env`. Both start and dev scripts
worked, and the verification processes were stopped. A pre-existing port 3000
process was left alone. The default Express error body/logging for rejected
payloads remains until centralized error handling in 1D.6. Dependencies and
lockfile stayed unchanged; deferred Android checks remain assigned to 1F.

Phase 1D.6 centralizes response helpers, validated expected errors, 404
handling and safe error translation after the existing routes. Controlled
local HTTP checks returned the unchanged health 200, JSON 400, unknown route
404 and body-size 413 with stable JSON codes. An isolated Express 5 async
harness verified expected 422 and generic 500 errors, including invalid
AppError normalization. Helmet and CORS behavior remained intact; JavaScript
syntax checks and `npm ls --depth=0` passed. Dependencies and lockfile did not
change. The full persistent Jest suite belongs to 1D.7. Phase 1D remains in
progress; deferred Android checks remain assigned to 1F.

Phase 1D.7 adds Jest/Supertest tests independent of local dotenv files and
running servers. Four suites and 31 tests passed twice. Coverage excluding
listener-only `server.js` is 97.59% statements, 95.58% branches, 100% functions
and 98.76% lines. Syntax checks, dependency listing, controlled start/dev
health checks and app-import separation passed. Full and production npm audits
reported zero vulnerabilities; newer Jest/nodemon versions remain available
without an upgrade. Dependencies and lockfile stayed unchanged. Phase 1D and
all seven checkpoints are completed. Phase 1E is next; the deferred physical
Android checks remain assigned to 1F. Phase 1 overall remains in progress.

Phase 1E.1 is completed. The official MySQL Community Server 9.5.0 ARM64
client and server binaries are installed under `/usr/local/mysql`; installer
receipts, launch daemon and preference pane are present. The student
authenticated as root at `127.0.0.1:3306` and reported MySQL 9.5.0,
`utf8mb4`, `utf8mb4_0900_ai_ci`, and a successful `SELECT 1`. No `sarthi`
database existed. The earlier stopped-service observation remains historical
evidence from before the student's authenticated run. Backend regression: 31
tests in four suites passed, and the seven-package dependency tree was
unchanged. Phase 1E.2 can now prepare manual database and restricted-user
creation. Deferred physical Android checks remain assigned to 1F.

Phase 1E.2 is completed. The tracked SQL and
database README define `sarthi` with `utf8mb4_0900_ai_ci` and the exact
loopback account `'sarthi_app'@'127.0.0.1'`. Only `SELECT`, `INSERT`, `UPDATE`
and `DELETE` are granted on `sarthi.*`; the template contains a conspicuous
password placeholder and no credential. Preflight checks require the student
to stop if the schema or account already exists. Completion requires root-side
schema, account, grant and empty-table evidence plus successful application
account authentication and `SELECT 1`. The student confirmed those results,
the intended grants and an empty `SHOW TABLES` result. Separate tracked
runtime variables now use the single `backend/.env.example` template, while
the separate administrative example remains under `database/`; actual local
credential files stay ignored. No table, migration, driver, pool or
backend logic was added. All 31 backend tests pass and dependencies remain
unchanged. Phase 1E.3 followed as the next checkpoint.

Parallel development now uses `main` for Phase 1 completion and Phase 2
backend/database work, while Phase 3 Flutter UI work proceeds independently on
`feature/frontend` in a separate worktree. Frontend-owned `app/`,
`app/README.md` and `docs/frontend/` remain outside Codex's write scope. Shared
design sources stay read-only, and unmerged frontend work is not completion
evidence. Any Phase 1F Flutter edit requires branch coordination first.

Phase 1E.3 is completed. Stable mysql2 3.24.6 is recorded as a production
dependency and its Node `>=8` declaration covers the verified Node 24.13.0
runtime. CommonJS loading and the promise `createPool` interface passed. The
lockfile added the driver and its required transitive packages while existing
direct dependency versions stayed fixed. All 31 backend tests passed, and both
full and production-only npm audits found zero vulnerabilities. No credential,
pool, live connection or SQL operation was used, so server-level MySQL 9.5
driver connectivity remained unclaimed. Phase 1E.4 followed as the next
checkpoint. Parallel ownership and Phase 1F Android deferrals remain unchanged.

Phase 1E.4 is completed. `backend/.env` is the single runtime configuration
source and is resolved independently of the terminal working directory with
external variables retaining precedence. Database host, port, name, user,
password, connection limit and timeout are centrally validated; sensitive
values have no defaults and root runtime use is rejected. A single lazy
mysql2 promise pool supports reuse, controlled acquisition/release and safe
shutdown with sanitized failures and `utf8mb4` configuration. Six suites and
62 tests passed. Coverage is 98.54% statements, 96.03% branches, 100%
functions and 99.23% lines. App import and the exact health response pass
without database credentials. Dependencies and lockfile are unchanged, and no
live connection or SQL occurred. Phase 1E remains in progress; 1E.5 is next.

Phase 1E.5 is completed. After student confirmation of credential rotation,
non-secret preflight checks confirmed an ignored runtime file, validated
`sarthi_app` settings, administrative isolation and reachable MySQL. Read-only
pool operations verified the MySQL 9.5.0 handshake, active `sarthi` database,
intended authenticated account, `SELECT 1`, empty schema, sequential reuse,
release and shutdown. A bounded readiness service and separate `/api/ready`
endpoint return safe 200 or 503 contracts without changing `/api/health`.
Live controlled processes verified real readiness and isolated database
failure while liveness remained 200. Eight suites and 69 tests passed;
coverage is 98.32% statements, 93.85% branches, 100% functions and 99.4%
lines. Both audits report zero vulnerabilities. Dependencies and lockfile are
unchanged; no database state changed. Phase 1E remains in progress; 1E.6 is
next. Parallel ownership and Phase 1F deferrals remain unchanged.

Phase 1E.6 and Phase 1E are completed. A dedicated `npm run test:db` command
uses the existing loader, validation and pool to perform only read-only checks.
It passed against MySQL 9.5.0 with the `sarthi` database, exact
`sarthi_app@127.0.0.1` identity, `utf8mb4`/`utf8mb4_0900_ai_ci`, the four
approved DML grants, zero tables, sequential physical-connection reuse and
clean pool shutdown. The empty schema is checkpoint evidence, not a permanent
script requirement. Controlled live HTTP checks returned exact health and
ready 200 contracts; isolated database failure returned sanitized 503 in
0.193 seconds while health remained 200. Nine suites and 73 tests pass with
98.32% statements, 93.85% branches, 100% functions and 99.4% lines. Full and
production audits find zero vulnerabilities. Dependencies and lockfile are
unchanged, credentials remain ignored, and no database state changed. Overall
Phase 1 remained In Progress and Phase 1F was Pending at the close of 1E.
Deferred Android checks and parallel frontend ownership remained unchanged.

Phase 1F.1 is completed. Context recovery confirmed clean `main` at `1dad4a9`
and the separate active `feature/frontend` worktree; no frontend file or
worktree was changed. The existing app uses a compile-time
`SARTHI_API_BASE_URL`, debug-only localhost cleartext policy and a configured
Dio transport, but it has no endpoint method or network call. The backend
retains exact `/api/health` liveness and `/api/ready` database-readiness
contracts, and the database verifier remains read-only under `sarthi_app`.

Nine Jest suites and 73 tests passed. `npm run test:db` passed the connection,
identity, MySQL 9.5.0, encoding/collation, least-privilege grants, zero-table
inspection, reuse and shutdown checks. The reviewed eight-package direct
dependency graph resolved. A controlled listener on port 43117 returned exact
HTTP 200 health and readiness bodies and was stopped cleanly. Available tools
are Flutter 3.47.0, Dart 3.13.0, Android SDK 36.0.0/command-line tools 21.0,
ADB 37.0.1, Android Studio OpenJDK 25.0.4.1, Node 24.13.0, npm 11.6.2 and
MySQL 9.5.0. Existing Flutter-channel, Android-licence, duplicate-ADB and iOS
warnings remain documented and did not block preflight.

Phase 1F.2 uses a loopback Express listener on port 3000, the SDK-owned ADB,
`adb reverse tcp:3000 tcp:3000`, and
`--dart-define=SARTHI_API_BASE_URL=http://localhost:3000`. The normal app cannot
prove connectivity because it makes no request. Student approval and frontend
coordination are therefore required before adding the single proposed
debug-only `app/tool/api_connectivity_probe.dart`; no existing Flutter file,
screen, route, package or production behavior needs to change. The probe will
reuse the existing configuration/client, verify exact 200 health/readiness and
expected 503 readiness contracts, emit safe output and close Dio. Diagnostic
expectation modes cover success, server unavailability and database
unavailability. Failure checks stop only their own backend process; database
failure uses a temporary unused DB port override, not a MySQL service or state
change, before restoring and rechecking the normal configuration.

The native checkpoint must cover device success, backend failure/recovery,
database-readiness failure/recovery, the existing secure-storage probe,
English and Nepali restoration after restart, large system text, path/named
forward navigation, on-screen and Android system Back, and walkthrough
stability. Stop only verification-owned processes and record model, Android
version, date and outcomes without a full device serial or private data.
Phase 1F.3 performs the final regressions and documentation gate. At the close
of 1F.1, overall Phase 1 remained In Progress and Phase 2 remained Pending.

Phase 1F.2 is completed. The approved ownership exception added only the
debug-only `app/tool/api_connectivity_probe.dart` on `main`; no other Flutter
file or the `feature/frontend` worktree changed. On the Realme RMX3471 running
Android 14, the probe used the existing API configuration/client and ADB
reverse to validate exact health/readiness 200 responses from the real local
Express/MySQL stack. It then passed backend-unavailable handling and recovery.
An isolated verification-owned backend with unused database port 65534
returned health 200 and exact sanitized readiness 503; restoring the normal
backend returned both endpoints to 200 without stopping MySQL or changing a
credential, schema, grant or record.

The existing physical secure-storage probe passed write, read and delete.
English and Nepali each survived force-stop/restart. Path and named forward
navigation, visible Back and Android system Back passed. UIAutomator confirmed
semantic labels for content and actions. The device's normal settings UI
temporarily applied Very large text (`font_scale=1.6`); screens stayed
scrollable, actions remained reachable, the navigation view did not overflow
and the setting was restored to 1.0. The normal app and English preference
were restored, ADB reverse was removed, ports 3000/65534 were released and all
verification-owned backend processes stopped.

Final checkpoint regression passed clean Flutter analysis, all 26 Flutter
tests, all 73 backend tests, the live read-only database verifier and the
unchanged eight-package dependency listing. Debug startup required waiting for
the activity's fully drawn event before visual capture, but no crash or
instability occurred. At the close of 1F.2, that checkpoint was Completed,
1F.3 remained Pending, overall Phase 1 remained In Progress, and Phase 2 had
not started.

Phase 1F.3 and Phase 1 are completed on 27/11/2026. This documentation-only
checkpoint followed the student's instruction not to repeat the final tests,
builds, database verification or Android walkthrough already committed in
1F.2. The evidence review mapped each acceptance boundary to its completed
record: 1A documentation/structure, 1B Git baseline, 1C Flutter foundation and
physical native checks, 1D Express foundation, 1E restricted MySQL foundation,
1F.1 integration preflight, and 1F.2 real-device full-stack verification with
failure/recovery and final regressions. No criterion remained unverified.

The Phase 1 implemented stack is Flutter/Dart with Provider, GoRouter, Dio,
SharedPreferences, secure storage and English/Nepali localization; Node.js and
Express with dotenv, CORS and Helmet; MySQL through the mysql2 promise API and
the restricted loopback account; and Flutter/Jest/Supertest plus physical
Android verification. The local integration path is Android debug app → ADB
reverse → loopback Express → restricted MySQL. It is not deployment evidence.

Known limits are deliberate phase boundaries: no application schema,
migrations, seed data, authentication or domain APIs; no production hosting or
release signing; no iOS verification; planned GPS/maps/offline/audio/live
features remain unimplemented; and Phase 3 UI work remains unmerged in its
separate worktree. Existing toolchain warnings remain recorded. Phase 2 —
database and backend foundation — is the next sequential phase and will define
core schema migrations and API contracts. No Phase 2 work began here.

Phase 2.1 began on 27/11/2026 as a documentation-only design checkpoint. Phase
2 is split into four explicit gates: schema design/approval (2.1), migration
infrastructure and essential schema implementation (2.2), seed data and the
database access layer (2.3), and backend foundation finalization (2.4). The
proposal defines 13 essential tables for accounts/preferences, request-based
many-to-many linking, familiar places/routes/steps, journeys/events/consent and
alerts/recipients. Four tables are explicitly deferred: verification tokens,
refresh sessions, place requests and ephemeral raw journey locations.

The student approved the authorization and privacy basis before the proposal:
caretakers initiate requests; only travellers approve or decline; either party
can unlink; linking never grants GPS access; supported/delegated approval is
future scope; and GPS is opt-in for each journey and linked caretaker. Raw GPS
samples are deleted when the journey ends or no authorized location consent
remains, while non-location summaries and minimal consent audit records may be
retained. The proposal is recorded in `database/SCHEMA_DESIGN.md` and
`database/DATA_DICTIONARY.md`. After student approval, the final consistency
review strengthened composite ownership foreign keys, pending-request and
active-journey uniqueness, append-only consent intervals, revocation/deletion
behavior and the one-way dependency from future tables to the essential core.
No SQL, schema object, seed, API, Flutter file or test changed or ran. Phase 2.1
is Completed. At that checkpoint, Phase 2.2 had not started and required
separate authorization.

Phase 2.2 completed on 27/11/2026. It uses 13 ordered, one-table SQL files and
an isolated mysql2 runner with `migrate:status`, `migrate` and
`migrate:verify` npm scripts. The runner reads only the ignored
`database/.env.admin`, fixes the target to `sarthi`, acquires an advisory lock
and writes `_schema_migrations` records only after each table DDL succeeds.
Express and the runtime pool never load administrative credentials.

Preflight confirmed the expected `sarthi` database, character set/collation and
zero-table starting state. Application created the ledger and the 13 approved
essential tables in foreign-key order. Reapplying skipped all versions.
Verification passed 13 file/ledger/live-schema checksums, 137 columns, 70
indexes, 30 foreign keys, 30 check constraints, zero seed/application rows and
the unchanged DML-only runtime grants. The one observed verifier mismatch was
MySQL 9.5 reporting non-grantable global `USAGE`; the verifier now accepts only
that no-capability row (or no global rows) and still rejects every real global
privilege.

MySQL DDL implicit commits are explicit in the runner and documentation. The
13-file sequence is not described as atomic, provides no automatic rollback and
stops with the actual table/ledger state on failure. No deferred table, seed,
authentication, application API, dependency, automated test suite, Flutter file
or frontend worktree changed. Phase 2.2 is Completed; Phase 2.3 remains Pending
and was not started.

Phase 2.3 completed on 27/11/2026. A versioned JSON fixture now defines four
fictional reserved-domain users, English/Nepali accessibility preferences,
three traveller-approved many-to-many caretaker links, six fictional places,
four inactive draft routes and 20 bilingual steps. The 47 inserted rows carry
no coordinates, raw link code, known password, journey, consent, alert or GPS
sample. Route provenance explicitly denies verified-live status.

The standalone seed runner uses the restricted `sarthi_app` runtime pool,
requires `NODE_ENV=development`, checks all 13 migration ledger entries and
wraps DML in one transaction. Stable-key matches are retained; a different
record stops and rolls back without update/delete behavior. Initial application
inserted 47 rows, a second application reported zero inserted/47 existing, and
read-only seed verification passed.

The shared database layer exposes mysql2 `execute` parameter binding,
guaranteed pool-connection release, commit/rollback transaction handling and
sanitized driver failures. A documented repository boundary reserves static
feature persistence for later checkpoints without adding business logic. No
dependency, schema/migration, authentication, API, automated test suite,
Flutter file or frontend worktree changed. Phase 2.3 is Completed; Phase 2.4
remains Pending and was not started.

Phase 2.4 and overall Phase 2 completed on 27/11/2026 through a
documentation-only architecture review. The approved design, migration
files/ledger evidence,
seed behavior, restricted runtime pool, database helpers, generic Express
responses/errors and privacy rules were reconciled with no inconsistency. The
resulting `backend/ARCHITECTURE.md` defines the one-way route/validation/
controller/service/repository/database flow, request shape rules, safe API
errors, parameterized queries, service-owned transactions, bounded keyset
pagination, deny-by-default ownership checks and data-minimizing logs/responses.

The original Phase 2 completion wording was narrowed to the actual foundation
boundary. Phase 1 already verified generic response/error/readiness behavior;
2.2 verified schema/checksums/grants; and 2.3 verified seed application,
idempotency and the live transaction/query path. Feature validation and
access-control tests cannot truthfully exist before their Phase 4+ endpoints, so they
remain mandatory acceptance evidence for each implementing phase rather than a
claim of Phase 2.4.

Phase 4 prerequisites are now explicit: decide email/mobile identity scope and
canonicalization; choose a real verification/reset channel; approve accessible
password, bcrypt, throttling and JWT policies; decide refresh sessions; migrate
hashed verification/session storage when required; define immutable auth
context and disabled-account handling; and add isolated authentication, token,
rate-limit and role-denial tests. None was implemented. No automated test or
database verification was rerun, and no dependency, source, schema, record,
Flutter file or frontend worktree changed. Phase 2 is Completed; Phase 4 still
requires separate authorization.

Phase 4 backend implementation was authorized and completed on 27/11/2026,
but the phase remains open against its acceptance gate. The approved policy is:
at least one normalized unique email/E.164 mobile identifier; immediate local
prototype activation without false verification; 15–72-byte-safe Unicode
passwords with bcrypt cost 12 and a local compromised-password blocklist;
15-minute HS256 access JWTs; and rotating, hash-only refresh sessions with a
30-day absolute lifetime, five-session limit and token-family reuse response.
Protected requests validate the referenced live session so logout, rotation or
revocation also disables an already-issued access token.

The API now provides unified registration, login, refresh, current-session
logout, all-session logout and authenticated-user endpoints. Registration
creates its first refresh session and returns tokens. Login throttling enforces
five failures per normalized identifier, ten total attempts per identifier/IP
pair and 50 total attempts per IP in 15 minutes; the process-local mechanism
must become a persistent shared limiter before public/multi-instance use.
Request/response and error contracts are fixed in `backend/AUTH_API.md`.

Migrations 014–016 separate activation from verification, add refresh sessions
and require their creation time to be supplied in UTC. The first 014 run
demonstrated the documented MySQL implicit-commit
boundary: early DDL persisted before a later check-constraint conflict. The
migration was made repeat-safe for the inspected partial state and the forward
recovery completed 014–015. A targeted check then found the local MySQL session
at +05:30 with zero refresh rows, so 016 removed the mixed-clock default before
any session data existed. All 16 ledger entries are applied. Runtime
database credentials remain DML-only and Express never loads the admin file.

No automated suite was run under this checkpoint's restriction. Non-test
syntax and module-load checks passed, and essential migration execution
completed. Flutter integration is also pending: the native client must exchange
refresh tokens in JSON, store both token types only in Flutter Secure Storage
and exclude them from logs/caches. Production registration additionally
requires real contact verification; password recovery/delivery, persistent
distributed throttling and secret-rotation operations remain prerequisites.
On 28/11/2026 Phase 4 passed 17 isolated MySQL/Supertest acceptance tests, the
73-test backend regression, mocked Flutter adapter/session tests and an actual
HTTP Flutter registration/sign-in/me/refresh/logout check. The refresh response
user-ID defect was corrected. Phase 4 is therefore **Completed**. Production
verification/recovery/shared throttling remains a later release gate. The
backend-connected app now launches on Android through ADB reverse; complete
human authentication review remains part of manual testing.

Phase 5 backend implementation was authorized and completed on 27/11/2026,
but the phase remains open against its verification gate. The approved profile
boundary exposes the authenticated user's full safe profile while allowing only
`display_name` changes; email/mobile/role/verification remain authentication
concerns. The four existing preference fields are readable and partially
updatable with exact locale/boolean validation.

The linking workflow now uses a ten-minute `SAR-XXXX-XXXX` code with eight
random Crockford Base32 characters. Accessible input normalization ignores
case, optional hyphens and whitespace. Only an HMAC-SHA-256 digest under a
separate ignored 256-bit secret is stored. Generating a replacement revokes
unused codes but cannot alter an already-consumed code or pending request.
Generation and invalid-submission limits are process-local development controls;
shared persistent counters and trusted proxy configuration remain production
prerequisites.

Caretaker request creation, code consumption, traveller approval/decline,
caretaker cancellation, active-link listing and participant unlinking follow
the approved role and ownership rules. Transactions and row locks protect code
consumption, duplicate pairs and concurrent decisions. Reactivation requires a
new request and fresh traveller approval. Unlinking deactivates the link and
revokes every active progress/location consent with `link_unlinked` in one
transaction; no historical request, link or consent row is deleted or
reactivated.

The contracts and independent verification commands are recorded in
`backend/PROFILE_LINKING_API.md`. On 28/11/2026 the isolated Phase 5/6 suite,
Flutter regression and actual HTTP workflow passed profile/preference
persistence, link expiry/single use, request decisions, authorization and
unlink revocation. Flutter backend mode now uses the real APIs with no mock
fallback. Phase 5 is **Completed**.

Phase 6 backend implementation was authorized and completed on 27/11/2026,
but the phase remains open against its verification gate. Travellers can
create, list, search, update and softly remove their own destinations; an
actively linked caretaker may perform the same operation only for the explicit
traveller scope. Mutation transactions lock and recheck the exact relationship.
Removal retires or deactivates affected route discovery but preserves the
destination, route version and ordered steps required by existing journeys.

Migration 017 adds the single approved `place_requests` table. A request targets
one `traveller_caretaker_link_id`; only that caretaker may list or fulfil it.
Fulfilment rechecks the active link, creates the destination and transitions the
request exactly once in one transaction. A traveller may cancel a pending
request. Unlinking cancels every unresolved request for that relationship in
the unlink transaction, while history remains and a later relink cannot
reactivate it.

The route endpoints are read-only. They require explicit origin, destination
and authorized traveller scope, and return only active `verified` versions
whose endpoints remain active. Draft, inactive and retired versions remain
concealed, including all four fictional Phase 2.3 seed routes. Nullable stored
estimates and ordered bilingual steps are returned without synthesis. When no
verified route exists the list succeeds with an empty result; no live schedule,
availability or transport claim is fabricated.

The contract and independent verification sequence are recorded in
`backend/DESTINATION_ROUTE_API.md`. The migration ledger remains at 17 entries.
On 28/11/2026 the isolated acceptance and actual HTTP gates passed destination
persistence, active-link authorization, cancellation, transactional concurrent
fulfilment, unlink cleanup and verified-route filtering. Flutter backend mode
uses these APIs and shows an honest empty state when no verified route exists.
Phase 6 is **Completed**.

Phase 7 was completed on 28/11/2026. Existing migrations 009–011 already
provided the approved journey, idempotent event and append-only consent schema,
so no new migration was needed. Express enforces verified-route ownership, one
unfinished journey, exact confirmed-step progression, valid lifecycle
transitions, consent on every caretaker read and authorized terminal history.
Flutter backend mode starts, restores and updates these journeys through the
API; prototype mode remains separate. Isolated MySQL acceptance, actual Flutter
HTTP, regression, analysis and debug APK gates passed. Phase 7 is **Completed**;
Phase 8 was completed in code on 29/11/2026. Geolocator collects Traveller
coordinates during an active explicitly shared journey using an Android
foreground notification; authenticated Socket.IO distributes the latest
authorized location to linked caretakers; C08 shows the moving marker with
OpenStreetMap attribution, connection state, last-update time and stale state.
Migration 018 retains only one latest coordinate per journey and deletes it on
journey end or final consent loss. Existing progress-only consents do not grant
location. Isolated realtime and actual Flutter–Express–Socket.IO–MySQL gates,
regressions, analysis and debug APK passed. The Phase 8 code is **Completed**;
two-device physical background/live movement verification remains pending.
Phase 8.1 was completed on 29/11/2026. C06 now keeps a successful journey or
no-active-journey result visible when the deliberately unavailable Phase 9
alert service fails, and exposes independent localized loading, failure and
retry states without converting unavailability into an empty alert list.
Focused and full Flutter tests passed. Flutter 3.50.1 analysis has no errors or
warnings but reports 148 project-wide Material deprecation infos introduced by
the local SDK replacement; resolving that toolchain migration is outside 8.1.
Phase 8.2 was completed on 29/11/2026. Flutter 3.50.1/Dart 3.14.0, AGP 9.1.1,
Gradle 9.3.1, Android SDK/Build Tools 36, NDK 28.2 and Java 25 were inspected;
offline resolution reproduced the SDK-driven lockfile and the development APK
built for compile/target SDK 36. Existing Phase 8.1 full-test results were
reused. Material, built-in Kotlin and future Flutter minimum-version warnings
are documented as separate compatibility work rather than hidden or expanded.
Phase 8.3 was completed on 29/11/2026. A guarded development-only fixture now
creates one visibly fictional verified route for an existing active linked
Traveller, reusing an unambiguous `home` place without editing it. Setup and
soft cleanup are idempotent and refuse non-development/database/account
targets; cleanup never removes historical journeys. Actual authenticated
Traveller/Caretaker route discovery, six exact bilingual steps, journey start,
shared Caretaker read and journey ending passed through Express and local
MySQL. Verification removed only its temporary journey and sessions, and the
fixture remains ready for two-emulator GPS testing. No schema, GPS, application
feature, dependency, production route or Phase 9 behavior changed.
Phase 8.4 was completed on 29/11/2026. Flutter route discovery now trims and
lowercases a saved origin name before comparing it with `home`, matching the
case-insensitive fixture reuse rule. Focused service and J01 regressions cover
`Home`, `home`, `HOME`, surrounding whitespace, the exact fixture-shaped route
and all six bilingual steps. Genuine missing origins, empty route responses and
API failures retain their prior honest empty or retryable behavior. No backend,
database, fixture, dependency, GPS, unrelated UI or Phase 9 behavior changed.
Phase 9 was completed on 29/11/2026. Existing assistance and Caretaker alert
screens now use authenticated REST and Socket.IO services for all five alert
types. Migrations 019–020 allow appropriate standalone assistance, enforce
per-Traveller idempotency, and record recipient-scoped 24-hour contact access.
Active-link and recipient authorization are rechecked for history, realtime
delivery, acknowledgement and contact retrieval. Delivery is marked notified
only after a client event acknowledgement; alert acknowledgement does not imply
resolution, phone contact or emergency response. Alert creation does not alter
journey/location consent. Focused backend and Flutter tests plus an isolated
Flutter–Express–Socket.IO–MySQL gate passed.
Phase 10 was completed in code on 29/11/2026. Active verified instructions and
progress now persist in account-scoped SQLite storage; ordered, UUID-backed
events retry automatically after reconnection without duplicate advancement.
An unexpired secure session can restore its matching cached account and journey
while `/me` is unreachable, while sign-out, expiry and revocation clear local
account data. Localized accessible states distinguish online, offline,
synchronizing, failure and conflict; offline HELP and live location are never
reported as delivered, and Android TTS uses only an installed voice. Focused
offline/restart/retry/isolation/accessibility checks, the existing regression
suites, analysis and a development debug APK passed. Physical-device voice,
background and network-transition scenarios remain for the final testing
phase; Phase 11 was not started.

The journey navigation enhancement was implemented as a focused post-Phase-10
checkpoint on 30/11/2026 without beginning Phase 11. Caretaker place records
now persist a place kind, map coordinates, named/current origin choice and a
Walking or Walking + Bus configuration. Valhalla pedestrian routing generates
geometry, distance and bilingual instruction cards for Caretaker preview and
confirmation; bus points must be explicitly configured and no transit service
is inferred. Current-location routes resolve only when the Traveller starts
Real GPS mode and grants permission. Simulation mode advances a separate
server-resolved waypoint record after confirmed cards and uses the existing
authorized Socket.IO location channel. C08 renders route context immediately
and visibly distinguishes Simulation from Live GPS. Migrations 021–024 and a
guarded development-only demonstration fixture support these additions.

The 30/11/2026 navigation synchronization checkpoint keeps REST as the source
of truth while using authenticated Socket.IO invalidations for automatic
destination and journey-progress refresh, including reconnection. C08 now
separates confirmed progress from actual GPS and simulation positions and
splits completed/remaining route geometry. Migration 025 adds a persisted
map-selected origin so Home can use the same named, current-GPS or direct-map
starting choices as other destinations without changing its destination.

The 01/12/2026 navigation stabilization checkpoint corrected the remaining
integration faults without beginning Phase 11. Journey, location and alert
Socket.IO clients are isolated so one screen/service cannot disconnect another;
C08 resubscribes after reconnect and falls back to a bounded ten-second REST
refresh only while realtime is unavailable. Confirmed card boundaries now map
monotonically from the first card through arrival, while the mounted map keeps
its viewport and continues to distinguish confirmed progress, actual GPS and
Simulation. Exact authorized terminal-journey retrieval preserves the arrival
update, acknowledged GPS writes expose rejection instead of claiming tracking,
and tracking waits for its authenticated socket handshake before accepting the
first native sample. MySQL DATETIME values are interpreted as UTC before
device-local display.
Focused Flutter and backend suites and one development debug APK build passed.
Full analysis reported no errors or warnings and 162 info diagnostics, primarily
the SDK Material deprecations. A complete nine-card journey was then observed
across the two emulators without Check Again: C08 advanced on every accepted
card and retained all completed instructions after arrival. The pre-fix Real
GPS run had foreground fine/coarse permission and location services enabled but
dropped its initial sample before the socket handshake; the startup path is now
serialized, while final physical/background GPS movement remains part of device
testing.

The 02/12/2026 saved-place/navigation correction requires a short name for new
destinations and groups repeated Home, Work/Centre and Market categories on
D01. Same-name, same-kind and same-coordinate Walking and Walking + Bus
submissions now share one destination while different coordinates require a
distinct name. J02 no longer exposes sharing controls; J03–J06 use verified
route geometry with the Traveller's server-accepted GPS/simulation marker.
Destination invalidations reconcile through realtime, reconnect and bounded
offline fallback. Concurrent stale 401 responses no longer revoke a newer
token. Automated backend and Flutter coverage is required; physical GPS and
the final interaction walkthrough remain a manual device gate.

The 03/12/2026 emulator synchronization correction treats the configured API
request as authoritative instead of blocking on Android's general connectivity
signal. This preserves offline queuing for genuine request failures while
allowing ADB-reversed `localhost:3000` to create and update the same journey the
Caretaker reads. Backend-connected map tiles now travel through that API with
strict slippy-coordinate validation, a fixed upstream, timeout and seven-day
client/server caching. Both journey maps fit the full verified route and accepted
position. No schema migration or route-data inference was introduced.
