# Destination and transport-route API contract

Status: **Phase 6 Completed and connected; navigation configuration enhanced (30/11/2026)**

All endpoints use JSON, require `Authorization: Bearer <accessToken>`, validate
the referenced active authentication session, and return `Cache-Control:
no-store`. The authentication contract in [AUTH_API.md](AUTH_API.md) and active
link rules in [PROFILE_LINKING_API.md](PROFILE_LINKING_API.md) apply.

IDs are JSON strings. List endpoints use bounded keyset pagination with
`limit` (default 20, range 1–50), optional `afterId`, and a nullable
`nextAfterId` response. Caretakers must send `travellerId` for traveller-scoped
lists/creates; travellers omit it or send their own ID.

Phase 6 does not accept coordinates or image references. It does not call a
mapping, routing or public-transport service and does not create or publish
route data.

## Destination object

```json
{
  "id": "101",
  "travellerId": "42",
  "name": "Library",
  "address": "Bhrikutimandap",
  "createdAt": "2026-11-27T10:00:00.000Z",
  "updatedAt": "2026-11-27T10:00:00.000Z"
}
```

Only active destinations are returned. A traveller may access only their own.
A caretaker requires the exact active relationship to that traveller; mutation
transactions lock and recheck it.

## `POST /api/destinations`

Roles: traveller or actively linked caretaker.

Traveller request:

```json
{ "name": "Library", "address": "Bhrikutimandap" }
```

Caretaker request:

```json
{
  "travellerId": "42",
  "name": "Library",
  "address": "Bhrikutimandap"
}
```

`name` is required and limited to 100 Unicode code points. `address` is
optional/null and limited to 255. Unknown fields—including coordinates and
image references—return HTTP 422 `VALIDATION_ERROR`.

Success: HTTP 201, message `Destination created`, with `destination`.

## `GET /api/destinations`

Roles: traveller or actively linked caretaker.

```text
GET /api/destinations?travellerId=42&limit=20&afterId=100
```

Travellers do not need `travellerId`; caretakers do. Success: HTTP 200 with
`items` and `nextAfterId`. Only active records in the authorized traveller
scope are returned.

## `GET /api/destinations/search`

Roles: traveller or actively linked caretaker.

```text
GET /api/destinations/search?travellerId=42&q=library&limit=20
```

Search text is required, limited to 100 Unicode code points and matched
case-insensitively against name/address only inside the authorized traveller
scope. It is not a global people/place search. Success: HTTP 200 with the same
paginated shape; no matches is a valid empty `items` array.

## `PATCH /api/destinations/:destinationId`

Roles: owning traveller or active linked caretaker. Send at least one field:

```json
{ "name": "Community Library", "address": null }
```

`null` clears the address. Traveller ownership cannot change. Success: HTTP
200 with the updated `destination`. Inaccessible/inactive records return HTTP
404 `DESTINATION_NOT_FOUND`.

## `POST /api/destinations/:destinationId/remove`

Roles: owning traveller or active linked caretaker. Body must be empty.

Success: HTTP 200.

```json
{
  "success": true,
  "message": "Destination removed",
  "destination": {
    "id": "101",
    "status": "removed",
    "retiredOrDeactivatedRouteCount": 2
  }
}
```

Removal is a transactionally protected soft removal. Verified active routes
using the destination become inactive/retired; draft routes become inactive.
Route rows and ordered steps are never deleted, so a journey already referring
to a route retains its historical navigation input. Public route discovery no
longer exposes those versions. Re-removal returns HTTP 409
`DESTINATION_NOT_ACTIVE`.

## Targeted place requests

The traveller selects one active relationship. Only that caretaker may see or
fulfil the request. The request remains historical after fulfilment or
cancellation.

### `POST /api/destination-requests`

Role: traveller only.

```json
{
  "travellerCaretakerLinkId": "12",
  "requestText": "Please add the library near the centre"
}
```

The relationship is locked and rechecked as active. `requestText` is required
and limited to 255 Unicode code points. Success: HTTP 201 with `placeRequest`.
An inaccessible/inactive target returns HTTP 404 `LINK_NOT_FOUND`.

### `GET /api/destination-requests`

Roles: traveller or targeted active caretaker.

```text
GET /api/destination-requests?status=pending&limit=20&afterId=80
```

`status` defaults to `pending` and supports `pending`, `fulfilled` or
`cancelled`. Travellers receive their own requests. A caretaker receives only
requests targeting their exact currently active relationship; no other linked
caretaker can see them. Success: HTTP 200 with `items` and `nextAfterId`.

Example item:

