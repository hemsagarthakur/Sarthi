# Final pre-deployment verification

Date: 03/12/2026  
Branch: `integration/sarthi`  
Deployment performed: No

## Release-gate result

The implemented application, API, migrations, password recovery, offline
journey synchronization, GPS/Socket.IO paths and account linking pass the
automated release gate. Production deployment is not yet complete: Railway and
Render still need real secrets, verified remote MySQL TLS, the 26 migrations,
a verified Brevo sender, a real Render HTTPS URL, and a private Android upload
key. The compilation APKs in this report use a placeholder URL and the Android
debug certificate; they must not be distributed.

## Problems found and corrected

- Added certificate-verified MySQL options to the Express runtime and migration
  runner. Production now refuses disabled or encryption-only database TLS.
- Made remote migration privilege verification support the production
  `sarthi_app` host (normally `%`) while retaining the local default.
- Updated vulnerable transitive `ws` and `cross-spawn` packages through narrow
  npm overrides. `npm audit --audit-level=high` now reports zero findings.
- Repaired the offline-screen test harness for the real map/GPS providers and
  the rule that Call appears only for a linked Caretaker with a saved number.
- Added optional ignored `android/key.properties` release-signing support. A
  missing file deliberately falls back to the debug certificate for local
  compilation verification only.

No generated APK, `.env`, provider secret, keystore or signing password is
tracked.

## Verification evidence

| Gate | Result |
|---|---|
| Backend regression | 88/88 passed |
| Authentication and Brevo recovery acceptance | 24/24 passed |
| Profile, linking, destination and route acceptance | 13/13 passed |
| Journey acceptance | 2/2 passed |
| GPS and Socket.IO acceptance | 3/3 passed |
| Assistance alert acceptance | 5/5 passed |
| Flutter suite | 635 passed; 5 explicitly opt-in live tests skipped |
| Flutter analysis | 0 errors, 0 warnings; 164 Flutter 3.50 deprecation infos |
| Database migrations | 26/26 applied; file and live checksums passed |
| Database shape | 18 app tables; 212 columns; 94 indexes; 41 FKs; 45 checks |
| Runtime database account | DML-only privileges passed; pool reuse/shutdown passed |
| npm audit | 0 vulnerabilities |

The local test schema grant was revoked after acceptance testing. The local
runtime verification then passed with only `SELECT`, `INSERT`, `UPDATE` and
`DELETE` on `sarthi`.

## Compilation-only APKs

Build defines:

```text
SARTHI_MODE=production
SARTHI_API_BASE_URL=https://replace-before-release.example.com
```

| APK | Exact bytes | Approx. MiB | SHA-256 |
|---|---:|---:|---|
| `app-release.apk` | 59,797,213 | 57.03 | `00648d46b7686e9106c680071f03032aa460c9864fba9467131893ded9bd3779` |
| `app-arm64-v8a-release.apk` | 21,566,256 | 20.57 | `325570de62cb2728133bda7a50288873d8277ac0ac47298aa04614cd0e724c89` |
| `app-armeabi-v7a-release.apk` | 19,579,434 | 18.67 | `abbba83a8dba9a8b23eeadb6ecb58b04b966205427c4c2937c81eb736e730507` |
| `app-x86_64-release.apk` | 22,883,591 | 21.82 | `1669d211cf0a015ed2228ccfa1232986b997c2e573578d4d520d716dd3913c65` |

Paths are under `app/build/app/outputs/flutter-apk/`. They are ignored build
outputs. `apksigner` verifies APK Signature Scheme v2, but the signer is
`CN=Android Debug`; this proves packaging only.

The universal APK's principal avoidable size is the inclusion of all three ABI
copies of `libflutter.so` and `libapp.so`. Use the ARM64 split for most current
Android phones and ARM32 only for older supported devices. x86_64 is mainly for
emulators. The bundled Inter and Noto Sans Devanagari fonts total about 1.5 MB
and are required for the approved bilingual design. Material and Cupertino
icon fonts were already tree-shaken by over 99%; no required assets were
removed.

## Railway MySQL configuration

1. Create the Railway MySQL service, enable backups, and enable Public Access
   because Render is outside the Railway private network. Record the TCP proxy
   host and port; do not give Render the Railway root credential.
2. Using the Railway administrative account, create the expected schema and a
   restricted remote runtime account:

```sql
CREATE DATABASE sarthi CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
CREATE USER 'sarthi_app'@'%' IDENTIFIED BY '<random-runtime-password>' REQUIRE SSL;
GRANT SELECT, INSERT, UPDATE, DELETE ON sarthi.* TO 'sarthi_app'@'%';
```

