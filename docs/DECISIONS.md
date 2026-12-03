# Design & Technical Decisions

### D86 — Prefer Railway co-location after verified private MySQL TLS
Date: 03/12/2026
Decision: Recommend one backend replica beside the existing private Railway
MySQL instance, subject to hosted provisioning, readiness and affordable usage.
Trust the instance CA obtained from its authenticated control-plane deployment
logs; retain certificate verification. The public certificate is recorded in
`database/certs/railway-mysql-ca.pem` and the observed evidence is in
`docs/integration/PHASE_12_DEPLOYMENT.md`.
Options considered: Render plus a public Railway TCP proxy; another database
instance; disabling certificate validation.
Reason: Private authenticated SQL passed with TLS_AES_256_GCM_SHA384 after
installing the actual instance CA. External connection/tunnel attempts were
already unsuccessful. Co-location avoids public database exposure and another
external network dependency. No paid upgrade is authorized.
Effect on users: Deployment remains blocked until root credential rotation,
restricted runtime access, migrations, hosted services and the signed APK are
verified. This decision does not claim production readiness or free ongoing
hosting.

Record each important decision when you make it. These notes feed the
"Implementation" and "Discussion" sections of the report.

## Template

```
### D<number> — <short title>
Date:
Decision:
Options considered:
Reason (link to research, user need or feedback):
Effect on users:
```

---

### D1 — Flutter as the framework
Date: 25/11/2026
Decision: Build the app with Flutter (Android + iOS), developed in VS Code.
Options considered:
Reason:
Effect on users:

### D2 — Mock route data instead of live GPS/backend
Date:
Decision: Use local mock route data; live GPS and backend are future work.
Options considered:
Reason:
Effect on users:
Status: Superseded by D5 on 26/11/2026. Retained as the earlier prototype scope.

### D3 — Nepali and English language support
Date:
Decision:
Options considered:
Reason:
Effect on users:

### D4 — Text-to-speech for the Listen button
Date:
Decision:
Options considered:
Reason:
Effect on users:

### D5 — Finalised full-stack architecture
Date: 26/11/2026
Decision: Use Flutter + Dart with Provider and GoRouter for the mobile app;
REST + Dio for API calls; Node.js + Express.js with MySQL via mysql2 for the
backend; JWT + bcrypt for authentication; Socket.IO for real-time updates;
OpenStreetMap + Flutter Map and Geolocator for location; SQLite + sqflite for
offline storage; Flutter TTS + Audioplayers for audio; Flutter Local
Notifications; English and Nepali localization. Plan Render and
MySQL-compatible hosting, with an Android APK as final output.
Options considered: The earlier local-mock-only scope in D2.
Reason: The technology stack was finalised for the project on 26/11/2026.
Implementation and package selection remain subject to phase verification.
Effect on users: The planned app can support consent-based caretaker monitoring,
spoken steps and offline continuity; these benefits are not implemented yet.
Supersedes: D2's claim that the backend and live GPS are future work.

### D6 — Monorepo and phased delivery
Date: 26/11/2026
Decision: Retain the existing Flutter project in `app/`; reserve `backend/`
for Express and `database/` for MySQL migrations and seeds; keep design and
academic references in `docs/`. Track phase status in the root README and
scope/verification in `docs/DEVELOPMENT_PLAN.md`.
Options considered: A separate repository per layer or a new Flutter project.
Reason: Preserve the existing scaffold and references while making each layer
and its later initialization explicit.
Effect on users: No direct app change in Phase 1A; later features can be
verified in separate phases without confusing planned work with completed work.

### D7 — Keep private academic originals out of the baseline repository
Date: 26/11/2026
Decision: Preserve the assignment brief, proposal, planning specification and
full Figma PDF/SVG exports locally, but exclude those five original files from
Git. Track the Markdown design references, screen inventory and project records.
Options considered: Tracking all reference files in the initial commit.
Reason: The originals include authored coursework, survey discussion or full
prototype artwork. A local-only baseline avoids publishing them accidentally
when a remote is added later. Review sharing rights and personal information
before changing this decision.
Effect on users: No application behavior changes. Collaborators need authorized
access to the originals separately to reproduce visual details.

### D8 — Lock pre-JNI Android implementation packages for Phase 1C.3
Date: 26/11/2026
Decision: Keep the requested direct Flutter packages at compatible stable
releases. Lock `shared_preferences_android` 2.4.28 and `path_provider_android`
2.2.23 in `pubspec.lock`, using verified pub.dev archive hashes. Do not add
direct constraints or dependency overrides for these transitive packages.
Options considered: Latest Android implementations, which pulled in JNI and
required Android CMake; older minimum versions, which requested SDK Platform 34.
Reason: The chosen pre-JNI releases resolve with Flutter 3.47/Dart 3.13 and
build an Android debug APK using the available SDK components.
Effect on users: No feature behavior yet. A future broad package upgrade must
recheck native Android toolchain requirements and storage behavior.
Build incident: Early build attempts automatically prepared CMake 3.22.1 and
Android Platform 34. They were interrupted; Platform 34 completed installation
and CMake did not. No SDK version was manually selected or upgraded.

### D9 — Temporary entry-point verification screen
Date: 26/11/2026
Decision: Replace the generated counter demo with a minimal `SarthiApp` and
temporary common foundation screen. Keep the three requested English labels
local to that screen until Phase 1C.8 adds English and Nepali resources.
Options considered: Adding localization early or treating the screen as a
finished Figma frame.
Reason: Phase 1C.4 is limited to entry-point verification and explicitly
defers localization, routing and final visual design.
Effect on users: The build opens a non-interactive verification view. It is not
an accessible travel workflow and must be replaced before user evaluation.

### D10 — Use Figma theme tokens and a separately exported logo
Date: 26/11/2026
Decision: Centralize the verified Figma palette, 18 dp component radius,
68 dp shared button height, 58 dp input surface and Inter/Noto Sans Devanagari
typography. Bundle the original logo exported from Figma node `1:41` as an
application asset. Keep the full academic PDF/SVG exports excluded under D7.
Options considered: Platform fonts and a text-only verification screen.
Reason: Read-only Figma component inspection resolved values left uncertain or
different in the earlier local design guide. Inter and Noto Sans Devanagari are
distributed under the SIL Open Font License; their licenses are included with
the app assets. No additional Flutter package was added.
Effect on users: The temporary foundation view reflects the original branding,
and the theme can render both Latin and Nepali characters. Real-device visual
review and completed English/Nepali localization remain for Phase 1C.8.

### D11 — Register only working routes in the GoRouter foundation
Date: 26/11/2026
Decision: Keep route names and paths in one file, create a GoRouter instance for
each `SarthiApp` lifetime, and use `MaterialApp.router`. Register only the
foundation and temporary navigation-check views. Show a clear return action
for unknown paths. Document future Figma flow groups without making them
navigable yet.
Options considered: Registering placeholder routes for every prototype frame.
Reason: Unimplemented routes would imply working screens and could expose
misleading interactions. A scoped router also keeps widget tests independent.
Effect on users: The temporary app can demonstrate path and named navigation,
Back, and safe recovery from an unknown URL. Authentication, role guards,
localization and real screen transitions remain for their later phases.

### D12 — Isolate app preferences, secure tokens and API configuration
Date: 26/11/2026
Decision: Load non-sensitive language and large-text preferences before app
startup, expose a stable `AppState` with Provider, and keep the existing router
stable across state notifications. Use separate SharedPreferences and
FlutterSecureStorage abstractions. Configure Dio without endpoints or requests.
Set the debug API default to `http://localhost:3000` for a future `adb reverse`
workflow and allow localhost cleartext in Android debug builds only. Reject
non-HTTPS API URLs at production app startup.
Options considered: Storing tokens alongside preferences or hardcoding a
production host.
Reason: Preference corruption needs safe fallbacks; future tokens need secure
storage; the backend is not initialized, so no production host is known.
Effect on users: No current travel feature or language change. Automated
configuration and mock-storage checks pass; actual Android secure storage and
physical-device behavior remain for 1C.8, and API connectivity for 1F.

### D13 — Generate paired English and Nepali resources before switching
Date: 26/11/2026
Decision: Use Flutter's built-in `gen-l10n` with paired `app_en.arb` and
`app_ne.arb`, track generated localization classes, and register their delegate
plus the SDK Material, Widgets and Cupertino delegates in `MaterialApp.router`.
Keep the stored language preference disconnected until 1C.8B. Include `en`
and `ne` in iOS locale metadata.
Options considered: Handwritten string maps or immediate preference-driven
switching.
Reason: Generated APIs enforce key coverage and the installed Flutter SDK
supports Nepali across all required delegates. The separate checkpoint keeps
preference behavior testable in 1C.8B.
Effect on users: Current temporary screens can follow the device locale and
show English or Nepali. This does not implement an interactive language
selector or a completed Figma screen. Nepali copy and font appearance need
real-device and user review in 1C.8C.

