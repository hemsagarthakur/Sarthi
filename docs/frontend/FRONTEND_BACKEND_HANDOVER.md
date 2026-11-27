# Frontend-to-backend handover

Prepared 27/11/2026 for the integration phases; **updated in 3I.2B** (backend
re-inspected, endpoint classes, contract resolutions, API foundation, session
design, integration modes). The decisions and backend changes required before
integration are listed separately in
[BACKEND_CONTRACT_DECISIONS.md](BACKEND_CONTRACT_DECISIONS.md). It replaces the backend part of
[BACKEND_INTEGRATION_READINESS.md](BACKEND_INTEGRATION_READINESS.md), which was
written against `b3b859b` and is **now out of date for profiles, preferences
and linking**.

| | Revision inspected (read-only) |
|---|---|
| Frontend | `feature/frontend` after `3603cd1` (Phase 3I.2B, FD45 approved) |
| Backend | `main` at **`a321be0`** "feat: implement profiles and caretaker account linking" — re-checked 27/11/2026 in 3I.2B: still the latest commit on every branch, working tree clean |
| Backend sources | `backend/AUTH_API.md`, `backend/PROFILE_LINKING_API.md`, `backend/ARCHITECTURE.md`, `backend/README.md` (verification records), `backend/src/app.js`, `routes/*.js`, `middleware/auth.middleware.js`, `middleware/error.middleware.js`, `utils/api-response.js`, `utils/app-error.js`, `validators/*.js`, `services/password.service.js`, `backend/tests/`, `database/migrations/001–016`, `database/DATA_DICTIONARY.md`, root `README.md`, root `docs/DECISIONS.md` (D52–D55), `docs/DEVELOPMENT_PLAN.md` |

No backend file was changed and no server was contacted. **Nothing here is an
endpoint proposal.** Where no contract exists, the document lists only what the
frontend needs; the backend phase designs the API.

## 1. Endpoint status at `a321be0`

**Verification evidence found:** `backend/tests/` holds only the foundation
suites (`app`, `readiness`, configuration, database, response helpers): 73
tests passed on 26/11/2026. There are **no automated tests for auth,
profile or linking**; backend/README.md says that verification "was
explicitly deferred", and the root README lists Phases 4 and 5 as
"Implemented (automated verification and Flutter integration pending)".
There are no backend models (`src/models/` is empty); data access goes
through repositories.

| Class | Endpoints |
|---|---|
| **Implemented and verified** | `GET /api/health`, `GET /api/ready` (Jest/Supertest; physical-device check in 1F.2) |
| **Implemented, not verified** (Phase 4) | `POST /api/auth/register`, `/login`, `/refresh`, `/logout`, `/logout-all`; `GET /api/auth/me` |
| **Implemented, not verified** (Phase 5) | `GET`/`PATCH /api/profile`; `GET`/`PATCH /api/profile/preferences`; `POST /api/links/codes`; `POST /api/links/requests`; `GET /api/links/requests/pending`; `POST /api/links/requests/:requestId/approve` \| `/decline` \| `/cancel`; `GET /api/links`; `POST /api/links/:linkId/unlink` |
| **Planned** (no route, no contract) | Places and routes (Phase 6); journeys, events, progress, history (7); Socket.IO monitoring (8; the app has no GPS, `live_location` stays unused); alerts (9); offline (10) |
| **Blocked by unresolved requirements** | Password recovery and production registration (need a real verification and delivery channel; `verification_tokens` not migrated); place requests (`place_requests` not migrated); help alerts outside a journey (`alerts.journey_id` NOT NULL); contact numbers for calling (D52); a sharing default (no column); routes (no verified data); SMS and push delivery (no channel or approval) |

**Contract facts confirmed in code:**
- Every reply is `{ success, message, … }`; every error is
  `{ success: false, message, code }`, where the code matches
  `^[A-Z][A-Z0-9_]*$`.
- Statuses: 400 malformed (including `INVALID_JSON` and `LINK_CODE_INVALID`),
  401, 403, 404, 409, 413 `PAYLOAD_TOO_LARGE`, 422, 429 with `Retry-After`,
  500 `INTERNAL_SERVER_ERROR`, 503; unknown paths return 404 `NOT_FOUND`.