```json
{
  "id": "81",
  "travellerId": "42",
  "travellerCaretakerLinkId": "12",
  "requestText": "Please add the library near the centre",
  "status": "pending",
  "fulfilledDestinationId": null,
  "cancellationReason": null,
  "createdAt": "2026-11-27T10:00:00.000Z",
  "fulfilledAt": null,
  "cancelledAt": null,
  "traveller": {
    "id": "42",
    "displayName": "Example Traveller",
    "role": "traveller"
  },
  "targetedCaretaker": {
    "id": "51",
    "displayName": "Example Caretaker",
    "role": "caretaker"
  }
}
```

### `POST /api/destination-requests/:placeRequestId/cancel`

Role: requesting traveller only. Body must be empty. Success: HTTP 200 with the
cancelled `placeRequest` and `cancellationReason=traveller_cancelled`.

Only pending requests can be cancelled. Fulfilled or already-cancelled requests
return HTTP 409 `PLACE_REQUEST_NOT_PENDING`.

### `POST /api/destination-requests/:placeRequestId/fulfill`

Role: specifically targeted caretaker only.

```json
{ "name": "Library", "address": "Bhrikutimandap" }
```

The service reads the target, locks/rechecks that exact relationship, locks the
request, verifies `pending`, creates the destination and marks the request
fulfilled in one transaction. Concurrent, duplicate and post-cancellation
fulfilment cannot create a second place. Success: HTTP 200 with both
`placeRequest` and `destination`.

An unauthorized caretaker receives HTTP 404 `PLACE_REQUEST_NOT_FOUND`.
Fulfilled/cancelled requests return HTTP 409 `PLACE_REQUEST_NOT_PENDING`.

Unlinking automatically cancels all pending requests for that relationship
with `cancellationReason=link_unlinked` in the unlink transaction. Re-linking
does not reopen them. Historical rows remain stored.

## Verified route options

Route APIs are read-only. There is no traveller/caretaker publication endpoint.
Every query requires all of the following:

- route `active = true`;
- `verification_status = verified` and recorded provenance/time;
- active origin and destination owned by the same traveller;
- authenticated traveller ownership or an active caretaker relationship.

Draft, inactive and retired versions—including every Phase 2.3 demonstration
route—are never returned.

### `GET /api/routes`

```text
GET /api/routes?travellerId=42&originPlaceId=100&destinationPlaceId=101&limit=20
```

Roles: owning traveller or active linked caretaker. `originPlaceId` and
`destinationPlaceId` are required. Success: HTTP 200 with `items` and
`nextAfterId`.

```json
{
  "success": true,
  "message": "Route options retrieved",
  "items": [],
  "nextAfterId": null
}
```

An empty list is the required response when no verified option exists. The API
does not invent an easy/fast option, travel time, schedule or service
availability. When verified data exists, `routeType` uses schema values
`easiest`, `fastest` or `less_walking`. Flutter may localize these as Easy,
Fast and Less walking.

Stored `estimatedMinutes` is nullable and is only an estimate—not a live arrival
or availability claim. `transportSummary` is nullable. `verificationSource`
and `verifiedAt` accompany every exposed option.

### `GET /api/routes/:routeId`

Roles: owning traveller or active linked caretaker. Only a currently verified,
active version is addressable. Success: HTTP 200 with `route` and ordered
bilingual `steps`:

```json
{
  "success": true,
  "message": "Route details retrieved",
  "route": {
    "id": "201",
    "travellerId": "42",
    "routeType": "easiest",
    "displayName": "Verified route to the library",
    "estimatedMinutes": null,
    "transportSummary": null,
    "version": 2,
    "verificationStatus": "verified",
    "verificationSource": "Reviewed local route record",
    "verifiedAt": "2026-11-27T09:00:00.000Z",
    "steps": [
      {
        "id": "301",
        "sequence": 1,
        "stepType": "walk",
        "instructionEn": "Walk to the familiar stop.",
        "instructionNe": "परिचित बिसौनीसम्म हिँड्नुहोस्।",
        "landmarkName": "Familiar stop"
      }
    ]
  }
}
```

The example describes the response shape, not verified project data. No route
matching the example is inserted by Phase 6. Unavailable, draft, inactive,
retired, unauthorized or step-less routes return HTTP 404
`ROUTE_NOT_AVAILABLE` without revealing which condition failed.

## Common errors and limitations