### D14 — Apply saved language without resetting navigation
Date: 26/11/2026
Decision: Use the existing `AppState` as the source of `MaterialApp.router`'s
explicit locale, while keeping the GoRouter instance stable. Add temporary
English and Nepali choices to the foundation view. Update the selected locale
immediately and serialize preference writes. On save failure, keep the selected
language for the current session, show a localized retry message, and restore
the last saved value on a future launch.
Options considered: Recreating the root router on locale changes or waiting
for storage before changing the visible language.
Reason: Route history should survive switching, and the choice should feel
responsive. Ordered writes prevent rapid taps from leaving an older language
saved. A visible failure message avoids implying the choice was stored.
Effect on users: Temporary verification views switch between English and
Nepali with a clear selected state. Physical-device readability and storage
behavior still need review in 1C.8C; no final language-selection screen exists.

### D15 — Keep native secure-storage verification separate from the app
Date: 26/11/2026
Decision: Use a debug-only `tool/secure_storage_probe.dart` entry point on a
physical Android device. It uses the existing secure-storage backend and a
non-sensitive test value under a dedicated key, verifies write/read/delete,
and removes the key in a `finally` block. It is not linked from the normal
application entry point or router.
Options considered: A permanent in-app debug screen or treating mocked tests
and an APK build as native-storage evidence.
Reason: The native plugin must be exercised on Android, while the production
foundation should stay free of a test UI and real credentials.
Effect on users: No normal app behavior changes. A successful device probe and
full manual walkthrough remain required for integration; D16 moves them to 1F.

### D16 — Defer remaining Android checks to integration
Date: 26/11/2026
Decision: Close the Phase 1C Flutter foundation checkpoint after the student
reported successful installation, launch and visual checks on a Realme
RMX3471 (Android 14). Carry the native secure-storage probe, full preference
restoration, large system text and complete forward/Back checks into Phase 1F.
Options considered: Treating the unrun checks as passed or delaying backend
environment verification.
Reason: The reported physical basics and 26 passing automated tests support
backend development, while the remaining checks need explicit device evidence.
Effect on users: No new app behavior. The deferred checks retain open status
until observed on the physical device.

### D17 — Use CommonJS for the backend foundation
Date: 26/11/2026
Decision: Set `backend/package.json` to `"type": "commonjs"` and use
`require`/`module.exports` throughout future backend modules. Reserve
`src/server.js` as the entry point without creating it in Phase 1D.2.
Options considered: Native ECMAScript modules or leaving the module type
implicit.
Reason: Explicit CommonJS avoids mixed-module ambiguity as the small Express
foundation is added in later checkpoints. A different module system would
require a deliberate migration decision.
Effect on users: No runtime API exists yet; this establishes a consistent
backend code convention.

### D18 — Keep an audit-clean backend foundation lockfile
Date: 26/11/2026
Decision: Pin Jest 29.7.0 and nodemon 3.1.11 as development dependencies
alongside the requested production packages and supertest. Track the npm
lockfile; do not add overrides or run `npm audit fix --force`.
Options considered: Keeping latest Jest 30.5.2 and nodemon 3.1.14, whose
development-only glob/minimatch graph produced 19 moderate audit findings.
Reason: The selected versions load on Node 24 and produce zero findings in
both full and production npm audits. Their transitive `glob@7` and `inflight`
deprecation warnings remain and warrant later review.
Effect on users: No API exists yet. The current production dependency graph
has no reported vulnerabilities; dependency updates need fresh audit checks.

### D19 — Keep the Express app separate from the localhost listener
Date: 26/11/2026
Decision: Export the JSON-parsing Express app from `src/app.js`, mount the
health route under `/api`, and start a `127.0.0.1:3000` listener only from
`src/server.js`. The health response describes API-process responsiveness.
Options considered: Starting the listener during app import or reporting
future database/service health in the response.
Reason: Separation allows later Supertest coverage without occupying a port;
localhost binding keeps this early server local. Unimplemented services must
not be presented as healthy.
Effect on users: A local process health check is available; no traveller or
caretaker API feature exists yet.

### D20 — Validate backend configuration and allowlist browser origins
Date: 26/11/2026
Decision: Load non-overriding dotenv values into one validated module. Keep
local HTTP on loopback, require explicit production bind settings and HTTPS
browser origins, apply Helmet defaults, remove `X-Powered-By`, allowlist CORS
origins, and cap JSON bodies at 100 KB.
Options considered: Wildcard CORS, public development binding, or unvalidated
environment strings.
Reason: Future authenticated browser requests need explicit origins, while
native Flutter and server clients do not need CORS permission. Invalid bind
settings should fail before listening. Helmet alone does not supply HTTPS or
access control.
Effect on users: The health route remains available locally; no account or
travel feature was added. Centralized error output follows in 1D.6.

### D21 — Centralize safe API responses and errors
Date: 26/11/2026
Decision: Use small shared response helpers, a validated `AppError` for
expected failures, and final not-found/error middleware after the API routes.
Keep the existing health JSON exactly as published. Translate parser failures
to stable 400/413 codes and unexpected failures to a generic 500; log only a
generic marker for unexpected exceptions.
Options considered: Express default HTML errors or logging full exceptions.
Reason: Future API clients need predictable machine-readable failures without
leaking request content, exception messages or stack traces.
Effect on users: Health remains compatible; unknown routes and bad request
bodies now receive concise JSON errors. Application APIs remain unimplemented.

### D22 — Test the backend foundation without local environment or listener dependence
Date: 26/11/2026
Decision: Use CommonJS Jest configuration, mock dotenv for environment unit
tests, mock validated configuration in API integration tests, and use Supertest
against an imported app or isolated error harness. Exclude listener-only
`server.js` from coverage and verify startup separately on controlled ports.
Options considered: Tests that read the developer's `.env` or bind the default
port during every suite.
Reason: Test results should be deterministic and must not disturb an existing
server or disclose local configuration. Separate startup checks cover the
listener boundary without inflating API coverage claims.
Effect on users: The backend foundation has repeatable local checks; this does
not establish database, authentication or travel API behavior.

### D23 — Separate runtime data access from database administration
Date: 26/11/2026
Decision: Use the host-bound account `'sarthi_app'@'127.0.0.1'` for runtime
access and grant it only `SELECT`, `INSERT`, `UPDATE` and `DELETE` on
`sarthi.*`. Reserve database creation, schema changes, user administration and
future migrations for a separate authorized administrative workflow.
Options considered: A single privileged account for application runtime and
migrations, or global privileges for the application account.
Reason: Limiting the runtime account reduces the effect of an application
error or credential compromise and makes schema changes deliberate. A host
specific account also avoids accidentally authorizing remote clients.
Effect on users: No application feature or table exists yet. The verified
runtime account cannot administer or change the database schema.

### D24 — Separate local credential files by operational role
Date: 26/11/2026
Decision: Document runtime variables in `backend/.env.example` and load the
ignored `backend/.env` as the single application configuration source. Keep
administrative variables in the separate database example and actual ignored
`.env.admin`. The backend runtime may use only `sarthi_app`; administrative
credentials are for explicitly approved initialization and migration work.
Options considered: One shared credential file or running the application with
the root account.
Reason: Role separation prevents routine application startup from gaining
schema or user administration rights and reduces accidental credential use.
Effect on users: No credential is committed or consumed yet. Previously
disclosed passwords require manual rotation before future automated use.

### D25 — Isolate frontend and backend ownership across worktrees
Date: 26/11/2026
Decision: Keep backend, database and shared progress work on `main`; develop
Phase 3 Flutter UI independently on `feature/frontend`. Codex owns backend and
database paths, while Claude Code owns `app/`, `app/README.md` and
`docs/frontend/`. Shared design documentation remains read-only.
Options considered: Concurrent edits to the same paths on both branches.
Reason: Explicit ownership reduces merge conflicts and prevents either stream
from treating unmerged changes as verified shared state.
Effect on users: Phase 3 remains In Progress until independently verified and
merged. Phase 1F Flutter changes require coordination before editing.

### D26 — Use mysql2's promise interface for future database access
Date: 26/11/2026
Decision: Install stable mysql2 3.24.6 as a production dependency and use its
CommonJS `mysql2/promise` interface when the connection pool is implemented.
Options considered: Callback-only mysql2 usage or a different MySQL driver.
Reason: The installed driver supports the existing CommonJS backend, loads on
Node 24.13.0 and exposes promise-based pool operations suitable for Express
services. Pool configuration remains a separate checkpoint.
Effect on users: No database request occurs yet. MySQL 9.5 connectivity through
the driver must be demonstrated in a later verification phase.