- Bearer tokens must match `^Bearer [A-Za-z0-9._-]+$`. Every protected call
  rechecks the session row, so a revoked session gives 401
  `ACCESS_TOKEN_INVALID`.
- Login sends `identifier`: an E.164 number if it starts with `+`,
  otherwise an email, trimmed and lower-cased.
- The registration email is lower-cased with `toLocaleLowerCase('en-US')`;
  the mobile number must already be canonical E.164 (libphonenumber).
- New passwords need at least 15 Unicode code points, at most 72 UTF-8
  bytes, and must not be on the blocklist (NFKC + lower-case SHA-256). Login
  passwords only need 1–72 bytes.
- Outside production the server listens only on `127.0.0.1`, `localhost`
  or `::1`. A phone reaches it through ADB reverse.

**Schema facts that still hold:** `place_requests` is not migrated;
`alerts.journey_id` is NOT NULL; `user_preferences` has no sharing-default
column; `places` has no kind column.

## 2. Common rules for every API-backed service

- **Transport.** `ApiClient` (Dio) with the `AppConfig` base URL (HTTPS only
  in release). JSON envelope `{ success, message, … }`; errors carry `code`.
  IDs are strings. Lists use keyset pagination (`limit` 1–50, `afterId`;
  follow `nextAfterId` until null).
- **Auth.** `Authorization: Bearer <accessToken>` on every protected call.
  401 `ACCESS_TOKEN_INVALID` → one shared refresh, retry once, then sign in
  again. 403 `ROLE_FORBIDDEN` → the service's not-allowed result.
- **Errors.** Map codes to the existing sealed results; show localized text
  only. All failures arrive as `ApiFailure` (kind, stable code, status,
  `Retry-After`) → `apiErrorMessage` (3I.2B, §8). Never show server messages,
  URLs, ids or tokens. 429 shows a calm "try again later" with no countdown
  (no timed screens).
- **Retries.** Safe reads only, plus writes that carry an idempotency key.
  Never auto-retry a help alert without one.
- **Keep the mocks.** Each step passes an API implementation into `SarthiApp`;
  the mock stays the test default. `isLocalOnly` becomes false for API links.
- **Practice** never calls the API.

## 3. Services

Each entry: interface → mock → required API → contract → fields → authN/Z →
mismatches → errors → dependencies → tests.

### 3.1 Authentication and registration

- **Interface:** `AuthService.signIn(role, identifier, password)` →
  `SignInSuccess(SignedInAccount)` | `SignInRejected` | `SignInUnavailable`;
  `register(role, name, identifier, password)` → `RegisterSuccess` |
  `RegisterDuplicate` | `RegisterUnavailable`.
- **Mock:** `MockAuthService`, in-memory accounts, role must match.
- **Contract:** implemented. Register: `role`, `displayName`, `email` and/or
  `mobile`, `password`, optional `deviceLabel`. Login: `identifier`,
  `password`, optional `deviceLabel`. Both return `accessToken`,
  `accessTokenExpiresIn` (900), `refreshToken`, `refreshTokenExpiresAt`,
  `user { id, role, displayName, email, mobile, … }`.
- **Mismatches:**
  - **Password length (unresolved).** App `CredentialValidator`: ≥ 8.
    Backend: ≥ 15 Unicode characters, ≤ 72 UTF-8 bytes, plus a blocklist.
    The app's T04/T05 hints and validator must follow the backend before
    integration; a long minimum may be hard for the primary users, so this
    is a **student/backend decision**, not a frontend default.
  - **Mobile normalization (unresolved).** App accepts `^\+?[0-9]{7,15}$`
    in one identifier field. Backend needs canonical E.164 in `mobile` (and
    in the login `identifier`). Needed: split email vs mobile, convert
    Nepali local numbers (`98…`) to `+977…`, and agree which local formats
    are accepted.
  - Login has no `role`. The app must compare `user.role` with the chosen
    role and refuse with a friendly message instead of signing in.