| Status | Code | Meaning |
|---|---|---|
| 403 | `OWNERSHIP_FORBIDDEN` | Traveller attempted another traveller's scope. |
| 404 | `TRAVELLER_SCOPE_NOT_FOUND` | Caretaker lacks the required active relationship. |
| 404 | `DESTINATION_NOT_FOUND` | Destination absent, inactive or outside scope. |
| 404 | `PLACE_REQUEST_NOT_FOUND` | Request absent or not visible to the caller. |
| 404 | `ROUTE_NOT_AVAILABLE` | No exposed verified route details. |
| 409 | `DESTINATION_NOT_ACTIVE` | Destination was already removed. |
| 409 | `PLACE_REQUEST_NOT_PENDING` | Request cannot be cancelled/fulfilled again. |
| 409 | `PLACE_REQUEST_CONFLICT` | Concurrent request state change won. |
| 422 | `VALIDATION_ERROR` | Body, field, ID, status or pagination input invalid. |

External maps/routing/transit feeds, route verification/publishing, route
authoring, journey execution, GPS, realtime tracking, notifications and safety
features remain outside Phase 6. The isolated MySQL/Supertest feature suite
verifies this contract, and Flutter backend mode uses it without mock fallback.

## Navigation configuration enhancement

The later navigation enhancement keeps the Phase 6 ownership and active-link
rules while extending saved destinations with `placeKind` (`home`, `work`,
`market`, or `custom`), destination coordinates, and a route configuration.
The route configuration records a named saved origin, `traveller_current`, or
an explicit `map_point` with `originPoint`, plus `walking` or `walking_bus`. Walking + Bus
requires exact boarding and exit coordinates; it does not infer a service,
schedule, or stop. Hidden current-origin snapshots are never returned in the
normal destination list.

`POST /api/destinations` and `PATCH /api/destinations/:destinationId` accept
the complete configuration. Existing name/address-only requests remain valid.

Every configured destination uses a caretaker-supplied short name. When a
caretaker submits the same normalized short name, place kind and destination
coordinates with the other configured route type, `POST` updates that existing
destination and adds/replaces only that route type. The response therefore
keeps one destination ID with both verified `walking` and `walking_bus` routes.
The same short name at different coordinates is rejected with HTTP 409
`DESTINATION_NAME_TAKEN`; the caretaker must choose a distinguishing name.
Ordinary `PATCH` route regeneration still retires the destination's previous
generated route set so changed coordinates cannot leave stale alternatives.
Home, Work, Market and custom places all use the same route configuration.
Work and Market prefer active Home as their initial Flutter selection; Home
prefers Work, Market or another named saved place and may instead use current
GPS or a map-selected origin. The configured Home coordinates remain the
destination.

`POST /api/routes/preview` is restricted to an actively linked Caretaker. It
generates a preview without publishing it. Confirming the Add/Edit Place form
persists the selected configuration and generated verified route. Generated
responses include route geometry, distance, duration estimate, waypoint
coordinates, and ordered English/Nepali instruction cards.

`POST /api/routes/:routeId/current-origin` is Traveller-only. It accepts the
device coordinate obtained after the Traveller selects Real GPS navigation and
grants permission. The service verifies ownership and that the destination is
configured for a current-location origin, creates a hidden origin snapshot,
and returns a newly generated route to the same destination. Saving the
Caretaker configuration never reads or stores the Traveller's current GPS.

Pedestrian geometry is generated with Valhalla pedestrian costing. The
development default is the public FOSSGIS demo endpoint and can be replaced
with `PEDESTRIAN_ROUTING_URL`; production should use a controlled endpoint.
Network/routing failure is returned honestly and does not create a route.

Development-only demonstration data is managed separately from genuine route
records:

```bash
cd backend
npm run fixture:navigation -- setup --traveller-id 5
npm run fixture:navigation -- verify --traveller-id 5
npm run fixture:navigation -- cleanup --traveller-id 5
```

The guarded fixture creates visibly labelled Demo Home, Demo Work and Demo
Market configurations, one Walking route and one Walking + Bus route. It is
refused outside development and cleanup does not delete journey history.

## Realtime destination invalidation

An authenticated Socket.IO client emits `destinations:subscribe` with a
decimal-string `travellerId`. Travellers may subscribe only to themselves;
Caretakers require an active link. Successful add, edit, remove and place-
request fulfilment commits emit `destinations:changed` to currently authorized
subscribers. The event contains only the Traveller ID and tells Flutter to
reload the REST list. Clients resubscribe and perform the same refresh after
reconnection so missed events do not leave stale dashboard state.

## Map tile delivery for backend-connected clients

`GET /api/map-tiles/:z/:x/:y` proxies only valid zoom 0–19 slippy-map
coordinates to the fixed OpenStreetMap tile origin. The service sends an
identifying Sarthi user agent, aborts slow requests, rejects non-image or
oversized responses, and caches requested tiles for seven days. It never accepts an
upstream URL from the client. Flutter development and hosted-backend modes use
this endpoint so ADB-reversed emulators can load street context through the
same reachable API.
