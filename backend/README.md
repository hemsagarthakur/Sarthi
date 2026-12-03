# Sarthi backend

This directory contains the local Node.js and Express.js REST foundation for
Sarthi's traveller and caregiver application. Phase 1D provides a runnable
localhost server and automated tests; Phase 1E adds restricted MySQL
connectivity and separate readiness reporting. Phase 2.2 adds the approved
application tables and a separate administrative migration command. Phase 2.3
adds development-only demonstration seeds and a reusable data-access boundary.
Phase 4 adds the completed authentication and registration backend.
Phase 5 adds authenticated self-profile/preferences and traveller–caretaker
linking APIs, now verified and connected to Flutter backend mode.
Phase 6 adds authenticated destination management, targeted place requests
and read-only discovery of approved active route versions, now verified and
connected to Flutter backend mode.
Phase 7 adds transactional journey progress, ordered bilingual instructions,
per-journey sharing consent and authorized history, connected to Flutter.
Phase 8 adds authenticated Socket.IO location tracking with explicit consent.
Phase 9 adds persisted assistance alerts, recipient-scoped realtime delivery,
acknowledgement/history and time-limited contact access, connected to Flutter.

Phase 2.4 finalized the required feature layering and API conventions in
[ARCHITECTURE.md](ARCHITECTURE.md). That contract covers routes, validators,
controllers, services, repositories, responses, errors, ownership, pagination,
transactions, privacy and Phase 4 authentication prerequisites. It documents
the conventions followed by the implemented authentication, linking and
destination/route, journey, location and alert features. Offline behavior and
external notification delivery remain future work. See
[ALERT_API.md](ALERT_API.md) for the Phase 9 contract.

## Requirements and conventions

- Verified locally: Node.js v24.13.0 and npm 11.6.2 on macOS ARM64.
- Use CommonJS (`require` and `module.exports`) consistently. `package.json`
  explicitly sets `"type": "commonjs"`.
- The entry point is `src/server.js`; `src/app.js` exports the Express app
  without listening so Supertest can import it independently.
- The default development server binds to `127.0.0.1:3000`; use a validated
  `HOST` and `PORT` override when appropriate.
- Keep credentials out of Git. `.env.example` documents variable names without
  real values; local `.env` files are ignored.

## Structure

| Directory | Planned responsibility |
|---|---|
| `src/config/` | Validated environment and service configuration |
| `src/controllers/` | HTTP request handling |
| `src/routes/` | Express route definitions |
| `src/middleware/` | Cross-cutting request and security checks |
| `src/services/` | Application operations and integrations |
| `src/models/` | Domain and data models |
| `src/validators/` | Input validation |
| `src/utils/` | Small shared helpers |
| `src/database/` | Parameterized queries, connection lifecycle, transactions and safe database errors |
| `src/repositories/` | Documented boundary for future feature-specific persistence |
| `scripts/migrate-database.js` | Isolated status/apply/verify runner for versioned SQL migrations |
| `scripts/seed-database.js` | Development-only apply/verify runner using the restricted runtime pool |
| `tests/unit/` | Isolated module tests |
| `tests/integration/` | API integration tests |

New backend features must follow [ARCHITECTURE.md](ARCHITECTURE.md). In short,
routes compose middleware, validators own request shape, controllers translate
HTTP, services enforce workflows/authorization and own transactions, and
repositories contain only scoped parameterized persistence.

Intentionally empty directories contain `.gitkeep` files so Git can track
the structure.

## Setup and running

Copy `.env.example` to `.env` for local work if `.env` does not already exist.
The local file is ignored by Git and resolved from the backend module path, so
loading does not depend on the terminal's working directory. External process
variables take precedence over values loaded by dotenv. Supported values:

