# Profile and account-linking API contract

Status: **Phase 5 Completed and connected (28/11/2026)**

All endpoints use JSON, require `Authorization: Bearer <accessToken>`, validate
the referenced active refresh session, and return `Cache-Control: no-store` and
`Pragma: no-cache`. The shared authentication errors in [AUTH_API.md](AUTH_API.md)
apply. IDs are JSON strings because MySQL uses unsigned `BIGINT` values.

Email, mobile, role, activation and verification are not mutable profile fields.
Changing contact identifiers remains deferred until genuine contact
verification exists. Linked-account list responses expose only IDs, display
names, roles and relationship metadata. A separate active-link-checked endpoint
supports Traveller-initiated calls to a linked Caretaker without adding contact
data to relationship listings.

## Pagination

Pending requests and active links use bounded keyset pagination:

```text
?limit=20&afterId=123
```

`limit` defaults to 20 and must be 1–50. Omit `afterId` for the first page. A
response contains `items` and `nextAfterId`; a null cursor means there is no
next page.

## `GET /api/profile`

Roles: traveller or caretaker.

Success: HTTP 200.

```json
{
  "success": true,
  "message": "Profile retrieved",
  "profile": {
    "id": "42",
    "role": "traveller",
    "displayName": "Example Name",
    "email": "person@example.com",
    "mobile": null,
    "accountStatus": "active",
    "activatedAt": "2026-11-27T10:00:00.000Z",
    "contactVerified": false,
    "verifiedAt": null
  }
}
```

## `PATCH /api/profile`

Roles: traveller or caretaker. Only `displayName` is accepted.

```json
{ "displayName": "Updated Name" }
```

Success: HTTP 200 with the complete profile object. Unknown fields, empty names,
control characters and names above 100 Unicode code points return HTTP 422
`VALIDATION_ERROR`.

## `GET /api/profile/preferences`

Roles: traveller or caretaker. Success: HTTP 200.

```json
{
  "success": true,
  "message": "Preferences retrieved",
  "preferences": {
    "locale": "en",
    "largeTextEnabled": false,
    "audioGuidanceEnabled": true,
    "smsUpdatesEnabled": false
  }
}
```

`smsUpdatesEnabled` is a preference only; it does not claim SMS delivery.
Device UI must still respect Android system text scaling independently of
`largeTextEnabled`.

## `PATCH /api/profile/preferences`

Roles: traveller or caretaker. Send at least one field; omitted fields remain
unchanged.

```json
{
  "locale": "ne",
  "largeTextEnabled": true,
  "audioGuidanceEnabled": true,
  "smsUpdatesEnabled": false
}
```

`locale` is `en` or `ne`; the other fields are booleans. Success: HTTP 200 with
the complete preference object. Invalid or unknown fields return HTTP 422
`VALIDATION_ERROR`.

## Link-code format and handling

The Figma `SAR-4827` value is illustrative only. The backend returns codes in
this format:

```text
SAR-482913
```

The six random digits (one million possible codes, D64) are easy to read aloud
and type. Flutter should display and share the exact formatted value, but entry
is accessibility-tolerant: the API accepts lowercase or uppercase, ignores
optional ASCII hyphens and whitespace, and accepts the digits without `SAR`.
For example, `sar-482913`, `SAR 482 913` and `482913` normalize identically.
Single use, the ten-minute lifetime, traveller approval and the submission rate
limit keep the shorter code safe.

Only an HMAC-SHA-256 digest is stored. `LINK_CODE_HMAC_SECRET` is a separate
ignored base64url secret decoding to at least 32 random bytes and must differ
from `JWT_ACCESS_SECRET`. Raw codes must never be logged, cached, placed in
analytics or persisted by Flutter after use.

Codes expire exactly ten minutes after creation and are single-use. Generating
a replacement revokes the traveller's previous unused codes, but consumed codes
and existing pending requests are unchanged. A code is marked consumed only
after its connection-request row is successfully inserted in the same database
transaction; any failure rolls back both operations.

## `POST /api/links/codes`

Role: traveller only. Body must be empty.

Success: HTTP 201. The raw code is returned only here.

```json
{
  "success": true,
  "message": "Link code created",
  "linkCode": {
    "code": "SAR-482913",
    "expiresAt": "2026-11-27T10:10:00.000Z",
    "expiresInSeconds": 600
  }
}
```

Local rate limit: five generation attempts per traveller per hour. A limited
request returns HTTP 429 `LINK_CODE_GENERATION_RATE_LIMITED` and `Retry-After`.

## `POST /api/links/requests`

Role: caretaker only.

```json
{ "code": "sar 7k3m p9q2" }
```

Success: HTTP 201.

```json
{
  "success": true,
  "message": "Connection request created",
  "linkRequest": {
    "id": "81",
    "status": "pending",
    "traveller": {
      "id": "42",
      "displayName": "Example Traveller",
      "role": "traveller"
    },
    "linkingGrantsJourneySharing": false,
    "linkingGrantsLocationSharing": false
  }
}
```