### D27 — Validate database settings separately and initialize one pool lazily
Date: 26/11/2026
Decision: Resolve `backend/.env` from the module directory with external
variables taking precedence. Validate database settings only when requested,
reject root runtime use, and create one reusable mysql2 promise pool lazily.
Expose controlled connection acquisition and explicit asynchronous shutdown.
Options considered: Pool creation during app import, one pool per request, or
loading the administrative credential file into Express.
Reason: The liveness endpoint must remain usable without database credentials,
while future database services need bounded reuse and predictable cleanup.
Separating validation from app import also enables credential-free unit tests.
Effect on users: No live database call exists yet. Pool behavior is verified
with mocks; authenticated acquisition remains for Phase 1E.5.

### D28 — Keep process liveness separate from database readiness
Date: 26/11/2026
Decision: Preserve `/api/health` as an exact database-independent liveness
contract and add `/api/ready` for a bounded `SELECT 1` through the shared pool.
Return a generic 503 `DATABASE_UNAVAILABLE` response for acquisition, query or
timeout failure, without exposing database or driver details.
Options considered: Adding database access to the existing health route or
returning raw mysql2 errors.
Reason: Process monitoring and dependency readiness answer different questions.
Keeping them separate allows the server to report that it is running while the
database is unavailable and prevents internal connection data from leaking.
Effect on users: Operators gain a truthful readiness signal. No application
table, record or traveller/caretaker API is introduced.

### D29 — Keep live database verification explicit and separate from Jest
Date: 26/11/2026
Decision: Use `npm run test:db` for a read-only live check through the same
runtime loader, validated configuration and reusable pool as Express. Keep
`npm test` fully mocked and independent of credentials and a running MySQL
server. The live command verifies identity, encoding, approved grants, schema
state, connection reuse and shutdown while emitting only safe PASS/FAIL output.
Options considered: Contacting the developer database during every Jest run or
maintaining separate verification credentials and connection code.
Reason: Explicit integration checks are repeatable without making ordinary
tests environment-dependent or creating a second credential path. Reporting,
rather than requiring, an empty table count keeps the command useful after
Phase 2 introduces migrations.
Effect on users: Developers have one safe command for the local database
boundary. It does not create tables, records, accounts or privileges.

### D30 — Use three explicit Phase 1F checkpoints
Date: 26/11/2026
Decision: Limit Phase 1F to 1F.1 context recovery and preflight, 1F.2 native
full-stack verification, and 1F.3 final regression/documentation. Keep overall
Phase 1 In Progress until all three pass, and do not begin Phase 2 from any
Phase 1F checkpoint.
Options considered: One undifferentiated integration phase or additional
micro-checkpoints.
Reason: Three gates distinguish preparation, device evidence and final closure
without obscuring whether physical verification has actually occurred.
Effect on users: Phase 1F.1 can record a verified plan without claiming native
success; the app and Phase 1 are not marked complete prematurely.

### D31 — Gate native connectivity proof behind a debug-only frontend probe
Date: 26/11/2026
Decision: Make no Flutter change during 1F.1. Before 1F.2, require student
approval and coordination with the `feature/frontend` owner for one proposed
file, `app/tool/api_connectivity_probe.dart`. It will reuse `AppConfig` and
`ApiClient`, validate exact health/readiness success and expected readiness
failure contracts over ADB reverse, emit only safe diagnostic output, close
Dio and persist nothing. Compile-time diagnostic expectation modes cover
success, server unavailability and database unavailability. Do not add a
screen, route, package or production request solely for this checkpoint.
Options considered: Treating app launch as connectivity evidence, adding a
permanent diagnostic screen, or using host-side curl as proof of Android
network connectivity.
Reason: The current Dio object has no API method or call, so neither ordinary
app launch nor host curl proves that the physical Android process reached
Express. A separate debug entry point follows the existing secure-storage
probe pattern while minimizing merge and user-facing behavior risk.
Effect on users: At the close of 1F.1, 1F.2 was blocked only on this explicit
approval/coordination step. D32 records the later approval; Phase 3's active
Flutter worktree remained untouched.

### D32 — Limit the approved Flutter ownership exception to one probe
Date: 26/11/2026
Decision: Add only `app/tool/api_connectivity_probe.dart` on `main` for 1F.2.
Keep it debug-only, reuse the existing `AppConfig` and `ApiClient`, validate
exact success and controlled-failure contracts, close Dio and persist nothing.
Do not modify any other Flutter file or the `feature/frontend` worktree.
Options considered: Adding API methods or a permanent diagnostic screen, or
running the probe from the concurrently changing frontend worktree.
Reason: The student explicitly approved this narrow exception, and read-only
preflight confirmed there was no overlapping diagnostic file.
Effect on users: Native connectivity can be proven without changing normal app
navigation, dependencies, production behavior or Phase 3 ownership.

### D33 — Use reversible native checks and isolated dependency failures
Date: 26/11/2026
Decision: Verify backend loss by stopping only the owned Express process, and
verify database loss through a separate backend using unused port 65534 and a
short timeout. Never stop MySQL or change credentials. Apply the OEM Very large
font setting through its normal Settings UI because direct ADB setting writes
are denied, then restore the original value and normal application state.
Options considered: Stopping MySQL, editing the runtime credential file,
leaving ADB reverse/device settings active, or treating widget tests as native
evidence.
Reason: Controlled, reversible changes demonstrate real Android failure and
accessibility behavior while preserving student services and data.
Effect on users: Health/readiness failure and recovery, secure storage,
preferences, large text, semantics and navigation now have physical-device
evidence. At the close of 1F.2, Phase 1 still required the separate 1F.3
closure gate later recorded in D34.

### D34 — Close Phase 1 from committed evidence without duplicate verification
Date: 27/11/2026
Decision: Treat 1F.3 as a documentation-only completion review. Use the final
Flutter, backend, live database and physical Android evidence committed in
1F.2 instead of repeating those checks. Mark Phase 1C native verification,
Phase 1F and overall Phase 1 Completed because every acceptance boundary maps
to recorded evidence. Set Phase 2 as the next sequential phase on `main`.
Options considered: Repeating all final commands and the device walkthrough,
or leaving Phase 1 open despite complete committed evidence.
Reason: The student explicitly prohibited duplicate verification, and the
1F.2 record already contains clean final regressions, device restoration and
all deferred native results. Repetition would add no missing acceptance
evidence.
Effect on users: Phase 1 now has an auditable completion boundary. The verified
stack remains a local foundation, not a claim that application schema,
authentication, domain APIs, deployment, release signing, iOS or later target
features are complete.

### D35 — Divide Phase 2 into four approval and implementation gates
Date: 27/11/2026
Decision: Use 2.1 for schema design/approval, 2.2 for migration infrastructure
and essential schema implementation, 2.3 for seed data and the database access
layer, and 2.4 for backend foundation finalization. Keep 2.1 documentation-only
and do not commit or start 2.2 until the student accepts the proposal.
Options considered: Implementing the schema in the same checkpoint as its
design, or keeping one undifferentiated Phase 2.
Reason: Separate gates allow privacy, authorization, ownership and deletion
rules to be reviewed before they become persistent database behavior.
Effect on users: No application behavior changes in 2.1. Later implementation
has an explicit accepted contract and cannot be presented as complete early.

### D36 — Separate link requests from approved relationships
Date: 27/11/2026
Decision: Model a hashed, expiring `link_codes` record, a caretaker-initiated
`link_requests` record and a unique `traveller_caretaker_links` relationship as
three separate concepts. Only the identified traveller may approve or decline;
either linked party may unlink themselves. Support many travellers per
caretaker and many caretakers per traveller. Defer delegated/supported approval.
Options considered: Treating a valid short code as immediate access, storing a
single caretaker on the traveller, or placing request and approved-link state
in one row.
Reason: The documented privacy flow says a code grants no access. Separating
request evidence from the relationship makes pending/declined requests
non-authorizing and preserves the unique many-to-many access boundary.
Effect on users: A traveller remains in control of every new relationship, and
either participant can end their own link without deleting minimal history.

### D37 — Scope sharing consent to one journey and one approved link
Date: 27/11/2026
Decision: Keep account linking, journey-progress sharing and GPS consent
separate. Store an append-only `journey_sharing_consents` interval for each
grant scope, journey and approved link, with a uniqueness guard allowing at
most one active interval per scope. GPS is not granted by default and may be
granted/revoked only by the journey's traveller while the journey and link are
active. Automatic journey-end/unlink revocation closes the interval without
deleting its minimal audit fields.
Options considered: Global location sharing on the user preference, automatic
GPS access after linking, or one consent covering every caretaker/journey.
Reason: The student approved explicit per-journey/per-caretaker consent and the
design says sharing can be stopped. Relationship approval alone is too broad
for sensitive live location.
Effect on users: Each caretaker sees only the journey data explicitly shared
with that relationship; revocation or unlinking immediately removes access.

