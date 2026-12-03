# Backend integration readiness (Phase 3I.1)

> **Superseded for backend status by
> [FRONTEND_BACKEND_HANDOVER.md](FRONTEND_BACKEND_HANDOVER.md)** (backend
> `a321be0`, which adds profile, preferences and linking endpoints). This file
> is kept as the 3I.1 record.
>
> **3I.2B update (27/11/2026):** the backend is still at `a321be0`; Phases 4
> and 5 are implemented but **not verified** (no automated tests yet).
> `ApiClient.describeError` and `classifyError` are replaced by `ApiFailure`
> (handover §8). The session design (§2 below) is now built as tested
> foundation code (handover §7). The decisions needed before integration are
> in [BACKEND_CONTRACT_DECISIONS.md](BACKEND_CONTRACT_DECISIONS.md).

Audit date 27/11/2026. Frontend: `feature/frontend` at `fd9c5ca`.

**Backend sources** (read-only, from `main` at `b3b859b`):
- `backend/AUTH_API.md`
- `backend/ARCHITECTURE.md`
- `backend/src/routes/*.js`
- `database/DATA_DICTIONARY.md`
- `database/migrations/001–016`

No backend file was changed and no service was contacted. **No endpoint is
proposed or assumed here.** Where no contract exists, this document lists only
the frontend's needs and the existing schema. The backend phase must design the
API.

## What the backend provides today

| Area | Implemented endpoints (`backend/src/routes`) |
|---|---|
| Health | `GET /api/health`, `GET /api/ready` |
| Authentication | `POST /api/auth/register`, `/login`, `/refresh`, `/logout`, `/logout-all`; `GET /api/auth/me` (documented in AUTH_API.md) |
| Everything else | None. ARCHITECTURE.md: "Profile, account-linking and all later feature repositories/endpoints remain unimplemented." |

**Conventions the frontend must follow** (AUTH_API.md, ARCHITECTURE.md):
- JSON envelope `{ success, message, … }` with error `code`s.
- Bearer access token (15 minutes) plus a rotating refresh token (30 days,
  reuse revokes the family).
- Tokens only in Flutter Secure Storage.
- 401 `ACCESS_TOKEN_INVALID` and 403 `ROLE_FORBIDDEN` for protected routes.
- Bounded keyset pagination (default 20).
- Unknown body fields are rejected.

## Frontend architecture ready for integration

- Each feature uses an `abstract interface class` in `lib/services/`. Results
  are sealed types (success, not-allowed, unavailable…) and the screens already
  handle every case.
- Mocks live only in `lib/mock/` and are wired in `app.dart` as defaults.
  Replacing one mock means passing an API-backed implementation; screens do
  not change (FD8, FD25).
- `ApiClient` wraps Dio with timeouts and the base URL from `AppConfig`.
- `AppConfig` refuses non-HTTPS addresses in release.
- `SecureTokenStore` uses flutter_secure_storage, but holds only one access
  token (see §2).

## Service inventory

Abbreviations:
- **Mock**: current mock behaviour.
- **Needs**: backend API requirements from the frontend's point of view.
- **Models**: expected request and response data, derived from the existing
  Dart interfaces.
- **Contract**: documented backend contract.
- **AuthZ**: authentication and authorization.
- **Errors**: error handling.
- **Missing**: missing backend dependency.

### 1. Authentication and registration

- **Frontend:** `AuthService` with `signIn(role, identifier, password)` and
  `register(role, name, identifier, password)`. Sign-in returns
  `SignInSuccess(SignedInAccount id, role, name, identifier)`,
  `SignInRejected` or `SignInUnavailable`. Registration returns
  `RegisterSuccess`, `RegisterDuplicate` or `RegisterUnavailable`.
- **Mock:** `MockAuthService` keeps in-memory accounts until the app closes.
  It has no sample accounts and the role must match.
- **Contract:** documented. `POST /api/auth/register` takes `role`,
  `displayName`, `email` and/or `mobile` (E.164), `password` and an optional
  `deviceLabel`. `POST /api/auth/login` takes `identifier`, `password` and an
  optional `deviceLabel`. Both return the common token response with `user`.