| Variable | Local default | Rule |
|---|---|---|
| `NODE_ENV` | `development` | `development`, `test` or `production` |
| `HOST` | `127.0.0.1` | Local development must bind to loopback; production must specify a host |
| `PORT` | `3000` | Integer 1–65535; production must specify a port |
| `CORS_ORIGINS` | empty | Comma-separated exact browser origins; HTTPS only in production |
| `DB_HOST` | `127.0.0.1` | Non-empty database host without whitespace or path separators |
| `DB_PORT` | `3306` | Integer 1–65535 |
| `DB_NAME` | `sarthi` | Letters, digits and underscores only |
| `DB_USER` | none | Required exact restricted runtime user: `sarthi_app` |
| `DB_PASSWORD` | none | Required; no default and never tracked |
| `DB_CONNECTION_LIMIT` | `10` | Integer 1–100 |
| `DB_CONNECT_TIMEOUT` | `10000` | Milliseconds, integer 1–120000 |
| `DB_SSL_MODE` | `disabled` | Production requires `verify_ca` or `verify_identity` |
| `DB_SSL_CA_BASE64` | empty | Base64 PEM CA; required for verified database TLS |
| `JWT_ACCESS_SECRET` | none | Required for auth; base64url text decoding to at least 32 random bytes |
| `LINK_CODE_HMAC_SECRET` | none | Required for linking; separate base64url secret decoding to at least 32 random bytes |

For example, `CORS_ORIGINS=http://localhost:4200` permits that browser
origin during local development. An empty list grants no browser origin.
Native Android, curl and other clients without an `Origin` header still work;
this preserves future `adb reverse` localhost development. CORS is a browser
access policy, not authentication or authorization. Helmet sets HTTP security
headers, but does not add authentication, authorization or HTTPS transport.
The app also omits `X-Powered-By` and limits JSON bodies to 100 KB.

Verify headers and an allowed preflight with:

```bash
curl -i http://localhost:3000/api/health
curl -i -H 'Origin: http://localhost:4200' http://localhost:3000/api/health
curl -i -X OPTIONS -H 'Origin: http://localhost:4200' \
  -H 'Access-Control-Request-Method: GET' http://localhost:3000/api/health
```

Set `CORS_ORIGINS=http://localhost:4200` in the ignored `.env` before the
allowed-origin checks. Confirm `Content-Security-Policy` is present,
`X-Powered-By` is absent, and only the approved origin receives
`Access-Control-Allow-Origin`. An unapproved origin should receive no such
header. Invalid environment settings stop startup with a clear error.

The production dependencies are Express 5.3.0, dotenv 18.0.10, cors 2.8.6,
Helmet 8.3.0, mysql2 3.24.6, bcrypt 6.0.0, jsonwebtoken 9.0.3 and
libphonenumber-js 1.13.17. Development dependencies are nodemon 3.1.11, Jest
29.7.0 and supertest 7.3.2. The three authentication dependencies plus Jest
and nodemon are pinned to exact versions; use `npm ci`
with the tracked `package-lock.json` when a
reproducible install is needed. Jest and nodemon are held below newer releases
because the newer dependency graph produced 19 moderate audit findings; the
reviewed lockfile currently reports zero. Narrow npm overrides keep `ws` and
`cross-spawn` on patched releases without a broad Jest/Socket.IO upgrade.
Jest's transitive `glob@7` and
`inflight` still emit deprecation warnings; recheck this choice at a later
dependency review.

Run from `backend/`:

```bash
npm start
# In another terminal:
curl -i http://localhost:3000/api/health
# Stop the server with Ctrl+C in its terminal.
```

For automatic restarts during local development, use `npm run dev` instead
of `npm start`; stop it with Ctrl+C. The health route returns HTTP 200,
`Content-Type: application/json`, and
`{"success":true,"message":"Sarthi API is running","status":"healthy"}`.
It indicates only that the API process responds. It does not check MySQL or
other services.

Database readiness is separate:

```bash
curl -i http://localhost:3000/api/ready
```

A successful database check returns HTTP 200 and
`{"success":true,"message":"Sarthi API is ready","status":"ready"}`.
Connection, query or timeout failure returns HTTP 503 and
`{"success":false,"message":"Database unavailable","code":"DATABASE_UNAVAILABLE"}`.
Responses never include host, password, connection strings, driver details or
stack traces. A readiness failure does not change the liveness response.

## Database migrations

Run migration commands from `backend/`. They use the existing mysql2 and
dotenv dependencies, but they do not import Express configuration or the
runtime pool. The runner parses only the ignored `database/.env.admin`, ignores
similarly named process variables and always targets the existing `sarthi`
database. Express continues to load only the restricted `backend/.env`.

