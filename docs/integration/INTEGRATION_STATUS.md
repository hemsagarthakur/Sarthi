# SARTHI integration status

Status date: 28/11/2026

## Completed and verified in this checkpoint

- Combined the complete frontend branch with backend `main` on the isolated
  `integration/sarthi` branch and worktree.
- Preserved both original branches/worktrees and full commit history.
- Preserved frontend mock behavior, practice-mode isolation, debug-only tools,
  accessibility implementation, backend/database code and historical records.
- Passed Flutter format, analysis, 570 tests and the debug APK build.
- Passed 73 existing backend tests, lockfile installs and zero-vulnerability
  npm audits.
- Verified all 17 migrations, the live schema, restricted runtime grants, 47
  fictional seed records, database connectivity and runtime health/readiness.

## Implemented but not fully verified

- Backend Phase 4: registration, login, token refresh/rotation, logout and
  authenticated user lookup.
- Backend Phase 5: self-profile/preferences and traveller–caretaker linking.
- Backend Phase 6: destination CRUD/search, targeted place requests and
  read-only verified-route discovery.

These phases have no dedicated feature endpoint suites yet. The 73 passing
backend tests are foundation/database/readiness tests, not Phase 4–6 acceptance
coverage. No frontend feature is connected to these endpoints.

## Remaining development

- Add Phase 4–6 backend contract, authorization and concurrency tests.
- Approve the open contract decisions in `INTEGRATION_PLAN.md`.
- Implement Flutter API adapters in the documented sequence; do not silently
  fall back to mocks in backend modes.
- Implement backend Phase 7 journeys/consent/history, Phase 8 GPS/realtime,
  Phase 9 alerts/safety, and later offline/notification/deployment work.
- Obtain and publish only verified Nepal route data.

## Manual verification and known limitations

- No Android device/emulator was connected during this checkpoint.
- The combined app was not launched on a phone and does not communicate with
  the backend yet.
- Prototype links, places, journeys and alerts remain session-only mock data.
- Password recovery, production registration/contact verification, SMS/push
  delivery and consent-based phone-number access remain unavailable.
- Four development routes are inactive fictional drafts and are never returned
  by the verified-route API.
- Nepali review, TalkBack/largest-font checks, TTS/dialler checks, artwork
  licensing decisions and human safety validation remain manual gates.

## Next recommended checkpoint

Verify the Phase 4 authentication contract with dedicated backend tests and
obtain decisions A1–A4. After approval, connect only authentication and secure
session restoration in Flutter, test it against an isolated local database and
run it on the real Android device. Do not start broader service integration
until that checkpoint passes.
