# SARTHI controlled merge report

Date: 28/11/2026

## Revisions and worktrees

| Item | Value |
|---|---|
| Backend source | `main` at `2aac41579fa45afd97dceae03ff01f246fb417de` |
| Backend status | Phases 4–6 implemented; feature-level automated verification and Flutter integration still pending |
| Frontend source | `feature/frontend` at `f443d1e5618a2b2631bfe6214d27896a21222018` |
| Common ancestor | `7781501b717145459f64f1a2363b4a4052ba7658` |
| Integration branch | `integration/sarthi` |
| Integration worktree | `/Users/harshitthakur/Desktop/sarthi-integration` |
| Merge commit | `be2f006617f4fe64c7b0b47aa9520ecb9e4b4596` |

Both source folders were clean before the merge and are worktrees of the same
Git repository. The integration branch and folder did not previously exist.
No source branch, source worktree, testing APK or history was removed or moved.

## Merge result and corrections

Git found no textual conflicts and no path had been changed on both branches
since the common ancestor. Two integration/runtime regressions were corrected
before committing:

- `app/tool/api_connectivity_probe.dart` no longer calls the removed
  `ApiClient.describeError`; it emits a fixed, non-sensitive debug message.
- Profile/linking and destination/route middleware is scoped to its owned path
  prefixes. Previously it returned 401 for health, readiness and unknown API
  paths before later routers could handle them.

The frontend implementation, mocks, accessibility behavior, practice-mode
isolation, backend features, migrations, database history and frontend records
were otherwise preserved. No actual frontend–backend endpoint wiring was added.

## Verification

| Check | Result |
|---|---|
| `flutter pub get` | Passed; `pubspec.lock` unchanged |
| Dart format (`lib`, `test`, `tool`) | 243 files, 0 changes |
| `flutter analyze` | No issues found |
| `flutter test` | 570/570 passed |
| `flutter build apk --debug` | Passed; `app-debug.apk` built and ignored by Git |
| `npm ci` | Passed; `package-lock.json` unchanged |
| Backend Jest | 73/73 passed across 9 suites |
| npm audits | 0 vulnerabilities for production and full graphs |
| Migration status/verify | 17/17 applied; schema checks passed |
| Development seed verify | 47 existing, 0 inserted; passed |
| Live database verifier | Passed against MySQL 9.5 using restricted runtime access |
| Runtime `/api/health` and `/api/ready` | HTTP 200 with documented JSON |
| Runtime unknown/protected checks | Unknown HTTP 404; unauthenticated profile HTTP 401 |
| Repository hygiene | No tracked secrets, APKs, keystores, build output, `node_modules` or coverage |

The backend suite currently covers the foundation, environment, database pool,
readiness and common response/error behavior. It does not yet contain dedicated
endpoint suites for authentication, profiles/linking or destinations/routes;
therefore Phases 4–6 remain Implemented rather than Completed.

## Remaining blockers

- No Android device or emulator was connected, so the combined prototype was
  not launched and the Welcome screen was not physically verified.
- API adapters are not implemented; the app still uses mocks.
- No verified live route records exist; the four demonstration routes remain
  inactive drafts.
- Contract and approval items in `INTEGRATION_PLAN.md` remain open.
- Nepali wording, TalkBack, largest-font, TTS, dialler and end-to-end safety
  checks still require real-device and human review.