- **Errors:** `ACCOUNT_IDENTIFIER_EXISTS` → `RegisterDuplicate`;
  `VALIDATION_ERROR`, `PASSWORD_TOO_SHORT`, `PASSWORD_TOO_LONG`,
  `PASSWORD_COMPROMISED` → field messages (new EN/NE strings);
  `AUTHENTICATION_FAILED` → `SignInRejected`; `LOGIN_RATE_LIMITED` (429,
  `Retry-After`) → calm wait message; `REGISTRATION_VERIFICATION_REQUIRED`
  (503, production) → registration unavailable.
- **Depends on:** token storage (3.2).
- **Tests:** `unit_auth_test`, `sign_in_test`, `register_test`,
  `auth_navigation_test`, `onboarding_test`.

### 3.2 Access and refresh tokens (session)

- **Interface:** `SessionState` (in memory; app restart signs out, FD29);
  `SecureTokenStore` (read/save/delete of **one** access token).
- **Mock:** none.
- **Contract:** implemented. `POST /refresh { refreshToken }` rotates; reusing
  an old token revokes the family (`REFRESH_TOKEN_INVALID`). `/logout` and
  `/logout-all` (Bearer, empty body). `GET /me`.
- **Required frontend work (unresolved, H-4):**
  - Store refresh token and expiry in secure storage.
  - A single-flight refresh interceptor, so concurrent 401s share one
    refresh and never send a rotated token.
  - Restore the session at start-up with `/me` (FD29 needs revisiting).
  - Sign-out: `/logout`, then delete tokens locally even if offline.
  - `REFRESH_TOKEN_INVALID` → clear tokens, show sign-in.
- **Tests:** `application_foundation_test` (secure storage, config, Dio).

### 3.3 Password recovery

- **Interface:** `requestPasswordReset`, `verifyResetCode`,
  `completePasswordReset` → `ResetAccepted` | `ResetInvalidCode` |
  `ResetUnavailable`.
- **Mock:** always `ResetUnavailable`; T06 says recovery is not available.
- **Contract:** **none** (deferred until real email/SMS delivery). The Figma
  sample OTP must never be accepted.
- **Tests:** `password_recovery_test`.

### 3.4 Account linking

- **Interface:** `AccountLinkService` (+ `LinkedTravellerService`,
  `CaretakerLinkService`): `createCode`, `currentCode`, `requestLink`,
  `pendingForTraveller`, `requestsFromCaretaker`, `approve`, `decline`,
  `unlink(otherId)`, `linkedTravellers`/`linkedCaretakers`, `contactFor`,
  `isLocalOnly`.
- **Mock:** in memory; codes `SAR-` + 6 digits, 10 minutes, single use.
- **Contract:** **implemented at `a321be0`** (PROFILE_LINKING_API.md).
- **Fields:** code `{ code "SAR-XXXX-XXXX", expiresAt, expiresInSeconds }`;
  request `{ id, status, requestedAt, otherAccount { id, displayName, role },
  linkingGrantsJourneySharing, linkingGrantsLocationSharing }`; link
  `{ id, status, approvedAt, otherAccount, … }`.
- **AuthZ:** traveller creates codes and approves/declines; caretaker submits
  codes and cancels; either side unlinks; non-participants get 404.
- **Mismatches:**
  - **Code format.** `SAR-XXXX-XXXX` (Crockford Base32 letters and digits).
    The entry field already uses a text keyboard, and the server ignores
    case, spaces and hyphens. `codeSpoken` reads letter by letter; check it
    with real codes (letters such as `K`, `M`, `Q`) on a device.
  - **`currentCode`.** The raw code is returned only at creation and must
    not be persisted by Flutter. Keep it in memory until `expiresAt`; after
    a restart the traveller makes a new code.
  - **One invalid-code error.** Unknown, expired, revoked and used codes all
    return 400 `LINK_CODE_INVALID`. `LinkCodeExpired` and
    `LinkCodeAlreadyUsed` become unreachable; map all to `LinkCodeInvalid`
    (its wording must cover all cases).
  - **Unlink by link id.** The app unlinks by the other person's id; the API
    needs `linkId`. Resolve it from `GET /api/links`.
  - **Caretaker request list.** The app shows waiting and declined requests;
    the API lists only pending ones. Declined requests disappear.
  - **Cancel.** The API offers caretaker cancel; the app has no cancel action
    (optional addition, needs a UI decision).
  - **T10 consent.** The app asks for sharing consent when linking. The
    backend says a link **never** grants sharing; consent is per journey in
    `journey_sharing_consents` (no endpoint yet). T10 must not be presented
    as stored on the server until the consent API exists (see 3.9).
  - **Contact numbers.** See 3.11.
