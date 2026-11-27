# Backend architecture and API conventions

Status: **Phase 2 foundation finalized**

This document defines the required boundary for future Sarthi backend features.
It describes how new code must fit the existing Express, mysql2 and MySQL
foundation; it does not claim that authentication or any feature API exists.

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

Future authentication middleware will validate the credential and create a
server-owned context containing at least the authenticated user ID and role.
Controllers may pass that context to services; they must never build it from
request body fields. Services must also confirm that the account remains active.

Authorization is feature-specific and deny-by-default:

- travellers may act only on traveller-owned records;
- caretaker access requires the exact active traveller/caretaker link;
- journey progress additionally requires active journey-progress consent;
- live location additionally requires active location consent and an
  active/paused journey;
- unlink, consent revocation and journey end must remove affected access in the
  same transaction; and
- record IDs alone never prove ownership. Repository queries include the owner
  or approved relationship scope, and unauthorized cross-owner resources are
  normally concealed as not found.

JWT and bcrypt are planned for Phase 4, not installed or implemented by this
foundation. CORS, a valid token, Flutter role selection and Android location
permission are not substitutes for server-side authorization.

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
- Raw GPS remains unimplemented and must never become historical trail data.
  Phase 8 must enforce the approved deletion policy across storage, logs,
  analytics and backups.
- Prototype and Phase 2.3 seed routes remain inactive drafts until real route
  provenance has been verified through a separately approved workflow.

## Phase 4 prerequisites

Authentication and registration must not begin until its checkpoint resolves
and documents all of the following:

1. Choose the supported MVP login identifier(s): email, E.164 mobile, or both;
   define canonicalization, uniqueness and account-enumeration-safe responses.
2. Choose a real verification/reset delivery channel. The prototype's sample
   phone code is not acceptable evidence or implementation data.
3. Approve accessible password rules, bcrypt work factor, login/reset rate
   limits and lockout/backoff behavior that does not strand supported users.
4. Approve JWT signing algorithm, secret/key storage, issuer/audience, short
   access-token lifetime and rotation procedure.
5. Decide whether refresh sessions are required. If so, approve and migrate the
   deferred `auth_refresh_sessions` table plus rotation, reuse detection,
   revocation and logout behavior before issuing refresh tokens.
6. Approve and migrate hashed, expiring, single-use verification/reset token
   storage before implementing verification or password recovery.
7. Define authentication middleware and the immutable request auth context,
   including disabled-account handling and role enforcement.
8. Add Phase 4 tests for registration conflicts, generic login/reset failures,
   password hashing, valid/expired/tampered tokens, disabled accounts, rate
   limits, logout/session revocation and traveller/caretaker role denial.

The Phase 2.3 fictional hashes have no known shared password and must not be
used as Phase 4 login fixtures. Phase 4 tests must create isolated credentials.

## Phase 2 evidence boundary

Phase 2 verified the approved schema and migration checksums, DML-only runtime
account, development seed application/idempotency, parameterized query helper,
connection release and transactional seed path. Phase 1 already verified the
generic response/error middleware and readiness behavior. Per the Phase 2.4
instruction, these checks were reviewed rather than repeated.

Feature validators, repositories, authentication/authorization middleware and
application endpoints do not yet exist. Their behavior and access-control tests
belong to the feature phase that introduces them; this document is their
mandatory contract, not proof that they are implemented.