```bash
npm run migrate:status
npm run migrate
npm run migrate:verify
```

Remote migrations may set `DB_ADMIN_SSL_MODE=verify_ca` or
`verify_identity`, `DB_ADMIN_SSL_CA_BASE64`, `DB_RUNTIME_USER` and
`DB_RUNTIME_HOST` in the ignored `database/.env.admin`. The Railway deployment
uses a separate `sarthi_app` account with DML-only grants; Express must never
run with the administrative migration credential. Production runtime startup
also refuses database TLS that does not validate a supplied CA.

`migrate:status` is read-only and stops on unknown tables, unknown/duplicate
migration records, checksum changes, missing tracked tables, untracked partial
tables or live schema drift. `migrate` acquires a MySQL advisory lock, creates
the `_schema_migrations` ledger when the database is empty, and applies the 20
ordered files in `database/migrations/`. Re-running it skips all recorded
versions. The runner now supports ordered `ALTER TABLE` migrations and more
than one migration per target table. `migrate:verify` requires all 26 versions,
verifies file and current live-schema checksums, inspects structural counts and
checks that `sarthi_app@127.0.0.1` still has only DML privileges. Existing
application data is permitted; use `seed:verify` separately for the expected
development fixture.

MySQL DDL causes implicit commits, so the complete migration set is not an
atomic transaction and there is no automatic down/rollback command. If a
migration fails, preserve the reported state and inspect it before recovery.
Migration 014 was deliberately made repeat-safe after its first execution
committed the ledger-index and column changes before a later statement failed;
the reviewed forward recovery then completed migrations 014 and 015. Migration
016 removes the session-clock default so the service must explicitly insert a
UTC `created_at`, avoiding local/UTC constraint conflicts.

## Development seed data

Run the Phase 2.3 fixture from `backend/` after the approved migrations:

```bash
npm run seed
npm run seed:verify
```

Both commands load only ignored `backend/.env` and therefore must authenticate
as `sarthi_app` against `sarthi`. They refuse non-development environments and
require the exact 26-file migration ledger. `seed` inserts the fixture in one
transaction; `seed:verify` performs the same stable-key and field checks without
inserting. A normal rerun reports 47 existing and zero inserted records.

The fixture is stored at `database/seeds/001_demo_workflows.json`. Its four
users use reserved `.example` addresses, and its unknown plaintext password
hashes are not usable shared credentials. Its four routes are inactive drafts
whose provenance explicitly says they are fictional and not verified live
transport information. No journey, consent, alert or GPS location data is
seeded. The runner never updates, deletes or resets existing data; a matching
stable key with different fields fails and rolls the transaction back.

## Controlled emulator journey fixture

Phase 8.3 provides a separate, development-only route for manual two-emulator
journey and GPS checks. It targets an existing linked Traveller rather than
creating accounts or changing relationships:

```bash
npm run fixture:journey -- setup --traveller-id <traveller-id>
npm run fixture:journey -- verify --traveller-id <traveller-id>
npm run fixture:journey -- cleanup --traveller-id <traveller-id>
```

The command is restricted to `NODE_ENV=development`, database `sarthi`, and
the `sarthi_app` account. The fixture is visibly fictional, setup and cleanup
are repeat-safe, and API verification removes its temporary journey and auth
sessions. Full safety rules, route details, emulator coordinates and the
manual sequence are in
[`../docs/integration/PHASE_8_3_MANUAL_TEST_ROUTE.md`](../docs/integration/PHASE_8_3_MANUAL_TEST_ROUTE.md).

## Database access boundary

`src/database/index.js` exports `executeQuery`, `withDatabaseConnection`,
`withTransaction` and `DatabaseAccessError`. Query values must be passed as an
array to mysql2's `execute` API, never interpolated into SQL. Connections
acquired through the existing singleton pool are always released.
`withTransaction` starts one transaction, commits only after the callback
returns and attempts rollback on every failure. Driver details are translated
to stable, non-sensitive database errors; caller validation and domain errors
remain distinguishable.