### D38 — Make raw journey locations ephemeral and defer their table
Date: 27/11/2026
Decision: Define `journey_locations` as an optional Phase 8 table, not an
essential Phase 2.2 table. When implemented, accept samples only during an
active/paused journey with active location consent. Delete all raw samples when
the journey ends or no authorized consent remains. Retain non-location journey
summaries and minimal consent grant/revocation fields, but no historical GPS
trail, derived path or coordinate logs.
Options considered: Retaining a configurable location-history window, storing
GPS in journey events, or creating the raw-location table before the GPS phase.
Reason: Raw location is unnecessary for the current backend foundation and has
the highest privacy cost. The approved policy requires immediate purpose-bound
deletion rather than historical tracking.
Effect on users: Later live monitoring can work during an explicitly shared
journey without building a location history after sharing ends.

### D39 — Keep the essential schema small and traveller-scoped
Date: 27/11/2026
Decision: Propose 13 essential tables covering accounts/preferences, linking,
places/routes/steps, journeys/events/consent and alerts/recipients. Enforce
traveller ownership with composite keys, use generated uniqueness guards for
pending requests, selectable route versions, active journeys and active consent
intervals, retain referenced records through inactive/retired state, and use
idempotent immutable journey events. Defer verification tokens, refresh
sessions, place requests and raw journey locations to their feature phases;
those future tables may depend on the essential core, but no essential table
depends on them.
Options considered: Creating every possible future integration table now, or a
minimal schema containing only users and journeys.
Reason: The selected model covers the documented Sarthi flows and privacy
boundaries without committing to unselected SMS/push providers or later-phase
authentication/GPS implementation details.
Effect on users: Later features have clear data ownership and history while the
first migration avoids unnecessary personal data and infrastructure.

### D40 — Use ordered, forward-only SQL migrations through mysql2
Date: 27/11/2026
Decision: Implement one versioned SQL file per approved essential table and run
the files in fixed foreign-key order through the existing mysql2 dependency.
Expose `migrate:status`, `migrate` and `migrate:verify` npm scripts; do not add a
migration package or create deferred tables.
Options considered: Installing an ORM/migration framework, one 13-table SQL
file, or creating tables from application startup.
Reason: One-table files keep the mechanism auditable and the failure boundary
small while avoiding a new dependency. Application startup must never gain
schema-changing responsibility.
Effect on users: The approved schema can be reproduced deliberately without
changing Express startup or adding feature data/APIs.

### D41 — Track file and live-schema checksums and stop on drift
Date: 27/11/2026
Decision: Record version, filename, table, SQL checksum, normalized live `SHOW
CREATE TABLE` checksum, execution time and timestamp in `_schema_migrations`.
Status/apply/verify commands reject unknown records/tables, edited applied
files, missing or untracked tables and live schema drift. Use a MySQL advisory
lock and insert a ledger row only after that table's DDL succeeds.
Options considered: Tracking only filenames, blindly using `CREATE TABLE IF NOT
EXISTS`, or continuing after a mismatch.
Reason: Silent skipping can hide partial or externally changed schemas. File and
live checksums make duplicate prevention and drift detection independently
visible.
Effect on users: A normal rerun performs no DDL; inconsistent database state
stops before later tables are applied.

### D42 — Keep migration credentials isolated and DDL recovery forward-only
Date: 27/11/2026
Decision: Parse only ignored `database/.env.admin` inside the standalone
migration runner and hard-code the target database as `sarthi`. Never import the
runner or admin file from Express. Treat MySQL DDL as implicitly committed: do
not provide or claim an atomic multi-table rollback. On failure, report actual
tables/ledger and require a separately reviewed forward recovery migration.
Options considered: Loading admin credentials through backend runtime config,
passing passwords on the command line, or attempting a transaction/down script
for the full schema.
Reason: Schema privileges must stay outside the runtime process, and MySQL DDL
cannot honestly guarantee rollback of a partially applied multi-table set.
Effect on users: Runtime compromise remains limited to DML privileges, while
migration failures have a truthful, inspectable recovery boundary.

### D43 — Seed only namespaced, non-operational development workflows
Date: 27/11/2026
Decision: Store one versioned Phase 2.3 fixture using reserved `.example`
identities, unknown plaintext password hashes, fictional places and inactive
draft routes with explicit non-live provenance. Include approved account links
and preferences, but no journey, consent, alert, coordinate or GPS record.
Require `development`, the exact migration ledger and the restricted
`sarthi_app` account. Insert in one transaction; retain exact matches and fail
on different stable-key data without update/delete behavior.
Options considered: SQL inserts with replace/upsert, a database reset script,
verified/active sample routes, known demo passwords, or production seeding.
Reason: Repeatable local workflows are useful, but demonstration data must not
overwrite user records, become login credentials or be mistaken for validated
Nepal transport or consent evidence.
Effect on users: Local development gets deterministic examples while live route
and sensitive-location claims remain impossible from the fixture.

### D44 — Centralize a thin mysql2 access layer before feature repositories
Date: 27/11/2026
Decision: Reuse the existing singleton runtime pool through helpers for
connection acquisition/release, parameterized `execute`, transaction
commit/rollback and sanitized driver errors. Reserve `src/repositories/` for
future static SQL and row mapping, keeping authorization, HTTP and workflows
outside it. Do not add feature repositories in Phase 2.3.
Options considered: Direct pool calls throughout features, an ORM/new
dependency, or prematurely implementing user/link/route business repositories.
Reason: One small boundary makes safe query and transaction behavior reusable
without selecting an ORM or implementing Phase 4–7 behavior early.
Effect on users: Future database work has a consistent safety boundary, but no
new API or application feature is implied by this checkpoint.

### D45 — Use explicit feature layers and service-owned authorization
Date: 27/11/2026
Decision: Require the dependency flow route → validation/authentication
middleware → controller → service → repository → shared database helpers.
Controllers translate HTTP only; services own workflows, authorization and
transactions; repositories contain scoped parameterized SQL and row mapping.
Use bounded keyset pagination, server-owned auth context, owner-scoped queries
and transaction-time rechecks for links, consent and mutable state. Do not add
generic base classes before a real feature needs a module.
Options considered: Controllers calling MySQL directly, repositories deciding
authorization, offset-only pagination, or adding a framework/ORM abstraction in
Phase 2.4.
Reason: Explicit narrow boundaries fit the implemented Express/mysql2 base and
prevent request fields or record IDs from becoming authority without adding
premature code or dependencies.
Effect on users: Later APIs must apply consistent ownership and privacy checks;
this decision itself adds no endpoint or application behavior.

### D46 — Close Phase 2 at the verified foundation boundary
Date: 27/11/2026
Decision: Treat the schema/migrations, restricted database access, deterministic
seed, shared query/transaction helpers, existing generic response/error evidence
and finalized architecture contract as Phase 2 acceptance. Require feature
validation, authentication and access-control tests in the Phase 4+ checkpoint
that implements each endpoint; do not claim those unimplemented tests in 2.4.
Before Phase 4, select the identifier/verification channel, password and bcrypt
policy, rate limits, JWT keys/lifetime, refresh-session approach and hashed
verification/reset-token storage.
Options considered: Keeping Phase 2 open until authentication APIs exist,
implementing those APIs early, or claiming access-control tests without feature
behavior.
Reason: The user explicitly limited 2.4 to architecture finalization and
prohibited new auth/APIs and repeated tests. Feature authorization cannot be
tested truthfully before the feature exists, while all intended Phase 2
foundation evidence is already committed.
Effect on users: Phase 2 closes without overstating product capability. Phase 4
remains a separately authorized security checkpoint with explicit prerequisites.

### D47 — Separate prototype activation from genuine contact verification
Date: 27/11/2026
Decision: Register `traveller` or `caretaker` through one endpoint with at
least one unique normalized email or canonical E.164 mobile number. Local
development accounts become active immediately through `activated_at`, while
`verified_at` remains null until a real contact-verification event. Block public
production registration until genuine email/SMS delivery exists; defer password
recovery and never accept a sample/fake OTP. Roles cannot be changed through
authentication requests.
Options considered: Treating activation as verification, requiring both
identifiers, or implementing placeholder OTP/recovery behavior.
Reason: The prototype needs a usable local flow without making a false security
claim or coupling future production delivery to the current checkpoint.
Effect on users: Local registration works immediately and accurately reports
unverified contact status; production registration remains intentionally
unavailable until verification is real.