- **Errors:** 400 `LINK_CODE_INVALID` → `LinkCodeInvalid`; 409
  `LINK_ALREADY_ACTIVE` → `LinkAlreadyActive`; 409
  `LINK_REQUEST_ALREADY_PENDING` / `LINK_REQUEST_CONFLICT` →
  `LinkAlreadyPending`; 404 `LINK_REQUEST_NOT_FOUND`, 409
  `LINK_REQUEST_NOT_PENDING` → `LinkDecisionNotPending`; 404
  `LINK_NOT_FOUND`, 409 `LINK_NOT_ACTIVE` → `UnlinkNotLinked`; 429
  `LINK_CODE_GENERATION_RATE_LIMITED` / `LINK_CODE_SUBMISSION_RATE_LIMITED`
  → **no result type yet**; add a calm "try again later" result.
- **Depends on:** 3.1, 3.2. Backend Phase 5 verification gate.
- **Tests:** `unit_account_link_test`, `unit_unlink_test`, `linking_test`,
  `unlink_test`, `integration_link_places_test`,
  `unit_traveller_selection_test`.

### 3.5 Saved places

- **Interface:** `PlacesService` `savedPlaces`, `placesForCaretaker`,
  `addPlace`/`updatePlace`/`removePlace(PlaceDraft(kind, name))` → `PlaceSaved`,
  `PlaceRemoved`, `PlaceChangeDenied`, `PlaceNotFound`, `PlaceNameTaken`,
  `PlaceDraftInvalid`, `PlaceChangeUnavailable`.
- **Mock:** in memory per traveller; only linked caretakers change places.
- **Contract:** **none (Phase 6, planned).** Schema `places`: name, address,
  latitude, longitude, `image_ref`, created_by/updated_by, active.
- **Mismatch (M-8):** app `PlaceKind` (home, centre, market, other) chooses the
  picture; schema has `image_ref` and no kind. Address and coordinates are not
  collected by the app.
- **AuthZ needed:** traveller reads own places; linked caretakers write.
- **Tests:** `unit_places_test`, `unit_caretaker_places_test`,
  `caretaker_places_test`, `traveller_home_test`.

### 3.6 Place requests

- **Interface:** `PlaceRequestService` `status`, `sendRequest` (one pending),
  `incomingRequests`, `resolveRequest`.
- **Mock:** in memory, delivered to linked caretakers.
- **Contract:** **none.** `place_requests` is a future table, **not migrated**.
- **Tests:** `traveller_requests_trips_test`, `caretaker_places_test`.

### 3.7 Route data

- **Interface:** `RouteService.routesTo(travellerId, placeId)` → `TravelRoute`
  (kind, steps of `StepKind`, duration, buses, transfers, walking minutes);
  incomplete routes are rejected (`RouteIssue`).
- **Mock:** empty. No verified route data exists; only Practice has
  (made-up) steps.
- **Contract:** **none (Phase 6).** Schema `routes` (`verification_status`;
  only verified routes may start a journey), `route_steps` (`step_type`
  walk/wait/board/ride/transfer/alight/arrive, `instruction_en`/`_ne`,
  landmark, image_ref, audio_ref).
- **Mismatches:** step-type mapping (`walk` by position; `alight` → getOff;
  `arrive` → arrival; `wait` has no app kind); bilingual instructions vs one
  string; route kind names.
- **Blocker:** **verified route data** (H-1). Never present sample routes as
  live data.
- **Tests:** `unit_route_test`, `route_test`.

### 3.8 Journey progress and lifecycle

- **Interface:** `JourneyState` (phase, step, sharing; in memory),
  `JourneyReporter` → `JourneyMonitorService.publish`/`withdraw`/
  `currentJourney` with `JourneySnapshot` (status active/paused/delayed/ended/
  arrived).