Repositories belong in `src/repositories/` and may contain static SQL
and row mapping only. HTTP behavior, authorization and business workflows stay
outside repositories. `auth.repository.js` is the first feature repository and
uses only parameterized statements through the shared transaction boundary.

## Authentication API

The Phase 4 API is implemented under `/api/auth`. It supports unified
traveller/caretaker registration, email or E.164-mobile login, 15-minute HS256
access tokens, rotating 30-day refresh sessions, current/all-session logout and
`GET /me`. See [AUTH_API.md](AUTH_API.md) for exact request/response bodies,
status codes, error codes and authentication requirements.

Generate a local secret without printing it into source control, place it only
in ignored `backend/.env`, and never reuse the example placeholder:

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('base64url'))"
```

Registration immediately issues access and refresh tokens in development.
Production registration is blocked until genuine contact verification exists;
password recovery and delivery are deferred. Refresh tokens travel in JSON and
only their SHA-256 hashes are stored. Protected requests validate both the JWT
and its active database session. Authentication responses are marked
`no-store`, and tokens must never be logged. Flutter integration must use
Flutter Secure Storage for both tokens.

The login limiter allows five failures per normalized identifier, ten total
attempts per identifier/IP pair and 50 total attempts per IP in each rolling
15-minute window. It is intentionally in-memory and requires replacement with
a persistent shared limiter before multi-instance or public deployment.

Secret rotation requires changing `JWT_ACCESS_SECRET` and revoking every
active row in `auth_refresh_sessions`; existing access tokens then fail
signature validation and existing refresh tokens fail session validation.
Phase 4 is Completed as of 28/11/2026. The dedicated isolated-database gate is
`npm run test:auth:setup`, `npm run test:auth`, then
`npm run test:auth:revoke`; it passes 17 endpoint acceptance tests. The final
command removes the temporary test-schema grant from the normal restricted
runtime account without deleting the isolated evidence database.

Independent student verification may use the following sequence after placing
valid restricted database credentials and the generated JWT secret in ignored
`backend/.env`. Use disposable local credentials and do not paste returned
tokens into chat, source files, screenshots or shared shell history:

```bash
npm run migrate:status
npm start

# In a separate terminal, use the bodies from AUTH_API.md:
curl -i -X POST http://127.0.0.1:3000/api/auth/register \
  -H 'Content-Type: application/json' --data @/path/to/private-register.json
curl -i -X POST http://127.0.0.1:3000/api/auth/login \
  -H 'Content-Type: application/json' --data @/path/to/private-login.json
curl -i -X POST http://127.0.0.1:3000/api/auth/refresh \
  -H 'Content-Type: application/json' --data @/path/to/private-refresh.json
curl -i http://127.0.0.1:3000/api/auth/me \
  -H 'Authorization: Bearer <access-token>'
curl -i -X POST http://127.0.0.1:3000/api/auth/logout \
  -H 'Authorization: Bearer <access-token>'
```

Independently confirm: registration returns 201 and unverified user metadata;
login/refresh return 200 and rotated tokens; the old refresh token returns 401
and revokes that family; `/me` works only while its referenced session remains
active; logout makes its access token fail; duplicate identifiers return 409;
the 6th account-wide failure and 11th identifier/IP or 51st IP attempt return
429 with `Retry-After`. Also verify responses have `Cache-Control: no-store`
and contain no password/session hashes. Running these checks creates local test
records and is intentionally left to the separate verification checkpoint.

## Profile and account-linking API

Phase 5 implements `/api/profile`, `/api/profile/preferences` and `/api/links`
endpoints using the existing authentication/session middleware. See
[PROFILE_LINKING_API.md](PROFILE_LINKING_API.md) for every request, response,
status, error, role and Flutter integration rule.

Only the account's display name is mutable; email, mobile, role and verification
remain authentication fields. Preferences support English/Nepali, large text,
audio guidance and the SMS preference flag. Linked-account responses expose
only minimal IDs/names/roles.

Traveller codes use `SAR-XXXX-XXXX`, eight random Crockford Base32 characters,
a ten-minute lifetime and an HMAC-SHA-256 database digest under the separate
ignored `LINK_CODE_HMAC_SECRET`. Input accepts either letter case and optional
hyphens/whitespace. Request insertion and code consumption share one
transaction. Approval/reactivation requires a fresh traveller decision;
unlinking and active consent revocation share another transaction. Historical
requests, links and consent intervals are retained, and linking never grants
journey or location sharing.

Generation is limited to five attempts per traveller per hour. Submission is
limited to five invalid-code failures per caretaker and 20 total attempts per
IP per 15 minutes. These maps are local-process controls only; shared durable
counters, trusted-proxy configuration and monitoring are production
prerequisites.

For independent verification, first create disposable traveller/caretaker
accounts using [AUTH_API.md](AUTH_API.md), keep their access tokens private and
start the server. Use private JSON files for mutable values and codes so secrets
do not enter shared history:

```bash
curl -i http://127.0.0.1:3000/api/profile \
  -H 'Authorization: Bearer <traveller-access-token>'
