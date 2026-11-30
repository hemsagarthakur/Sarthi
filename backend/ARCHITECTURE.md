# Backend architecture and API conventions

Status: **Phase 2 foundation finalized; Phase 4 authentication, Phase 5
profiles/linking, Phase 6 destinations/routes and Phase 7 journeys implemented**

This document defines the required boundary for Sarthi backend features. It
describes how code fits the existing Express, mysql2 and MySQL foundation; the
implemented contracts are documented separately in the feature API files.

## Layering

Feature code follows this one-way dependency flow:

```text
route -> validation/authentication middleware -> controller -> service
      -> repository -> src/database -> restricted MySQL account
```

| Layer | Responsibility | Must not do |
|---|---|---|
| Routes | Declare URL, HTTP method and ordered middleware; call one controller. | Contain SQL, business rules or response shaping. |
| Validators | Validate and normalize path, query and body input into a known shape. | Query MySQL, authorize ownership or silently discard unknown fields. |
| Controllers | Read validated input and authenticated context, call a service and send the standardized response. | Contain SQL, transactions or domain authorization rules. |
| Services | Enforce roles, ownership, consent and workflow rules; coordinate repositories and own transaction boundaries. | Depend on Express request/response objects or expose database errors. |
| Repositories | Execute static parameterized SQL and map rows for one cohesive data area. | Decide HTTP behavior, trust unscoped IDs, create pools or contain feature policy. |
| Database helpers | Acquire/release pooled connections, execute parameterized statements, manage commit/rollback and sanitize driver failures. | Implement feature behavior or return credentials/driver details. |

Cross-feature operations belong in a service, not a larger generic repository.
No abstract base controller, service or repository is required. Add a module only
when a feature needs it.

## Request validation

- Validate path, query and body separately before the controller runs. Reject
  unknown body fields rather than accepting data the endpoint does not own.
- Use field allowlists, explicit enum sets, length/range limits and exact types.
  Do not rely on MySQL coercion as request validation.
- Keep `BIGINT UNSIGNED` identifiers as canonical positive decimal strings at
  the JavaScript boundary; do not convert them to an unsafe `Number`.
- Normalize only where the API contract defines a canonical form. Passwords,
  tokens and one-time codes are opaque and must never be silently trimmed or
  case-changed.
- The server owns role, account status, ownership IDs, timestamps, verification
  state and audit fields. Do not silently ignore client attempts to set them;
  reject those requests.
- Validation errors use one stable public code and calm, non-sensitive wording.
  Field details may identify invalid fields but must never echo passwords,
  tokens, location data or other private values.

A feature may select a validation library in its approved phase only if the
dependency is justified. Until then, small explicit validators are preferred.

## Responses and errors

Use the existing helpers in `src/utils/api-response.js`:

```json
{ "success": true, "message": "...", "featureField": "..." }
```

```json
{ "success": false, "message": "...", "code": "STABLE_ERROR_CODE" }
```

Feature payload keys must not replace the reserved `success`, `message` or
`code` fields. Use `AppError` only for expected, safe operational failures.
Unexpected errors remain the generic `INTERNAL_SERVER_ERROR`; driver messages,
SQL, stack traces and request content never enter an API response or normal log.

Use status codes consistently: 200/201 for success, 400 for malformed input,
401 for missing/invalid authentication, 403 when policy permits acknowledging
the resource but the authenticated user lacks the operation, 404 for missing
resources or when concealment prevents cross-owner enumeration, 409 for state or
uniqueness conflicts, 422 for validly formed but unacceptable field values,
429 for an enforced rate limit and 503 for unavailable dependencies.

Repositories surface sanitized `DatabaseAccessError` values. Services translate
known constraint/state outcomes into a safe domain `AppError`; unknown database
failures continue to the generic 500 handler. A client-facing message must not
depend on parsing a raw MySQL error string.

## Queries and transactions

- Use `executeQuery(sql, parameters)` for every value-bearing statement. Never
  construct SQL by interpolating request values, identifiers, sort directions
  or cursor contents.
- Any dynamic column/order choice must be selected from a server-owned allowlist
  that maps to static SQL fragments.
- Select only required columns. Avoid `SELECT *`, especially for users, consent,
  alerts and any future location table.
- A service owns each transaction and calls `withTransaction`. Pass the supplied
  connection to every participating repository query so all statements share
  the same transaction.
- Recheck role, ownership, active link, consent and current state inside the
  mutation transaction. A check performed before the transaction is not enough.
- Keep transactions short. Do not call delivery providers, maps or other remote
  services while locks are held. Report external delivery only after commit and
  only from evidence actually returned by that provider.
- Preserve idempotency for retryable mutations using the schema's unique keys or
  an explicitly designed key. Do not hide conflicts with replace/upsert logic.

## Authentication and authorization boundary

Authentication middleware validates the credential and creates a
server-owned context containing at least the authenticated user ID and role.
Controllers may pass that context to services; they must never build it from
request body fields. Services must also confirm that the account remains active.

Authorization is feature-specific and deny-by-default:

