# Phase 2 relational database schema design

Status: **Completed and approved**

Checkpoint: **2.1 — Database schema design and planning**

Date: **27/11/2026**

This document records the approved relational MySQL model for Sarthi. Phase 2
implemented the essential core; Phase 4 later added the approved account-
activation change and refresh-session table. The detailed column definitions are in
[DATA_DICTIONARY.md](DATA_DICTIONARY.md).

## Phase 2 checkpoints

| Checkpoint | Scope | Approval or completion gate |
|---|---|---|
| 2.1 — Database schema design and planning | Agree entities, relationships, privacy boundaries, constraints, indexes, deletion behavior and essential/future scope. | Student accepts this proposal; no SQL is executed. |
| 2.2 — Migration infrastructure and schema implementation | Select a migration mechanism, create reviewed migrations for the approved essential schema and verify forward/rollback behavior through an authorized migration account. | Schema matches the approved dictionary and the runtime account remains DML-only. |
| 2.3 — Seed data and database access layer | Add clearly labelled non-production seed data and the shared parameterized data-access/repository boundary. | Deterministic seed application, idempotent rerun and database checks pass without treating prototype routes as verified live data. |
| 2.4 — Backend foundation finalization | Reconcile the implemented foundation and document validation, transaction, authorization, pagination, privacy and API conventions. | Existing verified evidence satisfies the foundation scope; feature API/auth behavior and its access-control tests remain mandatory in the phase that implements them. |

## Design basis

The proposal reconciles the planning specification, the documented Figma
flows and screen inventory, the development plan, and the privacy decisions
approved on 27/11/2026. It uses the following boundaries:

- one account has exactly one application role: `traveller` or `caretaker`;
- a traveller and caretaker can be linked many-to-many, but a code creates only
  a request and never grants access;
- only the traveller approves or declines a request; either linked party can
  unlink themselves;
- an approved account link does not grant GPS access;
- GPS consent is explicit for one active journey and one approved link, is off
  by default, and can be revoked by the traveller at any time;
- raw GPS samples are temporary operational data, not journey history;
- saved places and routes belong to a traveller, and caretaker access is always
  evaluated through an active approved link;
- journey summaries, progress events, alerts and minimal consent records may be
  retained, but historical GPS trails may not be retained; and
- prototype people, routes, times, phone numbers and link codes are sample data,
  not production records.

## Proposed scope

### Essential tables

These tables form the schema proposed for Phase 2.2:

| Area | Tables | Reason |
|---|---|---|
| Accounts and accessibility | `users`, `user_preferences` | Identity, role and server-side accessibility/notification preferences. |
| Linking and approval | `link_codes`, `link_requests`, `traveller_caretaker_links` | Separates a short-lived code, a caretaker-initiated request and an approved relationship. |
| Familiar destinations and routes | `places`, `routes`, `route_steps` | Traveller-scoped saved places and ordered bilingual route instructions with verification metadata. |
| Journeys and consent | `journeys`, `journey_events`, `journey_sharing_consents` | Current journey state, durable progress history and consent separate from relationship approval. |
| Safety alerts | `alerts`, `alert_recipients` | Assistance events with delivery and acknowledgement tracked for each linked caretaker. |

### Optional future tables

These are documented but excluded from the Phase 2.2 essential migration:

| Table | Earliest phase | Reason for deferral |
|---|---|---|
| `verification_tokens` | Future production registration verification | Registration email/mobile verification remains deferred. Password recovery is implemented separately in Phase 11.1. |
| `journey_locations` | Phase 8 | GPS, Android permissions and real-time delivery are later-phase features; the table must remain ephemeral when introduced. |

No general audit log, push-token table, SMS-delivery table, map-tile cache or
media table is proposed in 2.1. Those would add data and retention obligations
before a provider or requirement exists. Alert acknowledgement is already
represented by `alert_recipients`.

## Entity relationship diagram