- **Mock:** in-memory snapshot; practice publishes nothing.
- **Contract:** **none (Phase 7).** Schema `journeys` (status active/paused/
  completed/ended, one active per traveller), `journey_events` (started,
  step_completed, paused, resumed, delay_reported, arrived, ended,
  **idempotency_key**).
- **Mismatches:** the app publishes snapshots; the schema stores events (send
  events with idempotency keys, read a snapshot). `delayed`/`waiting` are app
  phases, not statuses. A journey needs a `route_id` (depends on 3.7). Resume
  after the process ends is not designed (M-7).
- **AuthZ needed:** traveller writes own journey; caretaker reads only with an
  active link **and** active `journey_progress` consent.
- **Tests:** `unit_journey_test`, `unit_journey_lifecycle_test`,
  `journey_test`, `journey_lifecycle_test`, `caretaker_monitoring_test`,
  `unit_monitoring_test`.

### 3.9 Sharing preferences and consent

- **Interface:** per-journey switch (`JourneyState.sharing`); default from
  `AppState.journeySharingDefault(accountId)` (device-local, FD43); T10 at
  linking.
- **Contract:** **none.** Schema `journey_sharing_consents` (per journey and
  link, `journey_progress` / `live_location`). Unlinking revokes active
  consents (implemented in the unlink transaction).
- **Unresolved:**
  - **No sharing-default field** in `user_preferences` or the preferences
    API. Either add one (backend decision) or keep the default on the phone.
  - T10 "share at linking" vs "link never grants sharing" (3.4).
  - `live_location` must remain unused (no GPS in the app).
- **Tests:** `settings_test`, `unit_settings_test`, `journey_lifecycle_test`.

### 3.10 Alerts and assistance

- **Interface:** `AlertService.raise(travellerId, kind, lastStep)` with
  `AlertKind` helpRequested/runningLate/lost/missedStop/cannotFind;
  `alerts(caretakerId, travellerId)`; `acknowledge`. Help is shown as sent only
  after the service accepts it (FD41). Caretaker HELP sends nothing (FD44).
- **Mock:** in memory for linked caretakers; practice raises nothing.
- **Contract:** **none (Phase 9).** Schema `alerts` (help_request, lost,
  missed_stop, delay, cannot_find_destination; open/resolved/cancelled),
  `alert_recipients` (delivery_status, acknowledged_at).
- **Unresolved — nullable journey reference (H-6):** `alerts.journey_id` is
  NOT NULL, but the app raises help and "I feel lost" **outside a journey**
  (D01 and any traveller screen). Needs a backend decision: nullable
  `journey_id` for help alerts, or a separate assistance table.
- **Mapping:** runningLate → `delay`, cannotFind → `cannot_find_destination`,
  helpRequested → `help_request`.
- **Errors:** never claim delivery; send with an idempotency key so a retry
  cannot duplicate an alert.
- **Tests:** `unit_assistance_test`, `assistance_test`,
  `caretaker_monitoring_test`, `lifecycle_help_test`.

### 3.11 Contact lookup (calling)

- **Interface:** `AccountLinkService.contactFor(account, otherId)` →
  `ContactNumber` (masked on screen) | `ContactNoNumber` | `ContactNotLinked`;
  rechecked before the dialler opens.
- **Mock:** the sign-up mobile number kept on the link.
- **Contract:** **none, and the current backend rule blocks it.** D52 and
  PROFILE_LINKING_API.md: linked-account responses "never expose contact
  identifiers".
- **Unresolved:** the H02/C07 Call buttons need the other side's number.
  Options for the backend/student: a dedicated, link-checked contact endpoint
  returning one number, or keep calling device-local (e.g. the phone's own
  contacts) — each needs a decision. Until then, the API implementation must
  return `ContactNoNumber`.
- **Tests:** `speech_call_test`, `unit_speech_call_test`.

### 3.12 Settings and profile

- **Interface:** `AppState` + `PreferencesService` (SharedPreferences):
  language and large text device-wide; sharing default and SMS per account id
  on the phone. No name, phone or password editing (FD43).
- **Contract:** **implemented at `a321be0`.** `GET`/`PATCH
  /api/profile/preferences { locale en|ne, largeTextEnabled,
  audioGuidanceEnabled, smsUpdatesEnabled }`; `GET`/`PATCH /api/profile`
  (only `displayName` mutable).