### D48 — Use bounded bcrypt passwords and database-backed rotating sessions
Date: 27/11/2026
Decision: Require passwords of at least 15 Unicode characters and at most 72
UTF-8 bytes, allow spaces/Unicode, reject exact local compromised-list matches
and hash with bcrypt cost 12. Issue 15-minute HS256 JWTs with exact issuer,
audience and algorithm checks. Store only SHA-256 refresh-token hashes; rotate
on every use, keep a 30-day absolute family lifetime, cap active sessions at
five and revoke a family on reuse. Validate the session row on every protected
request and support current/all-session logout.
Options considered: Stateless long-lived JWTs, plaintext/reusable refresh
tokens, bcrypt truncation, permanent lockout or refresh rotation without reuse
detection.
Reason: The approved native-client model needs revocable sessions, explicit
password-byte handling and predictable local security without new
infrastructure.
Effect on users: Logout and refresh rotation immediately invalidate the linked
access token; compromised family reuse ends the whole affected family.

### D49 — Apply layered login throttling and JSON-native token handling
Date: 27/11/2026
Decision: In each rolling 15-minute window allow at most five failed attempts
per normalized identifier across IPs, ten total attempts per identifier/IP pair
and 50 total attempts per IP. Return generic failures and HTTP 429 with
`Retry-After`. The in-memory limiter is local/single-instance only. Exchange
refresh tokens in JSON, return `no-store` responses and require Flutter Secure
Storage; never log or cache tokens.
Options considered: Failure-only IP counting, cookies intended for browsers,
SharedPreferences token storage or silently claiming distributed protection.
Reason: Layered accounting covers account targeting, a single account/IP pair
and broad IP abuse while matching a native Flutter client.
Effect on users: Local login abuse is bounded without permanent lockout;
persistent shared throttling remains mandatory before public/multi-instance use.

### D50 — Recover Phase 4 DDL forward from its inspected partial state
Date: 27/11/2026
Decision: Extend the migration runner to support ordered alter migrations and
multiple recorded versions per target table. After the first migration 014 run
implicitly committed the ledger-index removal and `activated_at` column before
the legacy check constraint rejected a later update, inspect the actual state,
make 014 repeat-safe for that state, and complete 014–015 forward. A targeted
check then found `SYSTEM` at +05:30 and zero refresh rows; add migration 016 to
remove the table's local-clock default and require the service's explicit UTC
creation timestamp. Do not claim an atomic rollback. Verification now permits
existing application data and checks all 16 migrations independently of seed
verification.
Options considered: Dropping committed objects, editing the ledger manually,
claiming transaction rollback or leaving the database partially migrated.
Reason: MySQL DDL commits implicitly; truthful recovery must preserve the
observed state and safely finish the authorized change.
Effect on users: Activation and refresh sessions are now consistently migrated
with a 16-entry ledger and one UTC time basis, while the recovery history
remains explicit.

### D51 — Record Phase 4 as implemented until its verification gate passes
Date: 27/11/2026
Decision: Distinguish backend implementation from Phase 4 completion. Record
the endpoints, dependencies and applied migrations as Implemented, but do not
mark the phase Completed until automated authentication/authorization tests and
Flutter integration satisfy its acceptance criteria.
Options considered: Calling implementation alone Completed or running the
prohibited automated suites during this checkpoint.
Reason: The approved task explicitly deferred automated verification and
Flutter work, while the development plan requires test evidence for completion.
Effect on users: Project records show what exists without overstating verified
end-to-end functionality; Phase 5 remains unstarted.

### D52 — Keep profile mutation narrower than authentication identity
Date: 27/11/2026
Decision: Let authenticated users read their safe profile and update only
`display_name`. Keep email, mobile, role, account status, activation and
verification immutable in Phase 5. Expose linked users only through ID, display
name, role and relationship metadata. Update the four existing preference
fields independently with exact locale/boolean validation.
Options considered: Allowing unverified contact changes, exposing linked
contact identifiers or combining profile/preferences into unrestricted writes.
Reason: Contact changes require the genuine verification workflow deliberately
deferred from Phase 4, and a relationship should disclose only what its current
screen needs.
Effect on users: Names and accessibility/language choices can change safely
without weakening login identity or disclosing private contact data.

### D53 — Use accessible 40-bit link codes with keyed storage
Date: 27/11/2026
Decision: Replace the illustrative four-digit Figma value with
`SAR-XXXX-XXXX`, where eight cryptographically random Crockford Base32
characters provide 40 bits. Accept either case and optional hyphens/whitespace.
Store only HMAC-SHA-256 under a separate ignored 256-bit secret. Expire after
ten minutes, allow one current unused code per traveller, and consume only
after the request insert succeeds in the same transaction. A replacement does
not affect existing pending requests.
Options considered: Reusing `SAR-4827`, storing SHA-256 without a server secret,
persisting raw codes or consuming before request creation.
Reason: Short unkeyed values are cheaply enumerable after database disclosure;
the approved format remains typeable/readable while providing materially more
entropy and rollback-safe single use.
Effect on users: Codes tolerate accessible entry formatting and cannot grant
access by themselves; a failed request leaves the valid code usable.

### D54 — Preserve the complete linking and consent lifecycle
Date: 27/11/2026
Decision: Keep a consumed-code request pending until traveller approval/
decline or caretaker cancellation. Reject active/pending duplicates with
transactional locks and uniqueness. Reactivate a retained inactive link only
after a new request and fresh traveller approval. Either participant may
unlink; atomically deactivate the relationship and revoke all active progress/
location consent with `link_unlinked`, never restoring old consent on re-link.
Retain request, link and consent history.
Options considered: Expiring requests with codes, recreating/deleting link
rows, restoring consent on re-link or unlinking without consent cleanup.
Reason: The model separates discovery, approval, relationship and per-journey
sharing. Preserved audit history and fresh consent prevent an old decision from
silently granting new access.
Effect on users: Both parties can end access immediately, while every future
relationship and sharing grant requires a new explicit decision.

### D55 — Keep Phase 5 throttling local and status evidence explicit
Date: 27/11/2026
Decision: Limit local generation to five per traveller/hour and submissions to
five invalid-code failures per caretaker plus 20 total attempts per IP/15
minutes. Use in-memory counters only for the approved single-instance local
environment; require shared durable counters, trusted-proxy configuration and
monitoring before production. Record Phase 5 as Implemented until automated
verification and Flutter integration pass.
Options considered: No throttling, claiming process maps are distributed or
marking implementation alone Completed.
Reason: Local controls meet prototype development needs without overstating
deployment protection or unperformed acceptance evidence.
Effect on users: Basic local abuse is bounded, while project records clearly
identify the work required before public use and Phase 5 completion.

### D56 — Scope destination management through ownership or an active link
Date: 27/11/2026
Decision: Let travellers manage only their own saved destinations and require
caretakers to provide the traveller ID and hold the exact active relationship.
Recheck and lock that link within every caretaker mutation. Accept only a name
and optional address in Phase 6; defer coordinates and images. Search only the
authorized active destination set with bounded keyset pagination.
Options considered: Global place search, trusting a traveller ID, accepting
unverified coordinates or implementing maps prematurely.
Reason: The approved workflow is a private familiar-place list, not a public
geocoder, and caretaker access is relationship-derived rather than ID-derived.
Effect on users: Travellers and their chosen caretakers can manage familiar
places without exposing another traveller's records or implying map accuracy.

### D57 — Target each place request to one retained relationship
Date: 27/11/2026
Decision: Add the approved `place_requests` table with
`traveller_caretaker_link_id`. Only the targeted caretaker may see or fulfil a
request, and the active relationship is locked and rechecked during fulfilment.
Create the destination and terminal fulfilled state in one transaction. Cancel
pending requests on traveller action or unlink, retain their history and never
reactivate them after relinking.
Options considered: Broadcasting to all caretakers, deleting requests on
unlink, reusing a request after relink or creating a destination before the
state transition is protected.
Reason: A targeted request makes responsibility and authorization explicit;
terminal historical states prevent duplicate or stale fulfilment.
Effect on users: Only the selected trusted caretaker can act, and ending the
relationship immediately ends unresolved work without erasing the record.

### D58 — Soft-remove destinations and preserve journey navigation inputs
Date: 27/11/2026
Decision: Mark a removed destination inactive. In the same transaction,
deactivate draft route versions and retire verified versions that reference it,
but never delete destination, route or ordered-step rows required by an existing
journey. Hide removed destinations and affected versions from future discovery.
Options considered: Hard deletion, cascading route deletion or continuing to
offer a route whose endpoint is no longer active.
Reason: Current discovery must respect removal while journey history must remain
internally coherent and auditable.
Effect on users: Removed places stop appearing for new planning without making
past or in-progress journey instructions disappear.

