# SARTHI integration status

Status date: 28/11/2026

## Completed and verified through Phase 6

- The complete frontend and backend remain combined on the isolated
  `integration/sarthi` branch with original history preserved.
- Phase 4 authentication is connected: registration, separate sign-in,
  refresh, `/me` restoration and logout use secure sessions.
- Phase 5 is connected: self-profile/display-name changes, supported account
  preferences, real linking codes, request decisions, multiple relationships
  and unlinking use the backend. Linking never grants journey sharing.
- Phase 6 is connected: scoped destination management, selected-caretaker
  place requests, atomic fulfilment/cancellation and verified-route discovery
  use the backend. No verified route produces an honest empty state.
- Prototype mode remains entirely mock based. Backend-connected mode never
  falls back to mock data; Phase 7+ services remain explicitly unavailable.

## Verification evidence

- Flutter: formatting, clean analysis, 573 ordinary tests and two separately
  enabled live HTTP tests passed.
- Backend: 73 regression, 17 auth acceptance and 10 Phase 5/6 acceptance tests
  passed. The high-severity npm audit reported zero vulnerabilities.
- Live integration: a Flutter → Express → isolated MySQL workflow passed for
  two accounts, profile/preferences, linking, destination changes, atomic
  request fulfilment, session restoration, access rejection and unlinking.
- Database: all 17 migrations, file/live checksums, 161 columns, 82 indexes,
  36 foreign keys, 36 checks and restricted runtime privileges passed.
- Runtime: health and readiness passed. The backend-connected debug APK built,
  installed and launched on a connected Android 14 phone through ADB reverse;
  its process remained alive after launch.

## Remaining development and limitations

- Journey execution/progress/history and per-journey consent are Phase 7;
  GPS/realtime, alerts, offline behavior, notification delivery and deployment
  remain later phases.
- Password recovery, production contact verification, consent-based contact
  lookup, real SMS/push delivery and production shared rate limiting remain
  unavailable.
- Phase 6 has no place-kind column. Exact names `home`, `centre`, `market` and
  `other` represent unnamed category cards; custom names use neutral artwork.
- The UI has no origin selector. Route discovery uses a saved `home` as origin,
  otherwise it shows the empty state. The API provides duration and a nullable
  text summary, not structured bus/transfer/walking counts.
- Four fictional development routes remain inactive drafts and are never
  exposed. No verified Nepal transport data was invented.
- The device run was an automated launch smoke check, not a complete human
  review of all screens, TalkBack, TTS, dialler, Nepali copy or safety wording.

## Next checkpoint

Phase 7 is the next backend boundary. Do not connect journey, consent, history,
GPS, realtime or alerts without their own verified contracts and authorization
gates.
