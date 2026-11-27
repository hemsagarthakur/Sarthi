# Frontend-to-backend handover

Prepared 27/11/2026 for the integration phases. It replaces the backend part of
[BACKEND_INTEGRATION_READINESS.md](BACKEND_INTEGRATION_READINESS.md), which was
written against `b3b859b` and is **now out of date for profiles, preferences
and linking**.

| | Revision inspected (read-only) |
|---|---|
| Frontend | `feature/frontend` at `1600735` (Phase 3I.2A, FD44) |
| Backend | `main` at **`a321be0`** "feat: implement profiles and caretaker account linking" |
| Backend sources | `backend/AUTH_API.md`, `backend/PROFILE_LINKING_API.md`, `backend/src/app.js`, `backend/src/routes/*.js`, `database/migrations/001–016`, `database/DATA_DICTIONARY.md`, root `docs/DECISIONS.md` (D52–D55), `docs/DEVELOPMENT_PLAN.md` |

No backend file was changed and no server was contacted. **Nothing here is an
endpoint proposal.** Where no contract exists, the document lists only what the
frontend needs; the backend phase designs the API.

## 1. Endpoint status at `a321be0`

**Implemented** (mounted in `app.js`, documented):

| Area | Endpoints | Backend status |
|---|---|---|
| Health | `GET /api/health`, `GET /api/ready` | Phase 1 |
| Auth (Phase 4) | `POST /api/auth/register`, `/login`, `/refresh`, `/logout`, `/logout-all`; `GET /api/auth/me` | Implemented |
| Profile (Phase 5) | `GET`/`PATCH /api/profile`; `GET`/`PATCH /api/profile/preferences` | **Implemented — automated verification and Flutter integration pending** |
| Linking (Phase 5) | `POST /api/links/codes`; `POST /api/links/requests`; `GET /api/links/requests/pending`; `POST /api/links/requests/:id/approve` \| `/decline` \| `/cancel`; `GET /api/links`; `POST /api/links/:linkId/unlink` | Same as profile |

**Planned only** (DEVELOPMENT_PLAN.md; no route, no contract):

| Phase | Area |
|---|---|
| 6 | Places, place requests, routes (verified data) |
| 7 | Journeys, steps, progress |
| 8 | GPS, Socket.IO monitoring (the app has no GPS; `live_location` must stay unused) |
| 9 | Help contact, alerts, safe fallbacks |
| 10 | Offline (SQLite) |
| Deferred (AUTH_API.md) | Password recovery, email/SMS delivery, contact verification |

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
  only. Transport failures go through `ApiClient.classifyError` →
  `ApiErrorKind` → `apiErrorMessage` (3I.2A). Never show server messages,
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

## 4. Decisions needing coordination

| # | Decision | Owner |
|---|---|---|
| 1 | Password minimum: backend 15 vs app 8; accessibility for the primary users | Student + backend |
| 2 | Mobile normalization: accepted local formats and conversion to E.164 `+977…` | Student + backend |
| 3 | Session restore and refresh (FD29 sign-out on restart vs stored refresh token) | Frontend (contract exists) |
| 4 | Nullable `alerts.journey_id` or a separate assistance table | Backend schema |
| 5 | Sharing default: preference column or device-local | Backend + student |
| 6 | T10 at linking vs per-journey consent only | Student + backend |
| 7 | Contact numbers for linked accounts (D52 forbids them in link responses) | Student + backend |
| 8 | Place kind vs `image_ref` | Backend (Phase 6) |
| 9 | Route step and status mapping; verified route data provenance | Backend + data collection |
| 10 | Device-wide vs per-user language and text size | Student |
| 11 | 429 rate-limit result for linking in the app | Frontend |
| 12 | Missing endpoints: password recovery, places, place requests (table), routes, journeys/events, consent, alerts, history, delivery | Backend phases 6–9 |

## 5. Recommended integration order

1. **Auth and session** (3.1, 3.2) — contracts exist; resolve decisions 1–3
   first.
2. **Profile and preferences** (3.12) — contract exists; decision 10.
3. **Linking** (3.4) — contract exists; after the backend Phase 5
   verification gate; decisions 6, 7, 11. Contact (3.11) stays
   `ContactNoNumber` until decision 7.
4. **Places, then place requests** (3.5, 3.6) — after Phase 6 endpoints and
   the `place_requests` migration.
5. **Routes** (3.7) — only with verified data.
6. **Journeys, consent and history** (3.8, 3.9, 3.14) — Phase 7.
7. **Alerts** (3.10) — Phase 9, after decision 4.
8. **Notifications and SMS** (3.13) — last; needs approvals.

Each step: one API-backed service behind the existing interface, contract
tests against a **local** backend (never production), the mock kept for widget
tests, and an EN/NE string for every new error.

## 6. Blockers

- No physical-device run of any build (C-1).
- Verified route data (H-1).
- Decisions 1, 2, 4, 6 and 7 above.
- Backend Phase 5 is not yet verified; Phases 6–9 not started.
- Native Nepali review, human safety review, artwork approval (pending).