### D59 — Keep Phase 6 route access read-only and provenance-gated
Date: 27/11/2026
Decision: Expose only active `verified` route versions with active endpoints,
an explicit authorized traveller scope and ordered bilingual steps. Return the
stored nullable estimates and existing `easiest`, `fastest` or `less_walking`
type without synthesis. Return a successful empty list when none qualify.
Defer publishing, verification and external routing/transport integration.
Options considered: Showing seeded drafts, treating inactive data as a
fallback, inventing estimates or adding an unapproved publication endpoint.
Reason: The prototype fixture is explicitly fictional and the project requires
transport information to be verified before presentation as live data.
Effect on users: The API never disguises demonstration routes as trustworthy;
clients can present an honest unavailable state.

### D60 — Record Phase 6 as implemented until verification completes
Date: 27/11/2026
Decision: Apply only migration 017 and perform non-test syntax/module-load and
essential migration checks. Record Phase 6 as Implemented, not Completed, until
automated authorization/concurrency tests and Flutter integration satisfy its
acceptance gate.
Options considered: Running prohibited automated suites or marking code-only
implementation as complete.
Reason: The checkpoint explicitly separates implementation from later
verification and frontend integration.
Effect on users: Project records distinguish available backend code from
verified end-to-end destination and route behavior.

### D61 — Establish an isolated combined baseline before API integration
Date: 28/11/2026
Decision: Merge `feature/frontend` into a new `integration/sarthi` branch and
separate worktree based on backend `main` at `2aac415`. Preserve both original
branches and worktrees. Correct only integration regressions at this checkpoint:
adapt the debug connectivity probe to the frontend API failure boundary and
scope feature-router authentication middleware to the paths those routers own.
Do not connect Flutter services to backend endpoints yet.
Options considered: Merging directly into `main`, beginning API integration in
the merge checkpoint, or accepting the analyzer and backend routing failures.
Reason: A separately verified combined baseline protects the independent work,
keeps history intact and makes later contract work reviewable. Global router
middleware incorrectly intercepted health, readiness and unknown endpoints;
the debug probe also referenced an API helper removed by the frontend branch.
Effect on users: Prototype behavior and mock services remain unchanged. The
combined code passes automated checks, but real API use and physical-device
verification remain explicit later checkpoints.

### D62 — Complete Phase 4 through an isolated authentication gate
Date: 28/11/2026
Decision: Approve A1–A4 as requested: retain the 15-character security rule;
normalize supported Nepali 96/97/98 mobile forms to +977; keep registration
followed by sign-in; and restore secure sessions only after `/me` validation,
refreshing when possible. Backend-connected mode uses real authentication and
explicit unavailable adapters for every other service. Prototype mode remains
isolated. Verify through a fixed `_test` database, revoke its temporary runtime
grant afterward, and mark Phase 4 Completed only after backend, mocked-client
and actual HTTP gates pass.
Options considered: Lowering the password rule, automatically signing in,
trusting stored account data, silently using mocks, or testing against the
development database.
Reason: This preserves the approved accessible flow without weakening the
backend security/session contract or exposing fictional data to real accounts.
Effect on users: Real accounts can register and sign in safely; unfinished
features fail honestly. Passphrase usability and physical-device behavior still
require human verification.

### D63 — Connect only truthful Phase 5/6 representations
Date: 28/11/2026
Decision: Connect profile/preferences, linking, destinations, targeted place
requests and verified-route reads only after their isolated acceptance and live
HTTP gates pass. Keep device language and text size as local settings while
also persisting supported account values. Because Phase 6 has no place-kind
column, encode exact enum names only for unnamed category cards and map custom
names to neutral artwork. Because the UI has no origin selector, use an active
saved `home` destination as route origin or show the honest empty state. Do not
derive structured bus, transfer or walking counts from free text. Keep request
fulfilment atomic in backend mode and retain the prototype's local two-step
behavior only in prototype mode.
Options considered: Inventing a kind or origin, parsing transport-summary text,
showing draft routes, silently falling back to mocks, or splitting backend
fulfilment into separate destination/request calls.
Reason: These mappings use only persisted facts, preserve the approved UI and
security boundary, and prevent demonstration data from appearing verified.
Effect on users: Real accounts can use completed Phase 5/6 features without
fictional transport claims; unsupported metrics and later-phase behavior stay
visibly unavailable.

### D64 — Simpler registration and short numeric link codes
Date: 28/11/2026
Decision: At the student's request: show the shared HELP button only after a
traveller or caretaker signs in (Listen stays); collect email and mobile number
in separate, both-required fields at registration; lower the new-password
minimum from 15 to 8 characters in Flutter and the backend and add a "Confirm
password" field; and change link codes to `SAR-` plus six random digits, still
single-use and valid for ten minutes. Sign-in keeps one email-or-mobile field.
The backend still accepts registration with only one of email or mobile.
Options considered: Keeping the 15-character passphrase rule and 8-character
Base32 codes; a number-only keyboard for code entry.
Reason: Shorter rules are easier for the app's users to type and remember. The
common-password block-list and 72-byte limit stay. Six digits give one million
codes instead of about a trillion, which stays acceptable because each code is
single-use, short-lived, needs traveller approval and is rate-limited; code
generation retries up to ten times on a rare clash. The text keyboard was kept
so the shown `SAR-` prefix can be typed; the digits alone are also accepted.
Effect on users: Easier sign-up and code sharing; no HELP button before sign-in
(general guidance is still reachable from the failed sign-in screen).

### D65 — Persist confirmed journey events and consent intervals
Date: 28/11/2026
Decision: Use approved migrations 009–011 without a redundant migration. Start
only owned verified routes; serialize traveller-confirmed changes as idempotent
events; keep one active/paused journey; restore it from the API; and authorize
caretaker progress through both an active link and active `journey_progress`
consent on every read. Caretaker history requires consent through journey end.
Practice mode stays local.
Options considered: Client-only progress, overwriting consent history, sharing
automatically from linking, adding GPS/realtime fields, or promoting prototype
route data to verified storage.
Reason: Existing constraints already model the lifecycle and audit trail.
Explicit intervals preserve revocation evidence and prevent linking from
silently granting visibility.
Effect on users: Travellers can resume and control each trip's sharing;
caretakers see only deliberately authorized progress and history. Location,
realtime monitoring and emergency behavior remain Phase 8+ work.

### D66 — Retain only the latest authorized GPS fix
Date: 29/11/2026
Decision: Store one latest coordinate per active journey, transmit it through
authenticated Socket.IO, and require an active link plus a separate active
`live_location` consent on submission, subscription, REST read and every
realtime delivery. New explicitly shared journeys grant progress and location
to their current links; historical progress-only consent is never upgraded.
Delete the fix when sharing or the journey ends, or unlinking removes the final
location consent. Keep step completion entirely Traveller-confirmed.
Options considered: retaining a coordinate trail, treating account linking or
old progress consent as GPS permission, and advancing steps by proximity.
Reason: Latest-only storage supports caretaker monitoring while minimizing
sensitive retention and preserves the approved explicit-consent boundary.
Effect on users: Travellers can stop GPS sharing at any time; authorized
caretakers see current status and staleness without receiving location history.

### D67 — Keep C06 journey and alert availability independent
Date: 29/11/2026
Decision: Load, render and retry the C06 journey snapshot and alert indicator
independently. Preserve a valid journey or no-active-journey result when alerts
are unavailable, and show a localized alert-specific failure with its own retry.
Never translate an unavailable alert service into an empty alert list.
Options considered: keeping one combined status future, hiding the alert error,
returning an empty list in backend mode, or implementing the Phase 9 API early.
Reason: Alerts remain intentionally unavailable before Phase 9, while Phase 7
journey monitoring is already implemented and must not be masked by that later
dependency. An empty list would make an unsupported capability look successful.
Effect on users: Caretakers can see truthful journey state on C06 and separately
understand and retry alert loading without a misleading no-alerts claim.

### D68 — Stabilize the replaced SDK without broad migration
Date: 29/11/2026
Decision: Accept AGP 9.1.1 with its exact Gradle 9.3.1 baseline and commit the
Flutter 3.50.1-produced transitive lockfile. Keep direct dependencies, Gradle,
application features and schema unchanged. Record the 148 Material deprecation
infos and legacy-Kotlin warnings, but defer both broad migrations to separately
reviewed work rather than suppressing or automatically rewriting the project.
Options considered: reverting the SDK-generated lockfile, keeping AGP 9.1.0,
upgrading Gradle/AGP/Kotlin and plugins further, globally ignoring analyzer
infos, or immediately applying the Material standalone-package migration.
Reason: Offline resolution, official compatibility matrices and a real debug
APK build confirm the current patch set. The alternative migrations affect most
UI imports, localization delegates and plugin build logic and exceed an
environment stabilization checkpoint.
Effect on users: Android development remains reproducible on the new SDK with
no application behavior change; future toolchain migrations remain visible.

