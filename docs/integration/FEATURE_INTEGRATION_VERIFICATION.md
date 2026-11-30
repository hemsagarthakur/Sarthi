# Phase 5/6 integration verification

Verified on 28/11/2026 in `integration/sarthi` using fictional accounts and the
isolated `sarthi_auth_test` database. The setup command applies all 17
migrations to the fixed `_test` schema and grants the restricted runtime user
temporary access; `test:auth:revoke` removes that grant afterward. Existing
development records are not reset.

## Results

- Backend regression: 73/73 tests.
- Authentication acceptance: 17/17 tests.
- Phase 5/6 acceptance: 10/10 tests.
- Flutter regression: 573/573 tests; two opt-in live HTTP tests passed.
- Flutter analysis: no issues; Dart formatting clean.
- npm audit: zero vulnerabilities at the high threshold.
- Database: 17 migration records/file checksums and live schema checksums pass;
  161 columns, 82 indexes, 36 foreign keys and 36 checks verified.
- Actual HTTP: registration/sign-in/session rotation plus profile/preferences,
  linking, destination CRUD, targeted request fulfilment, persistence after
  restore, denied post-unlink access and correct empty routes all passed.
- Android: the development APK built, installed and launched on RMX3471,
  Android 14, through `adb reverse tcp:3000 tcp:3000`; the app process remained
  alive. This is a launch smoke test, not a complete manual UX/accessibility
  review.
- APK: `app/build/app/outputs/flutter-apk/app-debug.apk`; SHA-256
  `0cc72078c82636a0a1a365bdedaefad0b40df7c3b460687692aba55b473051c8`.

## Reproduction

With valid ignored local `backend/.env` and `database/.env.admin` files:

```bash
cd backend
npm test -- --runInBand
npm audit --audit-level=high
npm run test:auth:setup
npm run test:auth
npm run test:auth:setup
npm run test:features
npm run test:auth:revoke
npm run migrate:verify
npm run test:db
```

For the real Flutter HTTP gate, run the test server against the isolated schema
after `test:auth:setup`, then run:

```bash
cd app
SARTHI_RUN_LIVE_AUTH_TESTS=true \
SARTHI_AUTH_TEST_BASE_URL=http://localhost:3000 \
SARTHI_RUN_LIVE_FEATURE_TESTS=true \
SARTHI_FEATURE_TEST_BASE_URL=http://localhost:3000 \
flutter test test/auth_live_integration_test.dart \
  test/features_live_integration_test.dart
```

Stop the test server and run `npm run test:auth:revoke` from `backend/`.

## Contract limitations retained

- Custom destination names have no persisted category; they use neutral
  artwork. Exact enum names represent unnamed category cards.
- Route discovery needs an origin but the UI does not select one. A saved
  `home` is used, otherwise the empty state is shown.
- Only `estimatedMinutes` maps to a structured Flutter metric. No bus,
  transfer or walking count is inferred from `transportSummary`.
- Journey execution, progress, history and sharing consent remain Phase 7.