Unknown, malformed, expired, revoked and consumed codes return the same HTTP
400 `LINK_CODE_INVALID`. An active relationship returns HTTP 409
`LINK_ALREADY_ACTIVE`; an existing pending pair returns HTTP 409
`LINK_REQUEST_ALREADY_PENDING`. Database uniqueness races return HTTP 409
`LINK_REQUEST_CONFLICT`. No rejected request consumes the code.

Local rate limits are five invalid-code failures per caretaker and 20 total
submission attempts per IP in 15 minutes. A limited request returns HTTP 429
`LINK_CODE_SUBMISSION_RATE_LIMITED` with `Retry-After`.

## `GET /api/links/requests/pending`

Roles: traveller or caretaker. Travellers receive only their incoming pending
requests; caretakers receive only their outgoing pending requests. Success:
HTTP 200.

```json
{
  "success": true,
  "message": "Pending connection requests retrieved",
  "items": [
    {
      "id": "81",
      "status": "pending",
      "requestedAt": "2026-11-27T10:01:00.000Z",
      "otherAccount": {
        "id": "51",
        "displayName": "Example Caretaker",
        "role": "caretaker"
      },
      "linkingGrantsJourneySharing": false,
      "linkingGrantsLocationSharing": false
    }
  ],
  "nextAfterId": null
}
```

## Request decisions

All request-decision bodies must be empty. An inaccessible request returns HTTP
404 `LINK_REQUEST_NOT_FOUND`; a request already decided/cancelled returns HTTP
409 `LINK_REQUEST_NOT_PENDING`.

### `POST /api/links/requests/:requestId/approve`

Role: the request's traveller only. Success: HTTP 200 with `link`.

Approval creates an active relationship or reactivates its retained historical
row. Reactivation always requires this fresh approved request and updates the
latest approval reference. It never reopens historical sharing consents.

### `POST /api/links/requests/:requestId/decline`

Role: the request's traveller only. Success: HTTP 200 with a `linkRequest`
whose status is `declined`.

### `POST /api/links/requests/:requestId/cancel`

Role: the caretaker who created the request. Success: HTTP 200 with a
`linkRequest` whose status is `cancelled`.

## `GET /api/links`

Roles: traveller or caretaker. Returns only active relationships involving the
authenticated user, with bounded pagination and minimal counterpart data.

```json
{
  "success": true,
  "message": "Linked accounts retrieved",
  "items": [
    {
      "id": "12",
      "status": "active",
      "approvedAt": "2026-11-27T10:05:00.000Z",
      "otherAccount": {
        "id": "51",
        "displayName": "Example Caretaker",
        "role": "caretaker"
      },
      "linkingGrantsJourneySharing": false,
      "linkingGrantsLocationSharing": false
    }
  ],
  "nextAfterId": null
}
```

An active account link never independently grants journey-progress or GPS
access. Those permissions require separate active, scoped consent.

## `GET /api/links/:otherId/contact`

Role: traveller only. Returns the saved phone number of the specified active,
linked caretaker, or `null` when that caretaker has no saved number.

```json
{
  "success": true,
  "message": "Linked caretaker contact retrieved",
  "contact": { "phoneNumber": "+9779898000000" }
}
```

The endpoint is limited to the authenticated traveller's active links. It does
not expose a traveller's number, grant journey or location sharing, place a
call, or report that a call was answered. Unknown, unlinked and inactive
relationships return HTTP 404 `LINK_NOT_FOUND`.

## `POST /api/links/:linkId/unlink`

Roles: either party to the active relationship. Body must be empty.

Success: HTTP 200.

```json
{
  "success": true,
  "message": "Accounts unlinked",
  "link": {
    "id": "12",
    "status": "unlinked",
    "revokedConsentCount": 2,
    "cancelledPlaceRequestCount": 1,
    "linkingGrantsJourneySharing": false,
    "linkingGrantsLocationSharing": false
  }
}
```

The relationship, every active `journey_progress` or `live_location` consent,
and every pending targeted place request are revoked/cancelled atomically.
Consent rows record `link_unlinked`; place requests record the same lifecycle
reason and remain as history. Link requests, relationship history and consent
intervals are retained. No raw GPS table exists in Phase 5. Re-linking later
does not restore consent or cancelled place requests. A non-participant receives
HTTP 404 `LINK_NOT_FOUND`; an already inactive relationship returns HTTP 409
`LINK_NOT_ACTIVE`.

## Production limitations

The link-code generation/submission limiters are process-local and approved
only for single-instance local development. Production or multi-instance
deployment requires shared persistent counters, trusted-proxy configuration
and operational monitoring. Live GPS, Socket.IO subscriptions, journey
execution and consent-based contact-number sharing are not implemented by Phase 5.
The isolated MySQL/Supertest feature suite verifies this contract, and Flutter
backend mode uses it without mock fallback.