### D69 — Isolate emulator journey data behind a guarded fixture
Date: 29/11/2026
Decision: Prepare the Phase 8.3 test journey only through an explicit
development command targeting an existing linked Traveller. Reuse one exact
active `home` without editing it; namespace every created place/route, label
the route as fictional emulator data, and expose it through the existing
verified-route contract solely so normal app flows can exercise it. Cleanup
retires the route and deactivates only marker-owned places instead of deleting
rows that a manual journey may reference.
Options considered: editing the Phase 2.3 demonstration routes, adding a
migration or permanent test account, manually inserting SQL, using genuine
transport data, or deleting fixture history on cleanup.
Reason: A repeatable manual path needs the production-shaped authorization and
journey rules, while account links, historical integrity and genuine transport
claims must remain untouched. Exact environment/database guards and provenance
make accidental use outside local development fail visibly.
Effect on users: Existing emulator accounts can test discovery, bilingual
navigation, sharing and simulated GPS without registration or relinking. The
fixture makes no claim about a real stop, road, vehicle, schedule or service.

### D70 — Normalize the canonical home name at route discovery
Date: 29/11/2026
Decision: Trim and lowercase saved-place names before Flutter compares them
with the canonical `home` origin during route discovery. Keep authenticated
Traveller scoping, endpoint parameters, response parsing and route-screen
empty/error behavior unchanged.
Options considered: renaming the existing database place, modifying the
fixture, changing backend matching, introducing a new origin-selection flow,
or treating every route failure as an empty result.
Reason: Existing place ID 7 is `Home`, while Flutter required the byte-exact
lowercase value `home` and therefore returned an empty list before requesting
the verified route. Normalization is the smallest correction and matches
case-insensitive place handling elsewhere without changing stored user data.
Effect on users: Valid routes attached to an existing home are shown despite
capitalization or surrounding whitespace; genuine absence and service errors
remain distinguishable.

### D71 — Make assistance recipient-scoped and truthfully delivered
Date: 29/11/2026
Decision: Allow HELP, lost and cannot-find-destination alerts without a journey;
keep delay and missed-stop journey-bound. Snapshot all active links as alert
recipients, deduplicate by Traveller UUID plus a 30-second same-context retry
window, and mark realtime delivery only after an authorized socket client
acknowledges the event. Grant each recipient alert-scoped contact-number access
for 24 hours only when the request carries explicit `shareContact` after the
Traveller sees the consent notice and submits; recheck the active link and
recipient on every access. The bus-delay shortcut grants none. Do not alter
journey or location consent.
Options considered: requiring a journey for every HELP request, treating an
active link as permanent contact consent, marking alerts delivered on insert,
or automatically enabling location sharing.
Reason: Assistance must work before or outside travel while delivery, contact
privacy and location permission remain separate facts. Durable recipient rows
support offline history without making a false realtime claim.
Effect on users: Linked Caretakers can receive and acknowledge real in-app
alerts and, for a limited period, open the existing dialler. Sarthi still does
not contact emergency services, guarantee a response or claim a call was
answered.

### D72 — Queue offline journey progress under the authenticated account
Date: 29/11/2026
Decision: Cache only the active verified journey and its ordered pending
operations in an app-private SQLite row keyed by account ID. Keep every event's
original UUID until the server accepts it, retry on connectivity return, and
preserve rather than overwrite local progress on an authorization or state
conflict. Store the minimum safe account profile beside the existing session in
Keystore-backed secure storage so an unexpired session can reopen its matching
offline cache; clear both on sign-out, expiry or revocation. Stop HELP and GPS
transmission offline and say that they did not reach a Caretaker.
Options considered: memory-only retries, SharedPreferences, replaying with new
UUIDs, treating a network interface as proof of delivery, showing all local
accounts, or resolving conflicts by silently replacing either side.
Reason: Navigation must survive process death and weak networks without double
progress, cross-account disclosure or false safety claims. The server remains
authoritative once ordered writes are accepted, while unresolved conflicts stay
visible for safe recovery.
Effect on users: Travellers can continue saved instructions and confirm steps
offline, then see their progress synchronize in order. They are clearly told
that live location and HELP cannot be delivered until connectivity returns.

### D73 — Keep registration validation failures distinct from downtime
Date: 30/11/2026
Decision: Match Flutter's Nepal mobile check to the backend libphonenumber
allocations instead of accepting every number beginning 96, 97 or 98. Treat a
backend `VALIDATION_ERROR` as rejected registration details with localized
guidance to edit them; reserve the unavailable message for transport, database
or service failures. Keep the approved both-required email/mobile form while
the backend continues to accept at least one identifier.
Options considered: allowing `989…` through, weakening backend validation,
displaying server messages directly, or continuing to label every 422 response
as downtime.
Reason: `9898000000` passed the old broad Flutter regex but is not a valid Nepal
mobile allocation in the backend metadata. The resulting honest 422 response
was incorrectly presented as a temporary service failure.
Effect on users: Traveller and Caretaker registration reject unsupported
prefixes before submission and distinguish fixable field errors from a genuine
service outage.

### D74 — Let the edit-name dialog own its text controller
Date: 30/11/2026
Decision: Keep the profile edit-name field and its `TextEditingController` in a
dedicated stateful dialog, and dispose the controller only when Flutter unmounts
that dialog. Continue using the same shared edit button, profile service and UI
for Traveller and Caretaker accounts.
Options considered: delaying disposal after `showDialog`, omitting disposal, or
maintaining separate edit flows for the two roles.
Reason: A dialog result completes when dismissal starts, before its text field
has necessarily left the widget tree. Disposing the controller at that point
violated the field lifecycle on both Cancel and Save and led to Flutter's
`_dependents.isEmpty` framework assertion.
Effect on users: Both roles can cancel or save a display-name edit without the
debug error screen; saving still updates the authenticated account through the
existing backend service.

### D75 — Generate pedestrian routes while keeping simulation distinct from GPS
Date: 30/11/2026
Decision: Use configurable Valhalla pedestrian routing for Walking geometry and
cards. Build Walking + Bus only from two pedestrian segments around Caretaker-
configured boarding and exit points. Persist a journey's Real GPS or Simulation
mode at start, store simulated positions separately, and let the server resolve
simulation coordinates from the confirmed route step. Resolve a Traveller-
current-location origin only after that Traveller chooses Real GPS and grants
location permission. Use the public FOSSGIS endpoint only as the development
default and require a controlled/self-hosted endpoint for production.
Options considered: browser/client-side route generation, inventing transit
stops or schedules, storing simulated fixes as live GPS, accepting arbitrary
simulation coordinates, or resolving the Traveller's location when a
Caretaker saves a place.
Reason: Server-generated and persisted route data gives both devices the same
instructions and geometry, while explicit bus points avoid false transport
claims. Immutable modes and separate storage preserve privacy, consent and the
meaning of actual GPS. Deferred current-origin resolution prevents a Caretaker
configuration action from collecting the Traveller's location.
Effect on users: Caretakers can preview configured bilingual routes, Travellers
can demonstrate navigation without movement or GPS permission, and C08 clearly
labels simulated progress rather than presenting it as a live position.

### D76 — Use authorized realtime invalidations with REST reconciliation
Date: 30/11/2026
Decision: Publish destination and journey-change signals through the existing
authenticated Socket.IO gateway after successful commits, then reload the
authoritative REST resource in Flutter. Reauthorize sessions, active links and
journey consent for delivery, resubscribe after reconnect and retain manual
retry. Derive confirmed map progress from accepted steps while rendering real
GPS and simulation as separate labelled markers. Persist a direct-map origin
explicitly instead of overloading a named saved place.
Options considered: putting full mutable destination/journey payloads in
Socket.IO, polling, treating GPS position as confirmed instruction progress,
or storing a map pin as a fictional saved place selected by the user.
Reason: One-shot screen futures caused stale dashboards, and a single route
line/location marker obscured what the Traveller had actually confirmed.
Invalidation plus REST reconciliation survives missed messages without adding
a second state authority, while explicit origin and marker types preserve
meaning, consent and simulation honesty.
Effect on users: New or changed places appear without signing in again, and
Caretakers see confirmed journey progress automatically with clear completed,
remaining, actual-GPS and simulated states.

