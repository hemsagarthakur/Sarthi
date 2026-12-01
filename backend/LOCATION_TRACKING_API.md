# Phase 8 location tracking contract

Location tracking is available only in backend-connected mode during an
active or paused shared journey. A current active account link and an active
`live_location` consent for that exact journey/link are required on every
caretaker read and realtime delivery. Linking alone and historical
`journey_progress` consent do not grant location access.

## REST

- `POST /api/locations/journeys/:journeyId` — Traveller only. Body:
  `{ latitude, longitude, accuracyMetres, observedAt }`. The journey must
  belong to the caller, be active/paused and have at least one active location
  consent. Only the newest observation is retained.
- `GET /api/locations/current?travellerId=:id` — Caretaker only. Returns
  `{ journeyId, location }`, where `location` is null until the first fix.
  Unauthorized or revoked scope returns 403.

Location values use WGS84 decimal degrees, accuracy is metres, and timestamps
are ISO-8601 UTC. Coordinates are deleted when sharing ends, the journey ends,
or unlinking removes the final authorized location consent.

## Socket.IO

Use the backend base URL with websocket transport and pass a current JWT as
`auth.token`.

The Flutter location client uses an independent Socket.IO manager rather than
sharing the root manager with journey or alert subscriptions. This prevents a
screen disposing one service from disconnecting another service on the same
API host.

- Caretaker emits `location:subscribe` with `{ travellerId }`; acknowledgement
  is `{ success, journeyId, location }` or
  `{ success: false, code: "LOCATION_ACCESS_FORBIDDEN" }`.
- Traveller emits `location:update` with `{ journeyId, latitude, longitude,
  accuracyMetres, observedAt }`; acknowledgement is `{ success: true }` or
  `{ success: false, code: "LOCATION_UPDATE_REJECTED" }`.
- Authorized caretakers receive `location:update`. `location:revoked` clears a
  subscription whose access is no longer valid. Authorization is rechecked
  before every delivery.

The client treats a location older than 30 seconds as stale. It reconnects and
resubscribes after transport loss. The Traveller reports tracking as active
only after the backend acknowledges a sample; permission, service, connection
and rejected-update states remain distinct. Socket events never advance
journey steps.

## Navigation simulation

For a journey started with `navigationMode=simulation`, the Traveller may emit
`simulation:update` with `{ journeyId, stepIndex }`. The server verifies journey
ownership, mode, exact confirmed step and active sharing, then selects the
stored waypoint for that step. Client-supplied coordinates are never accepted.
The acknowledgement is idempotent for a repeated step and authorized
Caretakers receive the normal `location:update` event with `source=simulation`.

Simulation coordinates are stored in `journey_simulation_locations`, separate
from real observations in `journey_live_locations`. A real-GPS journey rejects
simulation updates, and the Flutter app does not start Geolocator or request
location permission for simulation. REST location responses include `source`
so C08 labels the marker as either Live GPS or Simulation and never presents a
simulated waypoint as the Traveller's actual location. The same active-link,
journey, consent, revocation and deletion rules apply to both sources.

## Local two-device manual test

Both Android devices must reach the same backend. For two USB devices, reverse
the port for each; otherwise use an HTTPS test backend (cleartext non-localhost
URLs are intentionally rejected).

```bash
cd backend
npm ci
npm run migrate
npm start

adb devices
adb -s <traveller-device-id> reverse tcp:3000 tcp:3000
adb -s <caretaker-device-id> reverse tcp:3000 tcp:3000

cd ../app
flutter run -d <traveller-device-id> --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
flutter run -d <caretaker-device-id> --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

Link the accounts with a fresh code, start a verified route with sharing on,
allow precise/background location and notification permissions on the traveller
device, then open Journey progress on the caretaker device. Confirm the marker
moves, background notification remains visible with the traveller screen off,
stale/connection states appear when appropriate, and turning sharing off
removes access immediately. Do not use fixture coordinates as real GPS data.

C08 derives confirmed route progress from accepted journey steps, not from a
location fix. Completed geometry is drawn in a lighter shade and remaining
geometry keeps the dark route colour. Real GPS shows both the confirmed-step
marker and a distinct actual-location marker; Simulation moves only its
explicitly labelled simulated marker between server-resolved waypoints.

## Focused verification

```bash
cd backend
npm run test:auth:setup
npm run test:locations
NODE_ENV=test DB_NAME=sarthi_auth_test npm start

cd ../app
SARTHI_RUN_LIVE_LOCATION_TESTS=true flutter test \
  test/location_live_integration_test.dart

cd ../backend
npm run test:auth:revoke
```