- **Gaps:**
  - The app sends one `identifier`. Registration must split it into `email` or
    `mobile` and normalize Nepali numbers (98…) to `+977…`.
  - Login has no `role`. The app must compare `user.role` with the chosen role
    and show "this account is a caretaker / traveller" rather than signing in
    as the wrong role.
  - Password rules differ: the app requires ≥8; the backend requires 15
    Unicode characters, ≤72 UTF-8 bytes and a blocklist (audit H-2).
  - Error codes to map to localized messages:
    - `ACCOUNT_IDENTIFIER_EXISTS` → `RegisterDuplicate`
    - `VALIDATION_ERROR`, `PASSWORD_TOO_SHORT`, `PASSWORD_TOO_LONG`,
      `PASSWORD_COMPROMISED` → field messages
    - `AUTHENTICATION_FAILED` → `SignInRejected`
    - `LOGIN_RATE_LIMITED` with `Retry-After` → a calm "try again later" message
    - `REGISTRATION_VERIFICATION_REQUIRED` (503 in production)
    - network errors → `Unavailable`
- **AuthZ:** public endpoints. Tokens must never be logged.
- **Missing:** contact verification (production registration returns 503
  until it exists).

### 2. Session and token management

- **Frontend:**
  - `SessionState` holds the account in memory; the app signs out on restart
    (FD29).
  - `SecureTokenStore` has read, save and delete for **one access token**.
  - No HTTP interceptor and no refresh logic.
- **Mock:** none; there are no tokens.
- **Contract:** documented.
  - `POST /api/auth/refresh` (rotation; reuse revokes the family).
  - `POST /api/auth/logout` and `/logout-all` (Bearer, empty body).
  - `GET /api/auth/me` (safe user object).
- **Needs (frontend work, H-4):**
  - Store the refresh token and its expiry in secure storage.
  - One single-flight refresh on 401 `ACCESS_TOKEN_INVALID`, so concurrent
    retries never reuse a rotated token.
  - Restore the session at start-up with `/me`.
  - Sign-out calls `/logout`, then deletes the tokens (local deletion even if
    the network fails).
  - Clear tokens on `REFRESH_TOKEN_INVALID`.
- **Errors:** 401 means sign in again (friendly message). Never show token or
  server text.
- **Missing:** nothing on the backend for these flows.

### 3. Password recovery

- **Frontend:** `requestPasswordReset`, `verifyResetCode` and
  `completePasswordReset` return `ResetAccepted`, `ResetInvalidCode` or
  `ResetUnavailable`. T06/T07/T09 exist.
- **Mock:** always `ResetUnavailable`; the UI says recovery is not available.
- **Contract:** none. AUTH_API.md "Deferred workflows": password recovery,
  email/SMS delivery and contact verification are not implemented; the
  `verification_tokens` table is future work. "The Figma sample OTP must
  never be accepted."
- **Missing:** recovery endpoints and a real delivery channel.

### 4. Account linking

- **Frontend:** `AccountLinkService` (also `LinkedTravellerService` and
  `CaretakerLinkService`):
  - `createCode`, `currentCode`, `requestLink`
  - `pendingForTraveller`, `requestsFromCaretaker`
  - `approve`, `decline`, `unlink`
  - `linkedTravellers`, `linkedCaretakers`
  - `contactFor`
  - `isLocalOnly` (lets screens say links are on this phone only)
- **Mock:** in-memory links; one-time codes with expiry; links are re-checked
  on every call.
- **Contract:** none. Schema: `link_codes` (code hash, expiry,
  consumed/revoked), `link_requests` (pending, approved, declined, cancelled;
  decision by the traveller), `traveller_caretaker_links` (active,
  approved_at, unlinked_at, unlinked_by).
- **Models:**
  - Code: code text shown once, `expiresAt`.
  - Request: id, traveller name, caretaker name, status.
  - Link: other person's id, name, status.
- **AuthZ:**
  - Only the traveller creates codes and approves or declines.
  - Only the caretaker redeems codes.
  - Either side may unlink.
  - Every caretaker read must check an active link server-side.
- **Errors:** map invalid, expired, used, already pending, already linked,
  not allowed and unavailable to the existing sealed results.
- **Missing:** all linking endpoints.

### 5. Saved places

- **Frontend:** `PlacesService`:
  - `savedPlaces(travellerId)` and `placesForCaretaker` (access checked);
  - `addPlace`, `updatePlace`, `removePlace` with `PlaceDraft(kind, name)`.
  - Results: `PlaceSaved`, `PlaceRemoved`, `PlaceChangeDenied`,
    `PlaceNotFound`, `PlaceNameTaken`, `PlaceDraftInvalid`,
    `PlaceChangeUnavailable`.