3. Obtain the Railway MySQL instance CA certificate and verify that the public
   TCP endpoint negotiates TLS. Configure MySQL with
   `require_secure_transport=ON` if it is not already enforced. Because a TCP
   proxy hostname may not match the MySQL server certificate, use
   `verify_identity` when the certificate matches; otherwise use `verify_ca`
   with the instance CA. Do not use `required` in production.
4. Put the administrative public endpoint only in ignored
   `database/.env.admin`: set `DB_ADMIN_HOST`, `DB_ADMIN_PORT`,
   `DB_ADMIN_USER`, `DB_ADMIN_PASSWORD`, `DB_ADMIN_SSL_MODE`,
   `DB_ADMIN_SSL_CA_BASE64`, `DB_RUNTIME_USER=sarthi_app` and
   `DB_RUNTIME_HOST=%`. Then run `npm run migrate:status`, `npm run migrate`,
   and `npm run migrate:verify` from `backend/`.
5. Confirm all 26 versions and checksums pass, `SHOW STATUS LIKE 'Ssl_cipher'`
   is non-empty for both admin and runtime connections, and the runtime account
   has no DDL, GRANT or global privileges.

Remote TLS/CA negotiation and migration execution remain deployment-time gates;
they cannot be claimed before the actual Railway service is configured.

## Render API and Socket.IO configuration

Create one Node web service with repository root directory `backend`, build
command `npm ci`, start command `npm start`, and health path `/api/health`.
Use one instance until Socket.IO has a shared adapter; the current in-process
delivery fan-out is not designed for horizontal replicas. Render terminates
public HTTPS/WSS and forwards the single HTTP/WebSocket port.

Required environment:

```text
NODE_ENV=production
HOST=0.0.0.0
DB_HOST=<Railway public TCP host>
DB_PORT=<Railway public TCP port>
DB_NAME=sarthi
DB_USER=sarthi_app
DB_PASSWORD=<restricted runtime password>
DB_SSL_MODE=verify_ca
DB_SSL_CA_BASE64=<base64 Railway MySQL CA PEM>
DB_CONNECTION_LIMIT=10
DB_CONNECT_TIMEOUT=10000
JWT_ACCESS_SECRET=<independent random base64url 32+ byte secret>
LINK_CODE_HMAC_SECRET=<independent random base64url 32+ byte secret>
PASSWORD_RESET_HMAC_SECRET=<independent random base64url 32+ byte secret>
EMAIL_PROVIDER=brevo
BREVO_API_KEY=<restricted Brevo transactional key>
EMAIL_FROM=<verified Brevo sender address>
EMAIL_FROM_NAME=SARTHI - Your Travel Guide
EMAIL_REQUEST_TIMEOUT_MS=8000
PASSWORD_RESET_ACCOUNT_HOURLY_LIMIT=5
PASSWORD_RESET_IP_HOURLY_LIMIT=20
PASSWORD_RESET_DAILY_EMAIL_LIMIT=100
PEDESTRIAN_ROUTING_URL=<controlled production Valhalla endpoint>
CORS_ORIGINS=
```

Render supplies `PORT`; do not hardcode it. Keep `CORS_ORIGINS` empty for the
native app unless an actual HTTPS browser client is deployed. After deployment,
verify `/api/health`, `/api/ready`, HTTPS redirect/TLS, authenticated REST,
`wss` Socket.IO reconnect, a real Traveller and Caretaker recovery email, OTP
completion and old-session revocation. The Brevo sender must be verified before
delivery; never place its key in Flutter.

## Final Flutter build and signing

Copy `app/android/key.properties.example` to the ignored
`app/android/key.properties`, point it at a privately backed-up upload keystore,
and replace all passwords. Build with the real Render origin and production
mode:

```bash
flutter build apk --release --dart-define=SARTHI_MODE=production \
  --dart-define=SARTHI_API_BASE_URL=https://<service>.onrender.com
flutter build apk --release --split-per-abi \
  --dart-define=SARTHI_MODE=production \
  --dart-define=SARTHI_API_BASE_URL=https://<service>.onrender.com
```

Before distribution, use `apksigner verify --verbose --print-certs` and reject
any APK whose subject is `Android Debug`. Install the signed ARM64 or universal
APK on a real device and repeat sign-in, recovery, linking, one GPS journey,
offline/reconnect synchronization, assistance and Caretaker acknowledgement.

## Remaining non-code gates

- Actual Railway CA/TLS and all 26 remote migrations.
- Actual Render HTTPS/WSS health and readiness.
- Verified Brevo sender plus real hosted recovery delivery.
- Private release/upload key and a non-debug signed build using the real URL.
- Final real-device journey/background-GPS/offline test and the required
  genuine participant feedback. No participant result is inferred here.