- **Mismatches:**
  - Device-wide vs per-user language and text size (L-4): decide which
    wins on sign-in, and keep the app usable before sign-in.
  - `audioGuidanceEnabled` has no app setting (Listen is always tap-only).
  - No sharing-default field (3.9).
  - Large text must keep adding to, never replacing, Android text scaling
    (the contract says the same).
- **Errors:** 422 `VALIDATION_ERROR` → keep the local value and show a calm
  "not saved" message.
- **Tests:** `settings_test`, `unit_settings_test`,
  `language_switching_test`.

### 3.13 Notifications and SMS

- **Interface:** in-app alerts only; SMS choice stored, wording says nothing
  is sent (FD43). No notification, Firebase or SMS package; no permission.
- **Contract:** `smsUpdatesEnabled` is a stored preference only. **No
  delivery** (AUTH_API.md defers email/SMS; Phase 8 plans Socket.IO).
- **Needs:** a delivery provider, consent rules, client package and
  permissions — each requires approval.

### 3.14 Trip history

- **Interface:** `TripHistoryService` `recentTrips`, `tripsForCaretaker`,
  `record(TripRecord)`.
- **Mock:** in memory; caretakers see shared trips only.
- **Contract:** **none.** Derivable from `journeys` and `journey_events`.
- **Needs:** paginated history endpoints; caretaker sees shared trips only.
- **Tests:** `traveller_requests_trips_test`, `caretaker_monitoring_test`.

## 4. Mismatches and recommended resolutions (3I.2B)

**Who acts:** F = frontend, B = backend, S = shared or student decision. The
items needing a decision are A1–A4, L1–L2 and P1–P3 in
BACKEND_CONTRACT_DECISIONS.md.

### Authentication

| Mismatch | Resolution | Who |
|---|---|---|
| Password minimum: 8 in the app, 15 (≤ 72 bytes, blocklist) in the backend | Adopt the backend rule in the app, with passphrase guidance and the three error messages. Never lower it in the app alone. | S → F (A1) |
| Email normalization | Same rule on both sides (trim, lower-case); `IdentifierNormalizer` matches the backend pattern. | F (done) |
| International mobile format | Convert Nepali local mobiles to `+977…`; other countries need `+`. Registration sends `email` or `mobile`, never one shared field. | S → F (A2; normalizer done) |
| Registration response | 201 returns tokens and `user`; start the session at once (no second sign-in). Never claim the contact is verified (`contactVerified: false`). | S → F (A3) |
| Access and refresh token responses | `AuthTokens` parses the common token response strictly; `AuthSessionManager` handles rotation (§7). | F (done, not wired) |
| Auth error codes | `AUTHENTICATION_FAILED` → rejected; `ACCOUNT_IDENTIFIER_EXISTS` → duplicate; `PASSWORD_*` and `VALIDATION_ERROR` → field messages; `LOGIN_RATE_LIMITED` → wait message; `REGISTRATION_VERIFICATION_REQUIRED` → registration unavailable; `ACCESS_TOKEN_INVALID` / `REFRESH_TOKEN_INVALID` → session ends. | F (3I.2C) |
| Role identifiers | `traveller`/`caretaker` equal `UserRole.name`. Login has no role: if `user.role` differs from the chosen role, revoke that new session (`/logout`) and show the existing wrong-account message. | F (3I.2C) |

### Account linking

| Mismatch | Resolution | Who |
|---|---|---|
| `SAR-XXXX-XXXX` format | Mock now issues the backend format (Crockford Base32); entry ignores case, spaces, dashes and the `SAR` prefix; spoken letter by letter. | F (done) |
| Expiry and single use | The server returns one `LINK_CODE_INVALID` for unknown, expired, used and revoked codes; the adapter maps all to `LinkCodeInvalid`. The traveller's own code shows "expired" from `expiresAt`. The raw code is kept in memory only. | F (3I.2C) |
| Rate limits | New `LinkCodeRateLimited` and `LinkRequestRateLimited` results with a calm wait message (no countdown). | F (done) |
| Pending requests and approval | `GET /api/links/requests/pending` for both roles; approve or decline by request id; the link id comes from the approve reply. Declined requests are not listed for caretakers. | F (3I.2C); S (L2) |
| Link id for unlink | The adapter finds the link id for the other person through `GET /api/links` (all pages). | F (3I.2C) |
| Linking does not grant sharing | Accept D54. Sharing is per journey: the FD40 default and the J02 switch become a `journey_progress` consent when a trip starts (backend Phase 7). | B (Phase 7) |
| T10 consent screen | Keep T10 as the approval step and reword it so the caretaker sees a trip only when the traveller shares that trip. | S → F (L1) |