- **Mock:** in memory per traveller; only linked caretakers can change places.
- **Contract:** none. Schema `places`: traveller_id, name, address, latitude,
  longitude, image_ref, created_by and updated_by, active.
- **Gap (M-8):** the app uses `PlaceKind` (home, centre, market, other) to
  choose artwork; the schema has `image_ref` and no kind.
  - Agree whether `image_ref` carries the kind, or add a column.
  - Address and coordinates are not collected by the app; whether they are
    needed depends on route data.
- **AuthZ:** the traveller reads own places; linked caretakers create, update
  and remove.
- **Missing:** places endpoints.

### 6. Place requests

- **Frontend:** `PlaceRequestService`:
  - `status`, `sendRequest` (one pending at a time);
  - `incomingRequests(caretakerId)`, `resolveRequest`.
- **Mock:** in memory; a request goes to linked caretakers.
- **Contract:** none. Schema: `place_requests` is listed as a **future table
  (Phase 6)** and is not migrated.
- **Missing:** table migration and endpoints.

### 7. Verified transport routes

- **Frontend:** `RouteService.routesTo(travellerId, placeId)` returns
  `TravelRoute`:
  - kind (easiest, fastest, less walking);
  - steps (`StepKind`: walkToStop, board, ride, transfer, getOff,
    walkToDestination) with an instruction;
  - duration, bus and transfer counts, walking minutes.

  Incomplete routes are rejected by `RouteIssue` checks.
- **Mock:** empty. There is no route data; only Practice has steps (FD38,
  FD39).
- **Contract:** none. Schema:
  - `routes`: route_type easiest/fastest/less_walking, estimated_minutes,
    transport_summary, `verification_status` draft/verified/retired;
    "Only verified active routes may start a journey".
  - `route_steps`: step_type walk/wait/board/ride/transfer/alight/arrive,
    instruction_en, instruction_ne, landmark, image_ref, audio_ref.
- **Gap (M-8):**
  - Step type mapping is needed (`walk` → walkToStop or walkToDestination by
    position; `alight` → getOff; `arrive` → arrival view; `wait` has no app
    step kind).
  - Instructions are bilingual in the schema; the app currently takes one
    instruction string.
- **AuthZ:** a traveller reads only their own verified routes.
- **Missing:** route endpoints and **verified route data** (audit H-1).

### 8. Journey state and events

- **Frontend:**
  - `JourneyState` keeps phase, step and sharing in memory.
  - `JourneyReporter` publishes a `JourneySnapshot` (from, to, steps,
    currentStep, updatedAt, status active/paused/delayed/ended/arrived) and
    records trips.
  - `JourneyMonitorService` has `publish`, `withdraw` and `currentJourney`
    (caretaker, link-checked).
- **Mock:** in-memory snapshot per traveller; practice publishes nothing.
- **Contract:** none. Schema:
  - `journeys`: status active/paused/completed/ended, one active journey per
    traveller, current_route_step_id.
  - `journey_events`: started, step_completed, paused, resumed,
    delay_reported, arrived, ended, with an **idempotency_key**.
- **Gap:**
  - The app publishes whole snapshots; the schema stores events. The API
    should accept events (with idempotency keys for retries) and return a
    snapshot for caretakers.
  - `delayed` and `waiting` are app phases, not schema statuses.
  - A journey needs a `route_id`, so this depends on verified routes.
  - Resume after the app process ends is not designed (M-7).
- **AuthZ:** only the traveller writes their own journey; caretakers read only
  with an active link **and** an active sharing consent.
- **Missing:** journey endpoints.

### 9. Sharing preferences and consent

- **Frontend:**
  - Per-journey sharing switch (`JourneyState.sharing`, default from
    `AppState.journeySharingDefault(accountId)`).
  - T10 consent at linking.
  - The sharing default is stored on the phone under the account id (FD43).
- **Mock:** the reporter withdraws the snapshot when sharing is off.
- **Contract:** none. Schema `journey_sharing_consents`: per journey and link,
  permission_type `journey_progress` / `live_location`, granted and revoked,
  revocation_reason.
- **Gap:** there is no column for the **default** sharing preference in
  `user_preferences` (locale, large_text_enabled, audio_guidance_enabled,
  sms_updates_enabled). Agree a column, or keep the default device-local.
  `live_location` must stay unused (no GPS).
- **AuthZ:** only the traveller grants and revokes; unlinking revokes.
- **Missing:** consent endpoints; a default-preference field.