```mermaid
erDiagram
    USERS ||--|| USER_PREFERENCES : has
    USERS ||--o{ LINK_CODES : generates
    USERS ||--o{ LINK_REQUESTS : "traveller receives"
    USERS ||--o{ LINK_REQUESTS : "caretaker initiates"
    LINK_CODES ||--o| LINK_REQUESTS : consumed_by
    LINK_REQUESTS ||--o| TRAVELLER_CARETAKER_LINKS : approves_into
    USERS ||--o{ TRAVELLER_CARETAKER_LINKS : "traveller side"
    USERS ||--o{ TRAVELLER_CARETAKER_LINKS : "caretaker side"

    USERS ||--o{ PLACES : owns
    USERS ||--o{ PLACES : creates
    PLACES ||--o{ ROUTES : origin_for
    PLACES ||--o{ ROUTES : destination_for
    USERS ||--o{ ROUTES : owns
    ROUTES ||--|{ ROUTE_STEPS : contains

    USERS ||--o{ JOURNEYS : takes
    ROUTES ||--o{ JOURNEYS : used_by
    JOURNEYS ||--|{ JOURNEY_EVENTS : records
    USERS ||--o{ JOURNEY_EVENTS : acts_in
    JOURNEYS ||--o{ JOURNEY_SHARING_CONSENTS : scopes
    TRAVELLER_CARETAKER_LINKS ||--o{ JOURNEY_SHARING_CONSENTS : authorizes

    JOURNEYS ||--o{ ALERTS : raises
    USERS ||--o{ ALERTS : creates
    ALERTS ||--o{ ALERT_RECIPIENTS : targets
    TRAVELLER_CARETAKER_LINKS ||--o{ ALERT_RECIPIENTS : receives_through

    USERS ||--o{ VERIFICATION_TOKENS : may_receive
    USERS ||--o{ AUTH_REFRESH_SESSIONS : may_hold
    USERS ||--o{ PLACE_REQUESTS : may_submit
    TRAVELLER_CARETAKER_LINKS ||--o{ PLACE_REQUESTS : targets
    PLACES ||--o{ PLACE_REQUESTS : may_fulfil
    JOURNEYS ||--o{ JOURNEY_LOCATIONS : temporarily_contains
```

Future entities are shown so their relationship to the approved core is
visible. `AUTH_REFRESH_SESSIONS` is implemented by Phase 4 and
`PLACE_REQUESTS` by Phase 6; verification tokens and journey locations remain
absent.

Every optional table has foreign keys only to essential parents. No essential
table has a foreign key to an optional table, so deferral does not make the
13-table essential migration structurally incomplete.

## Phase 6 destinations and route-management evolution

Phase 6 adds the approved `place_requests` table through migration 017. Each
request targets exactly one retained `traveller_caretaker_links` row, not every
caretaker linked to the traveller. Only the traveller creates/cancels it and
only the link's caretaker may view/fulfil it while that relationship is active.
Fulfilment rechecks and locks the link and request, creates the destination and
closes the request in one transaction. Unlinking cancels pending requests with
reason `link_unlinked`; re-linking never changes those historical rows.

Destination APIs accept name and optional address only. Coordinates and managed
images remain deferred until their provenance/storage workflows exist.
Travellers manage only their records; caretaker reads/writes lock or query the
exact active relationship. Removal is a soft state change. It retires verified
routes and deactivates draft routes that reference the place without deleting
route rows or ordered steps, so an existing journey retains its historical
navigation input.

Phase 6 route APIs are read-only. They expose only active `verified` versions
whose origin and destination remain active, with provenance, nullable estimates
and ordered bilingual instructions. Draft demonstration routes are never
returned. If no verified easiest/fastest/less-walking option exists, the API
returns an empty result and never synthesizes transport data.

## Phase 4 authentication evolution

Local prototype registration may activate an account immediately without
claiming that its email/mobile was verified. Migration 014 adds
`users.activated_at`, changes the active-account check to require activation
rather than `verified_at`, and clears the known fictional seed verification
timestamps. `verified_at` remains null until genuine contact verification.
Public production registration is blocked until that workflow exists.

Migration 015 adds `auth_refresh_sessions` for hashed opaque refresh tokens,
30-day absolute session expiry, rotation families, reuse revocation and
current/all-session logout. Access JWTs reference a session row, and protected
requests revalidate that row so revoked sessions cannot continue using an
otherwise unexpired access token. No verification-token table or fake OTP was
created in Phase 4. Migration 016 removes the database-session-clock default for session
creation; the service inserts `created_at` with `UTC_TIMESTAMP(6)` so creation,
expiry, rotation and revocation constraints use one time basis.

## Phase 11.1 password recovery evolution

Migration 026 adds `password_reset_requests`. It records keyed email/IP
fingerprints, a keyed OTP digest, five-minute expiry, attempt count, provider
outcome, a hashed ten-minute reset authorization and terminal
verified/consumed/invalidated timestamps. `user_id` is nullable so unknown
emails consume the same limit path without creating accounts or exposing
account existence. Resend invalidates older requests; successful completion
consumes one request and revokes all authentication sessions. Registration
verification remains deferred and does not reuse this table.

## Cardinality and ownership