### D77 — Isolate realtime clients and reconcile confirmed route boundaries
Date: 01/12/2026
Decision: Give journey, location and alert Socket.IO services independent
clients even though they share the root namespace; reconnect and resubscribe
each client independently, and use a ten-second REST refresh only while journey
realtime is unavailable. Treat a stored step coordinate as that card's route
boundary, map successive boundaries monotonically along route geometry, and
keep the mounted map/controller while refreshed data is loading. Preserve a
just-ended journey by reloading its authorized ID from the terminal realtime
event. Wait for the authenticated location socket handshake before subscribing
to native GPS, and serialize repeated tracking-start notifications so the
first stationary sample cannot be discarded. Configure the MySQL driver to
interpret API timestamps as UTC and convert those instants to device-local time
only at the display boundary.
Options considered: sharing one cached Socket.IO manager, relying on Check
Again, using globally nearest geometry points, moving progress from GPS fixes,
recentring after every refresh, or keeping terminal journeys on the normal
current-journey endpoint.
Reason: `socket_io_client` reused the same root manager, so disposing one of the
three services disconnected the others. C08 also rendered `currentStep - 1`
and globally nearest points, leaving early cards one boundary behind and
allowing loops to jump backwards. Replacing the FutureBuilder child remounted
the map, while mysql2's host-local DATETIME interpretation shifted timestamps.
Effect on users: Every accepted card advances confirmed progress, route shading
and Simulation position automatically. Live GPS remains separate and reports
delivery or permission failures honestly; missed realtime messages reconcile
without making Check Again a normal requirement.

### D78 — Release terminal monitoring only after ordered completion
Date: 01/12/2026
Decision: Show the exact terminal realtime journey briefly in C08, then return
to the authoritative current-journey response instead of retaining that ID.
Queue local cache dismissal behind the final arrived/ended event and permit a
new trip to replace only a terminal cache whose ordered event queue is empty.
When a new start is rejected because another server journey is active, discard
only that unaccepted start and restore the authorized server journey.
Options considered: retaining the last terminal ID indefinitely, clearing the
cache immediately on Back home, overwriting any cached journey, or hiding the
arrival update entirely.
Reason: Retaining the exact ID made a completed trip look current forever,
while immediate dismissal could remove the final event before it reached the
server and cause the next trip to conflict with the still-active server state.
Effect on users: Caretakers see the confirmed completion and then a truthful
no-active-journey state; Travellers can start the next synchronized trip without
losing pending offline progress or overwriting an active journey. Devices
already in conflict recover to the real server journey so it can be completed
or ended normally.

### D79 — Keep failed sign-in recovery focused and immediately retryable
Date: 01/12/2026
Decision: Remove the internal component-gallery entry from Welcome and remove
the unauthenticated caretaker-help action from T03 for both roles. Reset the
sign-in submission lock before opening T03 while preserving the identifier and
clearing only the rejected password.
Options considered: retaining debug-only entry points on the user-facing launch
screen, keeping general help on T03, or unlocking the form only after the error
route's pop future completes.
Reason: The gallery is no longer part of the user flow, no linked caretaker is
known before authentication, and route-pop timing could leave the retained
sign-in form disabled during a second attempt.
Effect on users: Welcome has one clear Start action. After a wrong password,
Traveller and Caretaker users can retry immediately or choose password recovery
without re-entering their email or mobile number.

### D80 — Show linked Caretaker calling only when a saved number is available
Date: 02/12/2026
Decision: Keep phone numbers out of linked-account lists, but allow an
authenticated Traveller to retrieve the nullable saved number of an actively
linked Caretaker through a dedicated endpoint. Recheck that endpoint before
opening Android's dialler. Hide call actions when no number is available and
retain the honest no-number state for stale/deep links. Keep Caretaker access
to Traveller contact details limited to the existing recipient-owned,
time-bounded assistance-alert endpoint.
Options considered: continuing to show a call action that always reports no
number in backend mode, adding the number to every link-list response, or
placing calls inside Sarthi.
Reason: The previous backend adapter returned `ContactNoNumber` unconditionally,
so a number entered during Caretaker registration could never reach the safe
dialler handoff. A narrow role- and link-checked endpoint fixes that mismatch
without broadening list responses, location sharing or journey access.
Effect on users: Travellers see Call only for callable linked Caretakers and
complete the call themselves in the phone app; Sarthi still never reports that
a call was placed or answered.

### D81 — Separate email OTP verification from reset authorization
Date: 02/12/2026
Decision: Send locale-specific password OTPs through Brevo over native HTTPS
fetch, store OTP/email/IP only as dedicated-secret HMAC digests, and exchange a
valid OTP for a hashed ten-minute single-use reset authorization. Keep request
responses conditional even when an account is absent or Brevo rejects a send;
only provider-accepted rows can verify. Apply durable account/IP/hour and
global/day limits, a 60-second resend cooldown and five OTP attempts. Revoke
all refresh sessions with the atomic password change.
Options considered: carrying the OTP to the new-password screen, storing raw
codes, revealing whether an email exists or whether a specific provider call
failed, reusing JWT/link-code secrets, and accepting the Figma sample code.
Reason: A separate authorization removes the OTP from the password submission,
supports single-use/replay protection, and keeps recovery state enforceable
across deployed instances without account enumeration or secret reuse.
Effect on users: Traveller and Caretaker accounts receive accessible English or
Nepali five-minute codes, clear cooldown/expiry/retry guidance and an honest
success screen only after the password is changed; registration verification
is unchanged.

### D82 — Enforce UTC on every database connection used by recovery
Date: 02/12/2026
Decision: Set each borrowed MySQL session to UTC before application queries,
ignore legacy recovery rows that appear materially in the future, and never
turn a future timestamp into a long resend cooldown. Show a dedicated localized
cooldown message in Flutter instead of the generic delivery-unavailable notice.
Options considered: relying on the mysql2 date-conversion option, changing the
server-wide MySQL timezone, deleting existing recovery rows, or leaving users
locked out until the incorrect timestamp elapsed.
Reason: mysql2's `timezone: 'Z'` converts values for JavaScript but does not
change MySQL's `CURRENT_TIMESTAMP` session timezone. The mixed local/UTC values
made an old request appear to be in the future and produced an invalid
multi-hour Retry-After response.
Effect on users: resend protection remains 60 seconds, old malformed timestamp
rows cannot create an hours-long lockout, and genuine cooldowns are explained
accurately without claiming that email delivery is unavailable.

### D83 — Group destination categories and keep navigation state authoritative
Date: 02/12/2026
Decision: Require a short name for every newly saved destination, show one
Traveller card per familiar category when several physical places share it,
and place the short-name choice before route choice. Merge a second configured
route into an existing same-name, same-kind, same-coordinate destination while
preserving its other route type. Render verified geometry and the accepted
GPS/simulation position on the Traveller step screen. Keep sharing non-editable
from the pre-trip overview. End a session after a rejected
request only if the rejected access token is still current.
Options considered: showing duplicate category cards, combining different
coordinates by category, replacing the first route when adding the second,
retaining an illustration during navigation, and treating every late 401 as a
current-session rejection.
Reason: Category is not a unique physical destination, different coordinates
must never be silently merged, and concurrent token refreshes can make an old
401 stale. The server-accepted location is the only truthful marker source.
Effect on users: Markets and workplaces are distinguishable without duplicate
top-level cards, Walking and Walking + Bus can coexist for one destination,
route progress is visible to the Traveller, destination changes reconcile
without another sign-in, and stale network responses no longer cause logout.

### D84 — Treat API reachability as synchronization authority
Date: 03/12/2026
Decision: Use Android connectivity changes only as retry hints. Always attempt
the journey API before declaring a backend-connected journey offline, including
when the emulator reports no external interface while ADB reverse can reach
localhost. In backend modes, fetch bounded map tiles through the configured
Sarthi API with a fixed OpenStreetMap origin, identifying user agent, timeout
and seven-day cache. Fit both journey maps to the
full verified route plus the accepted position.
Options considered: trusting `connectivity_plus`, requiring internet access on
both emulators, hiding the offline message without changing persistence,
continuing direct-only tiles, or showing only the current marker at zoom 16.
Reason: Interface availability does not prove API availability. The false
offline decision prevented journey creation, so the Caretaker correctly found
no server journey. Direct tile traffic failed for the same emulator while the
ADB-reversed backend remained reachable.
Effect on users: A reachable local or hosted backend keeps Traveller progress,
Caretaker monitoring and location sharing synchronized, and both maps show the
route over street context instead of an isolated line on a grey background.

### D85 — Require authenticated database TLS in production
Date: 03/12/2026
Decision: Keep local MySQL cleartext on loopback, but make production runtime
startup fail unless the Railway CA is supplied and verified. Apply the same CA
policy to remote migration credentials, allow CA verification when a TCP proxy
hostname cannot match the server certificate, and verify the separately
provisioned `sarthi_app` runtime grantee instead of using Railway root at run
time.
Options considered: accepting Railway root as the application account, using
encryption without certificate validation, or relying on the public TCP proxy
without MySQL TLS.
Reason: Render and Railway do not share a private network. The database path
therefore crosses a public TCP endpoint and needs a restricted account plus
authenticated transport; local-only account assumptions otherwise block or
weaken deployment.
Effect on users: Hosted account, journey, GPS and recovery data cannot be sent
over an unauthenticated database connection. A missing CA stops deployment
instead of silently reducing protection.