### 10. Alerts and assistance

- **Frontend:**
  - `AlertService.raise(travellerId, kind, lastStep)` with `AlertKind`:
    helpRequested, runningLate, lost, missedStop, cannotFind.
  - `alerts(caretakerId, travellerId)` and `acknowledge`.
  - Help is shown as sent only after the service accepts it.
- **Mock:** in-memory alerts readable by linked caretakers; practice raises
  nothing.
- **Contract:** none. Schema:
  - `alerts`: alert_type help_request/lost/missed_stop/delay/
    cannot_find_destination, status open/resolved/cancelled, **journey_id NOT
    NULL**.
  - `alert_recipients`: delivery_status pending/notified/failed,
    acknowledged_at per caretaker.
- **Gap (H-6):** the app raises help and "lost" alerts **outside a journey**
  (HELP on D01 and other screens). The schema requires a journey. The
  `runningLate` → `delay` and `cannotFind` → `cannot_find_destination`
  mappings are straightforward.
- **AuthZ:** the traveller raises; only linked recipients read and acknowledge.
- **Missing:** alert endpoints; a null-journey decision; delivery (push/SMS).

### 11. Trip history

- **Frontend:** `TripHistoryService`:
  - `recentTrips(travellerId)`, `tripsForCaretaker` (access checked);
  - `record(travellerId, TripRecord)` returns bool. A record has from, to,
    startedAt, endedAt, outcome arrived/endedEarly, placeId and shared.
- **Mock:** in memory; caretakers see only shared trips.
- **Contract:** none. Schema: history can be derived from `journeys` and
  `journey_events` (completed or ended).
- **Missing:** history endpoints (paginated); rules for which trips a
  caretaker may see (shared only).

### 12. Contact information

- **Frontend:** `AccountLinkService.contactFor(account, otherId)` returns
  `ContactNumber` (masked in the UI), `ContactNoNumber` (email sign-up) or
  `ContactNotLinked`. It is checked again before dialling.
- **Mock:** the sign-up mobile number is stored on the link.
- **Contract:** `GET /api/links/:otherId/contact` returns a linked Caretaker's
  `phoneNumber` (nullable) to the authenticated Traveller only.
- **AuthZ:** the endpoint requires an **active** Traveller–Caretaker link and
  never adds numbers to linked-account lists. Caretaker access to Traveller
  contact remains scoped to an accepted assistance alert.

### 13. Account settings

- **Frontend:**
  - `AppState` with `PreferencesService` (SharedPreferences): language and
    large text (device-wide), sharing default and SMS (per account id).
  - No phone, name or password editing (FD43; editing deferred until the
    backend exists).
- **Contract:** none. Schema `user_preferences`: locale, large_text_enabled,
  audio_guidance_enabled, sms_updates_enabled.
- **Gap (L-4):** decide whether language and large text sync to the account
  (the schema is per user; the app is per device).
- **Missing:** preferences endpoints; profile-editing endpoints (deferred).

### 14. Notifications and SMS

- **Frontend:**
  - In-app alerts only.
  - The SMS choice is stored, with wording that says nothing is sent (FD43).
  - No notification, Firebase or SMS package; no permission.
- **Contract:** none. AUTH_API.md defers email/SMS delivery.
  `alert_recipients.delivery_status` exists for delivery evidence.
- **Missing:** a delivery provider, consent rules, and the client package and
  permissions (each needs approval).

## Error-handling expectations (all services)

- **Map backend results to the existing sealed result types:**
  - network failure and timeout → `…Unavailable` / `…UnavailableException`
  - 401 → refresh once, then sign in again
  - 403 / role / link failures → `…Denied` / `…NotAllowed`
  - 404 → `…NotFound`
  - 409 → duplicate or already-pending results
  - 422 → validation results
  - 429 → "try again later" with no countdown
- **Never show** server messages, URLs, tokens or ids to the user. Show
  localized messages. `ApiClient.describeError` must return categories, not
  English text (M-3).
- **Retries:** only safe reads, plus journey events with idempotency keys.
  Never auto-retry a help alert without a key.

## Integration order (suggested, after backend endpoints exist)

1. Authentication: login, register, session and tokens (contract exists).
2. Linking and contact.
3. Places, then place requests.
4. Routes (with verified data).
5. Journeys, events and consent.
6. Alerts, then trip history.
7. Preferences.
8. Notifications and SMS.

Each step replaces one mock with an API-backed service and keeps the mock for
tests.
