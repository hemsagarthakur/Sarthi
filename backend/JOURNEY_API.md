# Journey API

Status: **Phase 7 completed and connected (28/11/2026)**

All routes require a valid bearer session and return the standard `{success,
message, ...}` envelope with `Cache-Control: no-store`. IDs are decimal strings.
Journey instructions are returned in both English and Nepali; Flutter displays
the selected language.

| Method and path | Role | Purpose |
|---|---|---|
| `POST /api/journeys` | Traveller | Start an owned active verified route with `routeId`, `shareProgress` and a UUID v4 `idempotencyKey`. |
| `GET /api/journeys/current` | Traveller/caretaker | Restore an unfinished journey. Caretakers supply `travellerId` and require an active link and active journey consent. An optional exact `journeyId` preserves an authorized terminal realtime update. |
| `POST /api/journeys/:id/events` | Traveller | Record `step_completed`, `paused`, `resumed`, `delay_reported`, `arrived` or `ended` with a UUID v4 key. Step completion also supplies `stepIndex`. |
| `PATCH /api/journeys/:id/sharing` | Traveller | Grant or revoke progress sharing for this journey and currently active caretaker links. |
| `GET /api/journeys/history` | Traveller/caretaker | Return bounded terminal history. Caretakers see only journeys whose consent remained granted until journey end. |

Starting requires an owned active verified route, active endpoint places and at
least one ordered step. Only one active/paused journey is permitted. Progress
advances exactly one stored step after traveller confirmation, and arrival is
valid only on the final step. Pause/resume, delay clearing and early ending are
validated against current state.

Event keys are globally unique. Repeating the same key for the same event
returns current state without applying it twice; conflicting reuse is rejected.
State, events, progress and consent changes are transactional. Completion or
early termination revokes active progress consent with `journey_ended`.

Responses include route summary, ordered `{en, ne}` instructions, current step,
status, consent state and UTC timestamps. Phase 7 accepts no coordinates,
device location, realtime stream, emergency alert or offline navigation.

No new migration was needed: approved migrations 009–011 already provide
`journeys`, idempotent `journey_events` and append-only
`journey_sharing_consents`. Verification creates verified routes only as
isolated test fixtures.

## Navigation mode and route-map response

Journey start additionally accepts `navigationMode` as `real_gps` or
`simulation` and persists it for the lifetime of the journey. It defaults to
`real_gps` for older clients. Journey responses include route geometry,
origin/destination coordinates and each step's waypoint coordinate so both
Traveller restoration and authorized Caretaker monitoring render the same
confirmed route immediately.

Simulation changes only the reported position source. Traveller-confirmed
journey events, idempotency, lifecycle transitions and sharing consent remain
the Phase 7 authority; simulated movement cannot advance a journey by itself.
Real GPS and simulation records are stored separately and a journey cannot
switch modes after it starts.

Authorized Caretakers may emit `journey:subscribe` for an actively linked
Traveller. Start, progress, lifecycle and sharing commits publish a
`journey:changed` invalidation only when that Caretaker is still authorized for
the affected journey. Flutter then reloads `GET /api/journeys/current`; it also
refreshes after Socket.IO reconnection to reconcile missed events. The REST
response remains authoritative and the existing Check Again action remains a
manual fallback.

`journey:changed` includes both `travellerId` and `journeyId`. C08 uses the
exact ID for the final completed/ended invalidation because the normal current
query intentionally returns no terminal journey. Exact retrieval is restricted
to the owning Traveller or an actively linked Caretaker whose journey-progress
consent was active until the journey ended; it is not a general history bypass.
The Flutter journey client uses its own Socket.IO manager, resubscribes after
reconnect, refreshes REST on connect, and performs a ten-second REST refresh
only while that realtime connection is unavailable.