- `users` to `user_preferences` is one-to-one. A preference row is created with
  the account, using safe defaults.
- Travellers and caretakers are many-to-many through
  `traveller_caretaker_links`. Role checks are enforced by the service because
  both foreign keys reference the same `users` table.
- A traveller can create many short-lived `link_codes`. Each code can create at
  most one `link_request`; consuming it is transactional and single-use.
- A caretaker can initiate many requests, but only the identified traveller can
  decide each request. A generated uniqueness guard permits only one pending
  request for a pair. Approval activates the unique traveller/caretaker link.
- One traveller owns many places, routes and journeys. Composite foreign keys
  prevent a route or journey from referencing another traveller's records.
- One route contains one or more ordered steps. A journey references one route,
  and its current step must belong to that route.
- One journey contains many immutable progress events, zero or more sharing
  consent rows, and zero or more alerts.
- Each consent row is one append-only grant interval for either journey progress
  or live location. A generated guard permits at most one active interval for a
  journey, approved link and permission type; revoked intervals remain as the
  minimal consent audit. Consent does not change account-link status.
- One alert can have multiple recipients. Each recipient is represented by the
  approved link used to authorize that caretaker.

## Authorization rules

Foreign keys preserve relational integrity, but every request still requires
server-side authorization. The backend must apply these rules in a transaction
where state changes span multiple rows.

1. **Account roles:** never trust the role selected in Flutter. The authenticated
   `users.role` must match the operation. A role is immutable after the account
   participates in domain data.
2. **Link codes:** only a traveller creates or revokes their code. Store only a
   cryptographic hash. The caretaker submits the raw code once; rate limiting
   and constant-time comparison belong in the service layer.
3. **Link requests:** only a caretaker initiates a request. Only the request's
   traveller approves or declines it. A pending request grants no profile,
   place, journey, alert or location access. Concurrent requests for the same
   pair cannot create more than one pending row, and a currently active pair
   cannot create another request.
4. **Approved links:** both parties can view the minimal relationship record.
   Either party may unlink only a relationship in which they participate.
   Unlinking deactivates access immediately without deleting the minimal link
   record.
5. **Places and routes:** the traveller can manage their own records. A
   caretaker may manage them only while the matching link is active and the
   endpoint explicitly permits caretaker management. Every query is scoped by
   `traveller_id`; record IDs alone are insufficient authorization.
6. **Journey progress:** the traveller owns and advances the journey. A
   caretaker may read progress only through an active link and an active
   progress-sharing consent for that journey.
7. **GPS:** location access additionally requires an unrevoked `live_location`
   consent interval, the journey to be `active` or `paused`, and the link to
   remain active. Account linking or progress sharing alone is insufficient.
8. **Alerts:** the traveller creates journey alerts and appropriate standalone
   assistance alerts. Only a caretaker represented by that alert's recipient
   row, through a still-active link, may read or acknowledge it or use its
   time-limited contact access. Realtime delivery requires a client
   acknowledgement. Alert acknowledgement does not imply successful phone
   contact or emergency-service response and never grants location access.
9. **Unlinking and revocation:** revoke affected consent and live subscriptions
   in the same transaction as the state change. Socket authorization must be
   rechecked server-side; a previously joined room is not continuing authority.

## Phase 5 profile and linking implementation

Phase 5 implements the approved `users`, `user_preferences`, `link_codes`,
`link_requests`, `traveller_caretaker_links` and
`journey_sharing_consents` boundaries without a schema migration. Only
`display_name` is mutable through the profile API; contact identifiers remain
authentication fields until real verification exists. Preference updates are
limited to the four documented preference columns.

Link codes use the accessible display form `SAR-XXXX-XXXX` with eight random
Crockford Base32 characters. Input is case-insensitive and ignores optional
hyphens/whitespace. The server stores only an HMAC-SHA-256 digest under a
separate ignored secret, expires codes after ten minutes and rate-limits local
generation/submission. A replacement revokes earlier unused codes, never a
pending request. Request creation inserts the pending row before marking the
code consumed inside one transaction, so any failure consumes nothing.

Pending requests persist until the traveller approves/declines or the
requesting caretaker cancels. Approval and relationship creation/reactivation
are row-locked and transactional. Reactivation requires a fresh approval and
does not change historical revoked consents. Either participant can unlink;
the same transaction deactivates the relationship and closes every active
progress/location consent with reason `link_unlinked`. No request,
relationship or consent history is deleted, and no account link independently
grants journey or location sharing.

## GPS consent and deletion policy

