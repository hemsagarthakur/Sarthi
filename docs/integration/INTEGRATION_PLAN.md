# SARTHI frontend–backend integration plan

## Current architecture

The Flutter app uses Provider, GoRouter and service interfaces. Prototype mode
injects in-memory mocks. Backend-connected development mode uses Dio,
`ApiFailure`, secure token storage and a single-flight refresh-session manager.
Phases 4–6 are connected; later services remain explicitly unavailable.

The Express backend follows route → validator/auth middleware → controller →
service → repository → parameterized mysql2 helpers. MySQL has 17 migrations,
15 application tables plus the migration ledger, and fictional development
seeds. Auth uses session-backed JWT access tokens and rotating refresh tokens.

## Integration sequence and dependencies

1. **Completed 28/11/2026:** add dedicated backend contract tests for Phase 4 authentication and verify
   registration, login, refresh rotation/reuse, logout, authorization, rate
   limits and no-store behavior.
2. **Completed 28/11/2026:** resolve A1–A4, then implement the Flutter auth/session adapter without mock
   fallback in development mode. Confirm restored sessions through `/auth/me`.
3. **Completed 28/11/2026:** verify and connect Phase 5 profile/preferences and
   linking. Contact lookup stays unavailable until a consent-based contract.
4. **Completed 28/11/2026:** verify and connect Phase 6 destinations, targeted
   requests and verified-route discovery with documented honest mappings.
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

- A1–A4 are approved and implemented: 15-character accessible passphrase
  guidance; Nepali 96/97/98 local and +977/977/00977 forms normalized to E.164;
  registration followed by sign-in; secure restoration validated by `/me`.
- L1 remains a Phase 7 wording/consent decision. L2 is implemented: declined
  requests disappear and caretakers can cancel their pending requests.
- P1: design explicit consent-based phone-number access. Link responses must
  continue to omit contact identifiers.
- P2 is implemented conservatively: device language/text size stay the local
  source of truth and are also saved to the signed-in account. P3 remains a
  Phase 7 journey-sharing decision.
- Allow `alerts.journey_id` to be nullable only for eligible help/lost alerts.
- A future schema may add explicit place kind. Until then exact enum names are
  encoded only for unnamed category cards; custom names use neutral artwork.
- Decide how verified routes supply optional bus, transfer and walking metrics.
  The current backend exposes estimated minutes and a nullable text summary,
  while Flutter has structured optional counts.

## Test strategy

- Backend: unit/service/repository tests plus Supertest for every success,
  validation, authentication, role, ownership, consent, pagination,
  idempotency and concurrency branch; use disposable test records/databases.
- Flutter: preserve the prototype suite; add adapter/parser/session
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