### Profiles and preferences

| Mismatch | Resolution | Who |
|---|---|---|
| Profile fields | `id`, `role`, `displayName`, `email`, `mobile` map to `SignedInAccount` (identifier = email or mobile). Only the display name could be edited; the app offers no editing yet (FD43). | F (3I.2C) |
| Contact information and D52 | Calling needs the other side's number, which D52 keeps out of link replies. Recommended: a consented, link-checked contact endpoint. Until then the app says "no phone number" in backend mode. | S + B (P1) |
| Device-wide vs account preferences | Keep device-wide; also save to the account when changed while signed in; apply account values only when the phone has none. | S → F (P2) |
| Default journey sharing | Add `journeySharingDefault` to the preferences API, or keep it on the phone. | S + B (P3) |
| SMS preference | `smsUpdatesEnabled` maps directly; the wording still says no SMS is sent. `audioGuidanceEnabled` has no app setting and is left unchanged. | F (3I.2C) |

### Other services

| Mismatch | Resolution | Who |
|---|---|---|
| Saved-place types | Add an explicit place kind (`home`, `centre`, `market`, `other`) to the places API; keep `image_ref` for artwork. | B (Phase 6) |
| Place requests | Migrate `place_requests` and add send, incoming list and resolve. | B (Phase 6) |
| Route and step types | `walk` → walk to stop or walk to destination, by position; `alight` → get off; `arrive` → arrival; `wait` → a waiting step; `less_walking` → less walking; the instruction follows the app language. Verified routes only. | B (Phase 6) + F |
| Journey lifecycle | Events with idempotency keys; `delayed` → `delay_reported`; `waiting` stays in the app; read your own active journey to resume after a restart. | B (Phase 7) + F |
| Alerts outside a journey | Allow `alerts.journey_id` NULL for `help_request` and `lost` only. | B (migration) |
| Trip history and sharing | Travellers see their own trips; caretakers see only trips with consent; practice is never sent. | B (Phase 7) |

## 5. Recommended integration order

Decision ids refer to BACKEND_CONTRACT_DECISIONS.md. No step starts before
the backend has verified that phase's endpoints.

1. **Auth and session** (3.1, 3.2): after the Phase 4 verification and
   decisions A1–A4.
2. **Profile and preferences** (3.12): Phase 5 verification; P2 and P3.
3. **Linking** (3.4): Phase 5 verification; L1 and L2. Contact (3.11) stays
   `ContactNoNumber` until P1.
4. **Places, then place requests** (3.5, 3.6): Phase 6 endpoints and the
   `place_requests` migration.
5. **Routes** (3.7): verified data only.
6. **Journeys, consent and history** (3.8, 3.9, 3.14): Phase 7.
7. **Alerts** (3.10): Phase 9, after the nullable `journey_id` change.
8. **Notifications and SMS** (3.13): last; needs approvals.

Each step:
- puts one API-backed service behind the existing interface;
- adds contract tests against a **local** backend (never production);
- keeps the mock for widget tests;
- adds an EN/NE string for every new error.

## 6. Blockers

- No physical-device run of any build (C-1).
- Verified route data (H-1).
- Backend verification of Phases 4 and 5. Phases 6–9 are not started.
- Decisions A1–A4, L1, P1 and P3, and the nullable `alerts.journey_id`.
- Native Nepali review, human safety review and artwork approval (pending).

## 7. Session design (3I.2B, FD45)

Implemented as tested foundation code. **Not wired into the app**: prototype
mode keeps FD29, the in-memory session.