`journey_sharing_consents` is part of the essential core even though GPS sample
storage is deferred. This establishes the authorization boundary before any
location feature exists.

- Location consent is off when no active `live_location` interval exists and
  cannot be inferred from an approved link, progress sharing, Android permission
  or a previous journey.
- Each interval is scoped to one `journey_id`, one active
  `traveller_caretaker_link_id` and one permission type. Only one interval for
  that scope can be active at a time.
- Only the journey's traveller grants or revokes location consent.
- Location reads and realtime subscriptions require an active journey, active
  link and currently granted location consent on every authorization check.
- Journey completion or ending revokes all active location consent for that
  journey and deletes its raw `journey_locations` rows in the same controlled
  operation.
- Journey completion or ending also closes active journey-progress sharing
  intervals; retained summaries remain inaccessible through a closed consent.
- Traveller revocation deletes raw samples when no authorized location consent
  remains. Unlinking does the same for the affected relationship and deletes all
  raw samples if it was the final authorized consent.
- Temporary cleanup must also remove orphaned samples after interrupted
  operations. A future Phase 8 job may enforce this invariant, but it must not
  create a retention window or historical trail.
- Keep the journey summary, non-location progress events and minimal append-only
  consent intervals: who granted access, relationship/journey/scope, grant time,
  revocation time and reason. Do not keep coordinates, derived paths or detailed
  movement after deletion.
- Logs, analytics, backups and error reports must not reintroduce a historical
  GPS trail. Coordinates must not appear in normal application logs.

## Integrity, indexing and transaction rules

- Use `BIGINT UNSIGNED` surrogate keys, `utf8mb4` text, and `DATETIME(6)` UTC
  timestamps. Convert to local time only at the presentation boundary.
- Use explicit foreign keys and named indexes. Foreign-key columns are indexed
  for joins; compound indexes begin with the tenant or parent identifier used
  in authorization queries.
- Composite foreign keys enforce traveller ownership for places/routes,
  routes/journeys, journeys/consents/alerts and alert recipients/links. Link
  request/code/pair composite keys prevent cross-pair activation. Service checks
  cover user-role constraints that MySQL cannot express without triggers.
- Use check constraints for coordinate pairs, positive sequence/duration values,
  state/timestamp consistency and "email or phone required".
- Use soft state (`active`, `retired`, `disabled`) for referenced domain records.
  Do not hard-delete a user, place, route, link, journey or consent record while
  retained summaries reference it.
- Consume a link code and create its request atomically. Approve a request and
  activate the relationship atomically. Advance a journey and append its event
  atomically. Revoke/unlink/end a journey and remove affected raw GPS samples
  atomically.
- Generated nullable guards plus unique indexes enforce one pending link request
  per pair, one selectable route version per route type, one active/paused
  journey per traveller and one active consent interval per
  journey/link/permission while retaining historical closed rows.
- `journey_events.idempotency_key` prevents retries from creating duplicate
  progress. Link-code uniqueness and the unique request/code key prevent code
  reuse. Unique parent/sequence keys keep route steps ordered.
- Route rows referenced by a journey are historical inputs: retire and replace
  a route rather than changing its meaning. This preserves non-location journey
  summaries.

## Delete and retain matrix

| Data | Delete or retain rule |
|---|---|
| Raw link code | Never store it; retain only its hash until the code record can be expired/cleaned. |
| Declined request | Retain minimal request state and decision timestamp; it grants no access. |
| Unlinked relationship | Retain minimal relationship/audit fields with `active = false`; deny all future access. |
| Places and routes | Deactivate or retire when referenced; do not cascade-delete journey history. |
| Journey summary/events | Retain as non-location history unless a later approved account-erasure policy requires otherwise. |
| Consent record | Retain every minimal grant/revocation interval; never embed coordinates or reopen an old interval. |
| Raw GPS sample | Delete when journey ends, consent is revoked/unlinked and no authorized consent remains, or cleanup detects an invalid sharing state. Never retain as history. |
| Alerts and acknowledgements | Retain as non-location safety history; do not claim delivery or contact without recorded evidence. |
| Disabled account | Deny authentication and access; hard deletion/anonymization requires a separately approved account-erasure policy. |

## Approval gate

There are no remaining schema-blocking requirement ambiguities after the
privacy and authorization decisions approved on 27/11/2026. The architecture
was approved and then reviewed for foreign-key ownership, uniqueness, consent
history, deletion behavior and deferred-table dependencies. Phase 2.1 is
**Completed**. This completion and its documentation commit do not authorize
Phase 2.2, SQL execution, migrations, seed data or API implementation.
