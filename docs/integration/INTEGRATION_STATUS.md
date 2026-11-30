# SARTHI integration status

Status date: 29/11/2026

## Completed and verified through Phase 9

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
- Phase 7 is connected: verified-route start, bilingual confirmed steps,
  pause/resume/delay/arrival/early ending, restoration, per-journey consent,
  caretaker progress and authorized history use MySQL-backed APIs.
- Phase 8 is connected: explicit-consent latest-location storage and
  authenticated Socket.IO updates drive the Caretaker map without GPS history.
- Phase 9 is connected: five assistance types persist recipient-scoped alerts,
  support appropriate requests outside journeys, deliver authorized realtime
  updates, retain history, record acknowledgement and gate contact access.
- Prototype mode remains entirely mock based. Backend-connected mode never
  falls back to mock data.

## Verification evidence

- Flutter: the full ordinary suite passed with four opt-in live tests skipped;
  focused alert/assistance/call regressions and the separately enabled Phase 9
  live integration test passed. Analysis has no warnings or errors and retains
  the 148 documented Flutter 3.50 Material deprecation infos.
- Backend: 73 regressions, 17 auth, 10 profile/link/route, two journey, one
  location and five alert acceptance tests passed. npm audit found no
  vulnerabilities.
- Live integration: Flutter → Express → Socket.IO → isolated MySQL passed for
  standalone HELP, authorized realtime refresh and delivery acknowledgement,
  recipient history/contact access and Caretaker acknowledgement.
- Database: all 20 migration/file/live checksums, 170 columns, 86 indexes, 37
  foreign keys, 41 checks and restricted runtime privileges passed.
- Android: the backend-connected debug APK built successfully. Its Phase 9
  SHA-256 is `d9ee13a7b47aa4b3b994c0628ef34a577a524ea91919ca25bcff740517248f0f`.
  Phase 9 did not repeat physical-device manual testing.

## Remaining development and limitations

- Offline behavior, external push delivery and deployment remain later phases.
- Assistance is in-app support only: it does not contact emergency services,
  send SMS, guarantee a response or prove that a dialled call was answered.
- Password recovery, production contact verification, general contact sharing,
  real SMS/push delivery and production shared rate limiting remain unavailable.
  Contact access exists only for an authorized alert recipient during its
  explicit 24-hour interval.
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

Phase 10 is the next boundary. Phase 9 does not start offline functionality or
the final UI/toolchain refinement work.
