# Phase 3I.2C.1 authentication verification

Date: 28/11/2026  
Status: Completed; implementation changes remain uncommitted pending approval.

## Approved contract

- Passwords remain 15 Unicode characters minimum and 72 UTF-8 bytes maximum,
  with the backend blocklist. English and Nepali screens recommend a memorable
  passphrase. Usability must be checked with real participants; the app must not
  lower the rule independently.
- Email is trimmed/lower-cased. Nepali mobile numbers accept ten local digits
  beginning 96, 97 or 98, or the same number prefixed by `977`, `+977` or
  `00977`. Spaces, dashes, parentheses and dots may separate digits. All are
  submitted as `+977…`; landlines, short numbers and ambiguous values fail.
- Registration ends signed out. Because the backend registration contract
  returns a session, Flutter immediately revokes it and shows the existing
  confirmation/sign-in flow.
- Backend sessions live only in Flutter Secure Storage. Startup reads the
  stored pair, refreshes if required, then calls `/api/auth/me` before exposing
  protected account state. Invalid/revoked sessions are cleared; temporary
  network failures retain the secure tokens but show no protected state.

## Automated evidence

- Backend regression: 73/73 passed.
- Dedicated auth acceptance: 17/17 passed against the fixed isolated
  `sarthi_auth_test` database. Coverage includes both roles, normalization,
  validation/blocklist, duplicates, generic failures, rate limits and
  `Retry-After`, access expiry, `/me`, rotation/reuse, concurrent refresh,
  logout/logout-all, no-store headers, persistence and ownership boundaries.
- Flutter analysis: clean; 573/573 regression and mocked integration tests
  passed (the opt-in live test is skipped in the ordinary suite). The debug APK
  built successfully. Mocked HTTP tests cover adapter mapping and the existing
  single-flight, one-retry session foundation.
- Actual HTTP Flutter test: registration, separate sign-in, `/me`, refresh
  rotation and logout passed against the local Express server and MySQL test
  database. Health and readiness both returned healthy/ready.
- Database migration verification: all 17 migrations, live checksums, 161
  columns, 82 indexes, 36 foreign keys, 36 checks and restricted privileges
  passed. The temporary DML grant on the test schema was revoked afterward;
  normal restricted-account verification passed.

## Corrected defect

Refresh responses used the refresh-session row `id` as `user.id`. The shared
safe-user mapper now prefers `user_id`, so refresh returns the authenticated
account ID consistently with register, login and `/me`.

## Boundaries

Prototype mode still uses session-only mocks. Backend modes use the real auth
adapter and explicit unavailable services for profiles/linking, places, routes,
journeys and alerts. Password recovery remains unavailable. Production still
requires real contact verification, recovery delivery, shared rate limiting,
deployment verification and the later backend capabilities. Physical-device
registration/sign-in is pending because no device/emulator was available.
