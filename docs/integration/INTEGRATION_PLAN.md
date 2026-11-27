# SARTHI frontend–backend integration plan

## Current architecture

The Flutter app uses Provider, GoRouter and service interfaces. Prototype mode
injects in-memory mocks. Dio, `ApiFailure`, secure token storage and a
single-flight refresh-session manager form the API foundation, but no feature
screen calls a backend endpoint yet.

The Express backend follows route → validator/auth middleware → controller →
service → repository → parameterized mysql2 helpers. MySQL has 17 migrations,
15 application tables plus the migration ledger, and fictional development
seeds. Auth uses session-backed JWT access tokens and rotating refresh tokens.

## Integration sequence and dependencies

1. Add dedicated backend contract tests for Phase 4 authentication and verify
   registration, login, refresh rotation/reuse, logout, authorization, rate
   limits and no-store behavior.
2. Resolve A1–A4, then implement the Flutter auth/session adapter without mock
   fallback in development mode. Confirm restored sessions through `/auth/me`.
3. Add Phase 5 profile/linking endpoint tests. Resolve L1/L2 and P1–P3, then
   connect profile, preferences and linking. Keep contact lookup unavailable
   until a consent-based contract exists.
4. Add Phase 6 endpoint/authorization/concurrency tests. Resolve saved-place
   kind and route-summary mismatches, then connect destinations, targeted place
   requests and verified-route discovery.
5. Implement and verify Phase 7 journey lifecycle, per-journey consent and trip
   history before connecting journey screens. Practice mode must remain local.
6. Implement alerts only after the nullable journey-reference rule is approved
   and migrated. Add realtime monitoring, notifications and SMS only in their
   planned phases with truthful delivery state.

Each step adds API adapters behind existing Flutter interfaces, contract tests
against an isolated local database, localized EN/NE error handling and mock
coverage for widget tests. It must not weaken release HTTPS or certificate
validation.

## Contract decisions still requiring approval or implementation

- A1: retain the backend 15-character/72-byte password policy and approve the
  accessible English/Nepali passphrase guidance. Current prototype screens
  still validate eight characters.
- A2: approve exact Nepal mobile input forms; the E.164 normalizer exists but
  prototype screens do not yet use it.
- A3/A4: decide immediate post-registration session behavior and the exact
  `/auth/me` restoration check.
- L1/L2: approve revised T10 per-journey sharing wording and caretaker handling
  of declined/cancelled link requests.
- P1: design explicit consent-based phone-number access. Link responses must
  continue to omit contact identifiers.
- P2/P3: decide device/account preference precedence and add an account-level
  journey-sharing default if approved.
- Allow `alerts.journey_id` to be nullable only for eligible help/lost alerts.
- Add an explicit saved-place kind (`home`, `centre`, `market`, `other`) or
  approve a frontend mapping that does not invent it. Phase 6 currently stores
  only name and optional address.
- Decide how verified routes supply optional bus, transfer and walking metrics.
  The current backend exposes estimated minutes and a nullable text summary,
  while Flutter has structured optional counts.

## Test strategy

- Backend: unit/service/repository tests plus Supertest for every success,
  validation, authentication, role, ownership, consent, pagination,
  idempotency and concurrency branch; use disposable test records/databases.
- Flutter: preserve the 570-test prototype suite; add adapter/parser/session
  tests with fake transport, then local backend contract tests per service.
- Database: run migration status/verify, seed verify and restricted-account
  checks without resetting existing data.
- Security: verify token redaction, session invalidation, HTTPS enforcement,
  no mock fallback and no sensitive artifacts in Git/APKs.
- Regression: format, analyze, complete Flutter/Jest suites and debug APK build
  at every checkpoint.

## Physical-device and release gates

Use a real Android phone for the assessment. Verify Welcome launch, prototype
and development modes, ADB-reversed local API access, session restore/revoke,
English/Nepali, largest system font, TalkBack, TTS, dialler, offline/failure
states and full traveller/caretaker flows. Human reviewers must validate safety
wording, Nepal transport data and Nepali copy.

Release requires a real HTTPS production API, production-grade shared rate
limits, contact verification/recovery decisions, verified route provenance,
signed release APK handling outside Git, database backup/restore planning,
privacy/security review and the required participant evaluation using only
real collected feedback.