curl -i -X PATCH http://127.0.0.1:3000/api/profile/preferences \
  -H 'Authorization: Bearer <traveller-access-token>' \
  -H 'Content-Type: application/json' --data @/path/to/private-preferences.json
curl -i -X POST http://127.0.0.1:3000/api/links/codes \
  -H 'Authorization: Bearer <traveller-access-token>' \
  -H 'Content-Type: application/json' --data '{}'
curl -i -X POST http://127.0.0.1:3000/api/links/requests \
  -H 'Authorization: Bearer <caretaker-access-token>' \
  -H 'Content-Type: application/json' --data @/path/to/private-link-code.json
curl -i 'http://127.0.0.1:3000/api/links/requests/pending?limit=20' \
  -H 'Authorization: Bearer <traveller-access-token>'
curl -i -X POST http://127.0.0.1:3000/api/links/requests/<request-id>/approve \
  -H 'Authorization: Bearer <traveller-access-token>' \
  -H 'Content-Type: application/json' --data '{}'
curl -i http://127.0.0.1:3000/api/links \
  -H 'Authorization: Bearer <caretaker-access-token>'
curl -i -X POST http://127.0.0.1:3000/api/links/<link-id>/unlink \
  -H 'Authorization: Bearer <caretaker-access-token>' \
  -H 'Content-Type: application/json' --data '{}'
```

Independently verify lowercase/space-normalized code entry, ten-minute expiry,
single-use rollback, duplicate/pending rejection, role and ownership denial,
fresh approval after unlink, non-restoration of revoked consent, keyset cursors,
rate-limit `Retry-After`, minimal counterpart fields and `no-store` responses.
These commands create or update local development records and were not run in
this implementation checkpoint.

## Destinations and transport routes API

Phase 6 implements authenticated endpoints under `/api/destinations`,
`/api/destination-requests` and `/api/routes`. The complete request/response,
role, pagination and error contract is in
[DESTINATION_ROUTE_API.md](DESTINATION_ROUTE_API.md).

Travellers manage only their own active saved destinations. A caretaker must
name a traveller and hold that exact active relationship; mutation transactions
lock and recheck the relationship. Removal is soft: it retires or deactivates
discoverable route versions while preserving destination, route and ordered
step rows needed by existing journey history.

A traveller may send a place request to one specific active relationship.
Only that caretaker can list or fulfil it. Fulfilment rechecks the relationship,
creates the destination and transitions the request once in a single
transaction. Unlinking cancels unresolved requests for that relationship while
retaining their history; relinking never reopens them.

Route endpoints are intentionally read-only. They return only active,
`verified` versions whose origin and destination are active and whose explicit
traveller scope is authorized. Draft, inactive and retired versions are never
returned. The existing fictional seed routes remain inactive drafts, so a
local route-options request normally returns a valid empty list. The server
does not synthesize travel times, schedules, availability, coordinates or
transport claims.

Independent verification can be performed with disposable Phase 4 accounts
and a Phase 5 active link. Keep tokens and identifiers in private local files:

```bash
npm run migrate:status
npm start

curl -i -X POST http://127.0.0.1:3000/api/destinations \
  -H 'Authorization: Bearer <traveller-access-token>' \
  -H 'Content-Type: application/json' --data @/path/to/private-destination.json