| Concern | Design |
|---|---|
| Access token | In memory, and in secure storage inside the session record. Sent as `Authorization: Bearer`. Refreshed 30 s before `accessTokenExpiresIn` runs out, or once after a 401. |
| Refresh token | Only in `SecureTokenStore` (flutter_secure_storage, Android Keystore). Never in SharedPreferences, logs or analytics. |
| Storage shape | One JSON record under `auth_session` (access token and expiry, refresh token and expiry, user id, role), so both tokens are written and deleted together. A damaged record is deleted, not trusted. The 1C.7 `auth_access_token` key is deleted with it. |
| Restart | `AuthSessionManager.restore()` drops a session whose 30-day refresh lifetime has ended. The caller then confirms with `GET /api/auth/me` before showing account data (decision A4). |
| Expiry | The access token lasts 15 minutes, worked out from `accessTokenExpiresIn` and the phone clock. The absolute session end is `refreshTokenExpiresAt`. |
| Rotation | Every refresh saves the new pair before it is used. A reply for a different user or role ends the session. |
| Concurrent requests | One refresh at a time (single flight). Requests that fail with the old token retry with the new one without refreshing again, so a rotated token is never reused (reuse revokes the family). |
| Loops | Each request retries once. A second 401 after a fresh refresh ends the session. The refresh call is never authenticated and never retried. |
| Invalidation | 401 `REFRESH_TOKEN_INVALID` (expired, reused, logout elsewhere, disabled) ends the session: tokens are deleted and `onEnded(revoked)` is called. A network failure while refreshing keeps the session and fails only that request. |
| Sign-out | Forget the tokens in memory at once, call `POST /api/auth/logout` with the session's own token (best effort), then delete local storage, even offline. |
| Account data | On any session end the app must clear in-memory account state (`SessionState`, chosen traveller, journey) and return to Welcome. Per-account preferences stay keyed by account id (FD43) and are never shown to another account. |
| Expired or revoked session on screen | The localized `apiErrorSignInAgain` message, then sign-in. No technical detail. |

## 8. API foundation (3I.2B)

- **`ApiClient`** (Dio):
  - JSON request and reply, `Accept: application/json`;
  - timeouts: 10 s to connect, 15 s to send or receive;
  - only the `{ success: true }` envelope counts as data;
  - authenticated calls go through the session manager;
  - a `bearer` option sends a token without refresh (for logout);
  - an injectable `HttpClientAdapter` so tests never use the network;
  - no logging interceptor, and no option to turn off certificate checks.
- **`ApiFailure`** — the only failure type:
  - `ApiErrorKind`: timeout, noConnection, unauthorized, forbidden,
    notFound, conflict, invalidInput, rateLimited, serviceUnavailable,
    serviceFailed, cancelled, unknown;
  - the stable backend `code`, only when it matches the backend pattern;
  - the status and `Retry-After`;
  - never the server message, a URL or a token.
- **`apiErrorMessage`** — localized EN and NE fallback wording for every
  kind. Services still map codes to their own sealed results.
- **`AuthApi`** — `refresh`, `logout` and `tokensFrom`, written against the
  contract and run only in tests.
- **`IdentifierNormalizer`** — email and E.164, for the registration and
  login adapters.

## 9. Integration modes (3I.2B, FD45)

| Mode | Set by | Data | Address rules |
|---|---|---|---|
| `prototype` (default) | `--dart-define=SARTHI_MODE=prototype` or nothing | Session-only mocks; `isLocalOnly` true; practice labelled | Any valid URL. Release builds need HTTPS. The tester APKs keep `https://api.sarthi.invalid`. |
| `development` | `SARTHI_MODE=development` and `SARTHI_API_BASE_URL` | API services only | Never `.invalid`. HTTP only to `localhost` (debug, ADB reverse); otherwise HTTPS. |
| `production` (future) | `SARTHI_MODE=production` | API services only | Release build, HTTPS, not localhost, not `.invalid`. |

- **No silent fallback.** In `development` and `production`, a data service
  without an API implementation stops the app at start-up with a
  configuration error, instead of showing mock data. This is tested.
- **No mock presented as real.** The mocks start empty. Links say they are
  on this phone only. Practice is always labelled and never sent.
- **Testing workflow unchanged.** The 3I.2A prototype APKs and the tester
  guide still apply; the next tester build uses the same commands.