- travellers may act only on traveller-owned records;
- caretaker access requires the exact active traveller/caretaker link;
- journey progress additionally requires active journey-progress consent;
- live location additionally requires active location consent and an
  active/paused journey;
- alert reads, acknowledgement, realtime delivery and contact lookup require
  the exact recipient row and a still-active link; contact also requires an
  unexpired alert-scoped grant;
- unlink, consent revocation and journey end must remove affected access in the
  same transaction; and
- record IDs alone never prove ownership. Repository queries include the owner
  or approved relationship scope, and unauthorized cross-owner resources are
  normally concealed as not found.

Phase 4 uses bcrypt cost 12, 15-minute HS256 access JWTs and rotating opaque
refresh tokens. Every protected request checks the referenced MySQL session;
the token role must match the current database role. CORS, a syntactically
valid token, Flutter role selection and Android location permission are not
substitutes for server-side authorization.

## Pagination

Collection endpoints must use bounded keyset pagination. Default to 20 items
and reject or cap requests above 100. Order by a stable domain column plus the
primary key, for example `(occurred_at, id)` for journey events or
`(created_at, id)` for history. Apply owner/authorization filters before the
limit.

Expose an opaque, validated cursor and return collection metadata such as
`nextCursor` and `hasMore`. A cursor encodes only the approved ordering values;
it does not grant access. Offset pagination may be used only for a demonstrably
small, immutable administrative list and must be documented with that feature.

## Privacy and logging

- Return the minimum fields required for the screen. Never return password
  hashes, raw tokens, link-code hashes or another user's contact details by
  default.
- Do not log request bodies, authorization headers, credentials, codes,
  coordinates, raw driver errors or SQL parameters containing personal data.
- Linking never implies journey or GPS sharing. Enforce active consent on every
  protected read and subscription, not only when a room/session is created.
- Phase 8 GPS stores only the latest authorized journey location, never a
  historical trail, and deletes it on journey end or final consent loss.
- Alert creation never grants journey or location sharing. Contact access is
  separate, explicit, recipient-scoped and time-limited; delivery and
  acknowledgement are recorded only from their corresponding evidence.
- Prototype and Phase 2.3 seed routes remain inactive drafts until real route
  provenance has been verified through a separately approved workflow.
- Destination removal is soft. It may retire or deactivate route discovery but
  must retain route versions and ordered steps referenced by existing journeys.
- A place request targets exactly one relationship. Only that active linked
  caretaker may view or fulfil it; unlinking cancels pending requests without
  deleting history or allowing a later relink to reactivate them.

## Phase 4 policy boundary

The approved implementation accepts email, E.164 mobile or both; immediately
activates local-development accounts without claiming contact verification;
uses a 15-character/72-byte password boundary and local compromised-password
hash list; and applies account, account/IP and IP-wide login throttles. Access
and refresh tokens are returned in JSON for the native Flutter client and must
be stored only in Flutter Secure Storage.

Public production registration, contact verification and password recovery
remain blocked until a genuine email/SMS channel, hashed verification tokens
and persistent/distributed rate limiting exist. The Figma sample OTP is not an
accepted credential. The Phase 2.3 fictional hashes have no known password and
must not be used as login fixtures.

## Phase 2 evidence boundary

Phase 2 verified the approved schema and migration checksums, DML-only runtime
account, development seed application/idempotency, parameterized query helper,
connection release and transactional seed path. Phase 1 already verified the
generic response/error middleware and readiness behavior. Per the Phase 2.4
instruction, these checks were reviewed rather than repeated.

Phases 4–9 apply these layers to authentication, profile/linking,
destinations/routes, journeys, latest-location tracking and assistance alerts.
The Phase 9 service owns alert creation/history/acknowledgement transactions;
the existing realtime gateway performs post-commit recipient reauthorization
and records notification only after the Flutter client acknowledges receipt.
Exact feature contracts and verification boundaries are documented in the
feature API files; a completed earlier phase is not authority to weaken a later
feature's role, ownership, consent or evidence checks.

## Navigation generation and simulation boundary

Migrations 021–025 add route configuration, generated route geometry,
immutable journey navigation mode and a separate latest simulated-position
table, plus an explicit map-selected route origin. Caretaker configuration and route preview remain in the existing
controller/service/repository layers. The routing service calls a configurable
Valhalla pedestrian endpoint and stores the returned geometry plus generated
bilingual instruction cards only after confirmation. Walking + Bus joins two
pedestrian segments around explicitly configured boarding and exit points; it
does not claim transit discovery or live service data.

Current-location origins are resolved by the authenticated Traveller only when
Real GPS navigation begins. Simulation accepts a step index, not arbitrary
coordinates, and the realtime gateway resolves the stored waypoint before
delivery. Existing journey ownership, active-link checks and `live_location`
consent remain mandatory for both real and simulated updates.

Destination and journey-progress Socket.IO messages are authorization-checked
invalidation signals rather than alternate data stores. Flutter subscribes for
the relevant Traveller, then reloads the authoritative REST resource after an
event or reconnect. The gateway rechecks the authenticated session, active
link and journey consent before emitting; losing consent never grants route or
location data through the invalidation channel.