curl -i 'http://127.0.0.1:3000/api/destinations/search?q=library&limit=20' \
  -H 'Authorization: Bearer <traveller-access-token>'
curl -i -X POST http://127.0.0.1:3000/api/destination-requests \
  -H 'Authorization: Bearer <traveller-access-token>' \
  -H 'Content-Type: application/json' --data @/path/to/private-place-request.json
curl -i -X POST \
  http://127.0.0.1:3000/api/destination-requests/<request-id>/fulfill \
  -H 'Authorization: Bearer <targeted-caretaker-access-token>' \
  -H 'Content-Type: application/json' --data @/path/to/private-destination.json
curl -i \
  'http://127.0.0.1:3000/api/routes?originPlaceId=<id>&destinationPlaceId=<id>' \
  -H 'Authorization: Bearer <traveller-access-token>'
```

Also verify that another caretaker cannot see or fulfil the request, a
cancelled request cannot be fulfilled, unlinking cancels pending requests,
relinking does not reactivate them, destination removal hides affected routes
without deleting their steps, and the route list is empty rather than
fabricated when no verified version exists.

Phase 5 and 6 are Completed as of 28/11/2026. Their isolated acceptance gate
passes 10 tests and is run only against the fixed `_test` schema:

```bash
npm run test:auth:setup
npm run test:features
npm run test:auth:revoke
```

The setup applies all tracked migrations; the final command removes the
temporary test-schema grant from `sarthi_app`. The Flutter live-HTTP workflow
is recorded in `docs/integration/FEATURE_INTEGRATION_VERIFICATION.md`.

## Journey API

Phase 7 implements `/api/journeys` lifecycle, current-progress, consent and
history endpoints. The state machine, authorization rules and payloads are in
[JOURNEY_API.md](JOURNEY_API.md). Its isolated gate uses only a fictional
verified route fixture:

```bash
npm run test:auth:setup
npm run test:journeys
npm run test:auth:revoke
```

The Flutter actual-HTTP gate is `app/test/journey_live_integration_test.dart`.
No Phase 7 fixture is inserted into the development database.

## Safety assistance and alert API

Phase 9 implements `/api/alerts` creation/history, recipient acknowledgement,
alert-scoped contact retrieval and authenticated Socket.IO delivery. The five
types, standalone journey rules, idempotency, authorization, delivery evidence
and privacy boundaries are in [ALERT_API.md](ALERT_API.md). Its isolated gate is:

```bash
npm run test:auth:setup
npm run test:alerts
npm run test:auth:revoke
```

The actual Flutter REST/Socket.IO gate is
`app/test/alerts_live_integration_test.dart`. It uses isolated accounts in the
test schema and never changes development accounts, routes or location consent.

## API response and error convention

Successful responses use `{ "success": true, "message": "..." }` plus only
route-specific fields. The health response keeps its existing `status` field
and exact JSON contract. Errors use
`{ "success": false, "message": "...", "code": "STABLE_CODE" }`.
Foundation errors include 400 `INVALID_JSON`, 404 `NOT_FOUND`, 413
`PAYLOAD_TOO_LARGE`, and 500 `INTERNAL_SERVER_ERROR`. Authentication-specific
statuses and stable codes are defined in [AUTH_API.md](AUTH_API.md); profile and
linking codes are defined in [PROFILE_LINKING_API.md](PROFILE_LINKING_API.md);
destination and route codes are defined in
[DESTINATION_ROUTE_API.md](DESTINATION_ROUTE_API.md), and journey codes and
transitions are defined in [JOURNEY_API.md](JOURNEY_API.md); assistance alert
contracts are defined in [ALERT_API.md](ALERT_API.md). Handlers can
throw `AppError(statusCode, safeMessage, code)` for expected errors; invalid
arguments normalize to a generic 500. Unexpected exceptions never send their
message or stack to the client. The server logs only a generic marker for
unexpected errors, without request content.

Middleware runs in this order: Helmet/CORS, 100 KB JSON parser, API routes,
not-found handler, error handler. Express 5 forwards rejected asynchronous
handlers to the error middleware. If headers were already sent, handling is
delegated to Express rather than attempting a second response.

After starting `npm start` in `backend/`, check the current responses with:

```bash
curl -i http://127.0.0.1:3000/api/health
curl -i http://127.0.0.1:3000/api/missing
curl -i -X POST -H 'Content-Type: application/json' --data '{bad' http://127.0.0.1:3000/api/health
head -c 110000 /dev/zero | tr '\0' a | curl -i -X POST -H 'Content-Type: application/json' --data-binary @- http://127.0.0.1:3000/api/health
```

Use a different configured `PORT` if 3000 is occupied. The 500 case is
covered with an isolated in-memory harness; there is no public route that
intentionally fails.

## Tests and verification

Run `npm test` for the credential-free Jest suites and `npm run test:coverage`
for the coverage report. `npm run test:watch` is available for interactive development.
Tests use Supertest without a persistent listener, mock dotenv loading and
environment configuration, and do not read or write the developer's `.env`.
On 26/11/2026, 73 tests passed in 9 suites. Coverage excluding the separate
listener and live verification script: 98.32% statements, 93.85% branches,
100% functions and 99.4% lines. Both `npm audit` and `npm audit --omit=dev`
found 0 vulnerabilities. Current reviewed dependency versions remain pinned.

Inspect package metadata with `npm pkg get name version private type main`
and resolved packages with `npm ls --depth=0`.

## MySQL driver boundary

Phase 1E.3 installs `mysql2` as the CommonJS-compatible production driver.
Both `require('mysql2')` and `require('mysql2/promise')` load on Node 24.13.0,
and the promise entry point provides `createPool`. This checkpoint does not
create a pool, load a password, connect to MySQL or execute SQL. Configuration
and pool construction were implemented in Phase 1E.4; live MySQL 9.5
connectivity was then verified in Phase 1E.5.

Verify only the installed interfaces with:

```bash
npm ls mysql2
node -e "require('mysql2'); console.log('mysql2: PASS')"
node -e "const mysql = require('mysql2/promise'); console.log(typeof mysql.createPool === 'function' ? 'MySQL Promise pool: PASS' : 'FAIL')"
```

## Database configuration and pool

`src/config/database.js` validates runtime database variables only when the
pool is requested. `src/config/database-pool.js` creates one promise pool,
reuses it, acquires and releases connections through `withConnection`, and
provides `closePool` for controlled shutdown. It sets `utf8mb4`, waits for
available connections and uses the configured limit and timeout. Pool errors
are sanitized and never log configuration or credentials.

Importing `src/app.js` does not import the pool, require database credentials
or contact MySQL. The liveness health route therefore remains available when
the database is unconfigured. Actual restricted credentials belong only in
ignored `backend/.env`; the Express process never loads
`database/.env.admin`. Phase 1E.5 verified live acquisition and shutdown.

## Live database verification

Phase 1E.5 verified the rotated restricted runtime credential through the
existing pool without printing it. Read-only checks confirmed MySQL 9.5.0,
database `sarthi`, authenticated account `sarthi_app@127.0.0.1`, `SELECT 1`,
an empty table list, sequential reuse, release and clean shutdown.

`src/services/database-readiness.service.js` performs a bounded `SELECT 1`.
It bounds connection acquisition, applies the remaining deadline to the query,
releases acquired connections and translates all internal failures to a safe
503 application error. Ordinary Jest tests inject mocked pools and require no
MySQL process or credential.

For local verification after privately configuring `backend/.env`:

```bash
npm run test:db
npm start
curl -i http://127.0.0.1:3000/api/health
curl -i http://127.0.0.1:3000/api/ready
```

`npm test` is the normal deterministic suite: it uses mocks and requires no
credential or MySQL server. `npm run test:db` is an explicit live integration
check: it uses the ignored local runtime configuration and must authenticate as
`sarthi_app`. It checks the active database/account, server version, schema
encoding, exact restricted grants, schema table count, connection release and
reuse, and pool shutdown. It prints only safe PASS/FAIL results and exits
non-zero on failure. A non-zero table count is reported rather than rejected
so the command remains useful after Phase 2.2 added application tables.

Do not place credentials in commands or commit the local environment file.
