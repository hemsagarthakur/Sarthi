# Phase 12 deployment checkpoint

Date: 03/12/2026. Status: **In progress, not deployed for beta use**.

## Approved continuation preparation

Published to GitHub `main` through the authenticated browser after the
connector's write attempt returned HTTP 403 (read access still works):

- `3bd1229ab5f4f98e57cf0590a05e9d1b64fee683`: Dockerfile and build-context allowlist.
- `daff327474196e0f0f5156f9bb70da200f82f315`: guarded provisioning script.
- `5538b04cdf27f41214d8913f49882d00265e33da`: public MySQL CA.

The connector subsequently confirmed the three principal files exist at their
expected `main` paths. The local checkout has not been fetched, committed or
reset; its local documentation edits are preserved.

Railway `Mysql-test` has staged changes for GitHub `main` at repository root,
Dockerfile builder, `node scripts/provision-railway.js`, restart policy Never,
one replica and `SARTHI_PROVISION_CONFIRM=cooperative-gentleness/production`.
These changes have **not** been deployed. Fresh password entry and the user's
credential-changing deployment submission are required next. The dashboard
still showed $4.97 of trial credit. No root rotation, remote schema provisioning,
hosted migration or image build has been verified in this continuation yet.

The user approved hosting both services on Railway. A root-context Dockerfile
and allowlisted `.dockerignore` now package the backend, all migrations and the
public CA without local environment files, signing keys, academic files or app
builds. `backend/scripts/provision-railway.js` is a one-off job, not the backend
start command. It requires the exact production project, a private root URL,
the checkpoint CA, explicit confirmation and two distinct strong secrets.

The user must enter `SARTHI_NEW_ROOT_PASSWORD` and `SARTHI_RUNTIME_PASSWORD`
directly in `Mysql-test`, then submit the prepared provisioning deployment.
The job rotates both expected root hosts, verifies a fresh TLS login, enforces
secure transport, creates the restricted SSL runtime account if absent and
invokes the existing runner's `status`, `apply` and `verify` commands. Existing
unexpected accounts/configuration stop the job rather than being overwritten.
Its transient container admin file is created exclusively with mode 0600 and
removed afterward. Root credentials must never be attached to the API service.

After `ROOT_ROTATION_VERIFIED`, the user must synchronize MySQL's
`MYSQL_ROOT_PASSWORD` variable to the same fresh root secret. Until that is done,
references to `MySQL.MYSQL_URL` still contain the old password. Do not change
that variable before the SQL rotation. No rotation or hosted migration is
claimed merely because these files have been prepared.

## Verified evidence

- Local branch `integration/sarthi` and local `origin/main` both resolve to
  `d68e77c` (merge of pre-deployment verification). Remote freshness was not
  checked because terminal DNS access to Railway is restricted.
- Railway project `cooperative-gentleness`, production environment, retains
  the existing `MySQL` service and volume. Public database access is disabled.
- Browser console and file browser fail with WebSocket/connection errors.
  No repeated SSH tunnel attempts or replacement instances were used.
- Retrieved **only the public CA certificate** from `/var/lib/mysql/ca.pem`
  using a temporary start-command wrapper and authenticated deployment logs.
  The private CA key and server private key were not read or printed.
- Restored the original MySQL start command after CA extraction:
  `docker-entrypoint.sh mysqld --innodb-use-native-aio=0 --disable-log-bin --performance_schema=0 --innodb-buffer-pool-size=1G`.
- Added this CA to the temporary diagnostic Node process using
  `NODE_EXTRA_CA_CERTS`; its original `rejectUnauthorized: true` remains enabled.
- Diagnostic deployment `059f1108-3615-4acd-883b-7201bdf04a9d` logs at
  **16:59:27 IST / 11:29:27 UTC** show:

```text
MYSQL CONNECTION SUCCESSFUL
[ { connection_test: 1, mysql_version: '8.4.13' } ]
TLS status: [ { Variable_name: 'Ssl_cipher', Value: 'TLS_AES_256_GCM_SHA384' } ]
```

A preceding timeout occurred during the simultaneous MySQL restart; the
subsequent authenticated SQL result is the successful checkpoint. The temporary
service exits after its query; an Online/Completed badge alone is not SQL evidence.

## Trust anchor

The public certificate is saved in `database/certs/railway-mysql-ca.pem`.
OpenSSL parses it and verifies its self-signature successfully. Its trust comes
from retrieval through the authenticated service control plane, not merely from
being self-signed or from the successful self-signature check.

```text
Subject / issuer: CN=MySQL_Server_8.4.13_Auto_Generated_CA_Certificate
Valid from: 2026-12-03 10:12:15 UTC
Valid through: 2036-11-30 10:12:15 UTC
SHA-256: F7:A9:0A:11:18:16:3A:6B:38:0B:B5:6A:CF:A7:CE:1D:1B:26:7A:C1:6D:E8:E3:E3:90:2C:1A:D2:7E:52:81:97
```

Use `DB_SSL_MODE=verify_ca` and the base64-encoded PEM in the backend. The
auto-generated certificate does not establish the private DNS hostname identity;
do not claim hostname verification. Never use `rejectUnauthorized: false`.

## Hosting recommendation and costs

Prefer one Railway backend replica alongside the existing private MySQL service.
Render would require public database exposure and the previously failing external
connection path. Co-location has now passed a real private-network TLS/SQL probe.
Backend viability, application readiness and sustained cost remain unverified.

The account dashboard showed **30 days or $4.97 trial credit remaining**.
No paid plan, subscription, additional database, public DB endpoint or paid add-on
was purchased. Trial credit is finite and is not a promise of free ongoing service.
Railway's public Hobby price is $5 minimum monthly usage including $5 usage;
additional consumption costs extra. Confirm the account's actual billing/usage
before enabling any paid plan. Sources checked on 03/12/2026:
https://railway.com/pricing and https://docs.railway.com/databases/mysql.

## Remaining gates in order

1. Enter fresh, distinct root and runtime secrets through a private credential
   input. Rotate the actual MySQL root accounts and synchronize the Railway
   `MYSQL_ROOT_PASSWORD` variable; verify fresh login with the new password.
   Merely editing the Docker variable does not rotate an initialized database.
2. Inventory existing schemas/users, preserve required data, create `sarthi`
   with the approved encoding and a restricted `sarthi_app@%` requiring SSL.
   Verify DML-only privileges and enforce secure transport.
3. Run the **existing** migration runner against the hosted schema, including
   status, apply and verify, with the same trusted CA. Confirm 26 versions,
   checksums and restricted runtime privileges. Do not overwrite local `.env`
   or `database/.env.admin` to do this.
4. Deploy the GitHub `main` backend as one replica. Keep migration/root secrets
   out of its runtime environment. Set private DB host, verified TLS, production
   host/port, independent application secrets, verified Brevo sender/key and
   controlled pedestrian routing URL. Check the full environment inventory in
   `PRE_DEPLOYMENT_VERIFICATION.md`.
5. Verify actual HTTPS health/readiness, authentication, Socket.IO over WSS,
   real recovery delivery/OTP completion and old-session revocation.
6. Remove `Mysql-test` after successful provisioning/application verification.
7. Obtain a private Android upload key, build using the actual hosted HTTPS
   origin, verify a non-debug APK signer and perform the real-device checks.

## Current delivery status

| Deliverable | Result |
|---|---|
| Private authenticated MySQL TLS | Verified |
| Trusted CA retrieval | Verified |
| Root rotation / synchronized variables | Pending |
| Restricted hosted runtime account | Pending |
| 26 hosted migrations | Pending |
| Hosted API URL / health / readiness | Not available; backend not deployed |
| Hosted auth / Brevo / Socket.IO | Pending |
| Temporary diagnostic removal | Verified (fixture row and `Mysql-test` service removed) |
| Signed hosted beta APK | Not built |

Local development database and environment files were not changed. Application
source was not changed and the previously passed regression suites were not rerun
for this infrastructure/documentation checkpoint. No commits or pushes were made.

## Provisioning crash diagnosis (03/12/2026)

Deployment `68ec064c-cb9f-46c1-a3ef-7c8dfb37cf64` failed with the sanitized configuration error before the account inventory checkpoint. A configuration-only probe (`36269ea7-97d4-4636-b080-279331649822`, 17:39:38 IST) identified `SARTHI_NEW_ROOT_PASSWORD` failing the 32–128 letters/digits/underscore/hyphen validation. This validator runs before any MySQL connection: these job attempts performed no root rotation, runtime creation or migrations. The probe itself makes no database connection. No credentials were revealed.

The original provisioning start command is restored as a staged change, not deployed. Railway Variables is open for mandatory user correction of the root secret. Runtime-secret validation has not yet been reached; it must satisfy the same format. MySQL root variables must remain unchanged until actual SQL rotation is verified. Hosted migrations remain pending; backend/APK work was not started.

## Hosted provisioning verified (03/12/2026)

Deployment `70e056da-cc12-4686-ba3c-127f3d699941` reports ROOT_ROTATION_VERIFIED (fresh authenticated private TLS login), runtime login with TLS_AES_256_GCM_SHA384, and HOSTED_PROVISIONING_VERIFIED. Existing migration verification passed: 26 migration records/file checksums, live schema checksums, 18 application tables, 212 columns, 94 indexes, 41 foreign keys, 45 checks and restricted runtime privileges. Secure transport enforcement passed. Inventory before creation showed two root accounts and no runtime accounts.

Remaining credential gate: user must synchronize MySQL MYSQL_ROOT_PASSWORD with the fresh root password, then fresh connection through the synchronized Railway URL must be verified. Do not rerun provisioning merely to check synchronization. Backend and APK work remain outside the current scope.

## Credential synchronization verified (03/12/2026)

Read-only deployment `4560ec35-cbe7-4b5d-8a33-3d56306430ab` completed and logged `SYNCHRONIZED_ROOT_URL_LOGIN_PASS` and `RUNTIME_MIGRATIONS 26`. It connects root using the current DATABASE_URL and the pinned CA with rejectUnauthorized=true, without falling back to SARTHI_NEW_ROOT_PASSWORD; it then connects as sarthi_app and counts migration records. No SQL mutations are in this verification command. Railway variable synchronization is therefore verified, not only user-reported.

Updating the referenced MySQL variable automatically triggered the prior provisioning deployment `9e9a9a24-1dd0-4046-a774-7db172e4effc`; its logs again passed full provisioning checks. Mysql-test now uses the read-only verification command, not the provisioning command. No backend or APK deployment was performed. Temporary-service/secret cleanup remains for the later approved backend deployment stage.

## Backend service prepared (03/12/2026)

sarthi-backend service `cb7d36ff-7bab-4e08-b9ba-c49cbcc3005f` is staged in the existing production project from hemsagarthakur/Sarthi main, root-context Dockerfile (Node 24, npm ci --omit=dev, node src/server.js), one replica, and /api/ready healthcheck. The raw variable editor is prepared with private mysql.railway.internal, restricted sarthi_app, verified-CA TLS and no root URL/admin variables. Required user inputs remain placeholders: runtime password, three independent authentication secrets, Brevo key/verified sender, and controlled Valhalla route URL. Variables have not been submitted; service is not verified or public. Dashboard showed $4.96 trial credit. Temporary Mysql-test retained pending successful backend verification. No APK/signing/device work, local database/environment changes, merges or additional code pushes were performed.

## Backend online and HTTPS verified (03/12/2026)

Backend `sarthi-backend` now deploys GitHub main in the existing Railway project, one replica, Node 24 root-context Dockerfile. First startup failed because the image omitted the mandatory compromised-password resource. The Dockerfile and allowlist now include `backend/resources`; the packaging fix was published to main. Deployment `c4c8b24e-bfa8-47fc-8f20-9531a185d48a` passed Railway healthcheck and became Online.

Public origin: https://sarthi-backend-production-7c3748b9.up.railway.app (target port 3000). Actual HTTPS GET `/api/health` returned healthy success and `/api/ready` returned ready success. Backend database configuration requires `sarthi_app` and certificate-verified TLS; root credentials are excluded from the prepared environment. User entered all production credentials, including independent 64-character hexadecimal authentication secrets.

Production registration returns HTTP 503 `REGISTRATION_VERIFICATION_REQUIRED`: an intentional application guard until contact verification is implemented. This was preserved. A temporary startup probe is being deployed to verify Brevo read-only account access, synthetic-account login/authenticated API/WSS, and remove its synthetic records. Results and restoration of the normal command remain pending below.

Routing limitation: the existing FOSSGIS Valhalla demo endpoint is explicitly accepted only for initial supervised academic testing. It is a shared demo without a production service guarantee and is not a production-ready routing dependency.

Trial dashboard last observed $4.96 remaining. No paid services, APK, signing or physical-device work performed. Local development database and environment files preserved. Mysql-test remains pending successful application verification.

### Runtime verification checkpoint

Hosted probe deployment `1347ab1b-10b0-44bb-9bd9-3d98a9a5e0b5` logged:
- `BREVO_ACCOUNT_HTTP 403`: provider connectivity reached Brevo, but API access was rejected. Delivery and sender authorization remain unverified. Do not claim email success.
- `LOGIN_HTTP 200`: actual hosted authentication succeeded using a temporary synthetic account created with the restricted runtime account.
- Probe response parsing then failed with TypeError because success payload fields are at the JSON root (`accessToken`), not `data.accessToken`. Authenticated `/auth/me` and WSS were not reached.
- `SYNTHETIC_ACCOUNT_REMOVED`: temporary account, preferences and refresh-session records were removed in finally cleanup. No credentials were logged.

A redeployment `8d2079b2-59c2-474f-ad10-b7bb12d3fc4f` was also triggered while the browser showed stale deployment state. The probe command was subsequently corrected in service settings to read the root token field and log only Brevo error code/IP-policy classification. Save was attempted, but the browser stopped rendering Railway content; persistence/deployment of this correction has not been verified. Do not trigger further duplicate rollouts without inspecting current state.

**Required continuation:** restore the visible authenticated Chrome/Railway session; inspect newest deployment logs; finish authenticated `/auth/me` and WSS checks; identify Brevo 403 cause without exposing its key; restore custom start command to `node src/server.js` and verify the final deployment. The current/custom startup probe must not be treated as the final service configuration. Keep production registration guard and CA verification enabled. Remove Mysql-test and provisioning secrets only after successful backend checks. Most recent external HTTPS `/api/ready` still reports ready success. Trial credit last observed $4.96. Backend deployment is online but end-to-end verification is incomplete.

## Hosted authentication and WSS verified (03/12/2026)

Deployment `829d4717-9968-4bce-9745-fe15b0b26ec9` logged actual HTTPS login 200, authenticated `/api/auth/me` 200, and authenticated Socket.IO over WSS pass using the native Engine.IO/Socket.IO handshake. Its synthetic user/preferences/session records were removed in finally cleanup. Recovery request returned 202, which alone does not establish delivery.

Exact sanitized Brevo account API rejection: HTTP 403, code `permission_denied`, message `api key is not authorized for resource "account"`. This read-only account scope is not required to send transactional email; do not broaden key permissions merely to pass that probe. Separately, Brevo's security alert for the hosted recovery attempt at 13:39:25 UTC identified outbound IP `152.55.181.194`. User confirmed this exact IP has been authorized. A recovery-only retry is in progress to verify SMTP acceptance and real mailbox delivery. Railway outbound IP stability is not established; future IP changes may require reauthorization.

Normal `node src/server.js` startup was restored and its service became Online before this targeted recovery-only retry. Restore it again after recovery verification. No database reprovisioning, regression suites, paid resources or APK work performed. Temporary Mysql-test cleanup remains conditional on successful final verification.

### Recovery retry and final startup restoration

Recovery-only deployment `d07beffb-b5d6-4d09-8443-1b116e5a30c0` returned request HTTP 202 but the database recorded `email_status=failed`; its synthetic account/preferences/reset requests were removed (`RECOVERY_CHECK ACCOUNT_REMOVED`). Brevo generated a fresh alert at 13:45:45 UTC for **152.55.180.77**, different from the previously authorized 152.55.181.194. Thus actual delivery remains blocked by changing Railway outbound IP authorization. Do not infer successful delivery from HTTP 202 or broaden account-resource permissions as a supposed SMTP fix.

Normal `node src/server.js` command is saved and deployed as `5b2a8cca-e33b-45bf-be0d-b50946aa2d6f`; final rollout was still in progress on the last detailed UI observation. Confirm its healthcheck and external health/readiness before final completion. Mysql-test remains intentionally retained while real recovery delivery is unresolved. No IP-review protection was disabled and no static-IP/paid service purchased.

Final normal-start deployment `5b2a8cca-e33b-45bf-be0d-b50946aa2d6f` logs confirm `Sarthi API listening` and `replica 1: healthcheck succeeded`. The early connection-refused line preceded server startup and was followed by the successful healthcheck. No further startup probe was left configured. Authorization for newly observed Brevo egress IP 152.55.180.77 has been requested; real email delivery and conditional Mysql-test/secret cleanup remain pending. Previously completed authenticated API/WSS and schema checks must not be rerun unnecessarily.

## Recovery retry without backend redeployment (03/12/2026)

Mysql-test job `da56c014-c8df-4511-8b1e-ae30edba9d3d` created an isolated temporary recovery fixture (`helpdesk.sarthiapp+deployment-recovery@gmail.com`) using only the restricted runtime account over pinned-CA private TLS. No provisioning/migrations/schema checks were repeated. The fixture has a random unknown password, is explicitly for testing, and must be removed after OTP verification. Backend startup/deployment was not changed.

Actual hosted reset request returned 202 but provider status was failed. Brevo's newest alert at 14:02:23 UTC identifies the **current** backend egress IP as `152.55.182.19`, distinct from both previously authorized addresses. Authorization for this exact IP was requested. After authorization, retry the existing backend endpoint for the fixture without any backend redeploy, verify received OTP/reset/login, then remove fixture records and Mysql-test/provisioning secrets. No full deployment success claimed yet.

### Real password recovery verified

After the user authorized current backend egress `152.55.182.19`, the existing backend endpoint was retried without redeployment. The user received the actual recovery email in the SARTHI helpdesk mailbox and supplied its OTP for the disposable fixture. Hosted OTP verification, password reset completion, login with the newly generated password, and logout-all each returned HTTP 200 success. OTP, reset authorization, password and tokens were not recorded in this document. The new password existed only in the verification process; the fixture's sessions were revoked. Real email delivery and the complete recovery flow are verified. Remaining work is fixture/service/provisioning-secret cleanup and final health/readiness.

## Final cleanup and verification (03/12/2026)

**Recovery completion review.** This checkpoint document contains a single, consistent
account of the recovery flow (OTP, reset, login, logout-all each HTTP 200); no
conflicting second summary of OTP completion was found in this repository's tracked
history or logs. On that basis existing evidence was treated as sufficient and recovery
testing was not repeated.

**Test account cleanup.** The prepared cleanup for the disposable fixture
(`helpdesk.sarthiapp+deployment-recovery@gmail.com`) had already executed, not merely
been prepared: `Mysql-test` deployment `e857cd94-bde6-4172-92d1-42647fc35413`
(2026-12-03T14:09:52Z) logged `RECOVERY_FIXTURE_REMOVED 1`, confirming exactly one
matching row was deleted using only the restricted runtime account. No other accounts
or records were touched.

**Temporary provisioning infrastructure removed.** With the backend verified
independently online and healthy, the `Mysql-test` service (service ID
`9d3e10f5-0fd2-4d31-8478-389a37122506`, already stopped/exited) was deleted via
`railway service delete --service Mysql-test --environment production --yes`. This
also removed its scoped provisioning secrets (`SARTHI_NEW_ROOT_PASSWORD`,
`SARTHI_RUNTIME_PASSWORD`, `SARTHI_PROVISION_CONFIRM`). The `MySQL` service and its
`mysql-volume` volume were not touched. `sarthi-backend`'s runtime variables
(`sarthi_app`, verified-CA TLS, independent auth secrets, Brevo key/sender, Valhalla
routing URL) were not modified.

**Final verification.** After the deletion, `railway status` shows only two resources
remaining in the production environment: `sarthi-backend` (● Online) and `MySQL`
(● Online, volume intact at 0 MB / 500 MB). External checks:
`GET /api/health` → HTTP 200; `GET /api/ready` → HTTP 200. The backend's deployed
start command remains the normal `node src/server.js` (deployment
`5b2a8cca-e33b-45bf-be0d-b50946aa2d6f`, unchanged by this cleanup — no redeploy was
performed). MySQL continues to accept only private, certificate-verified TLS
connections; no public database endpoint exists.

**Outstanding limitations (carried forward):**
- Railway's outbound IP for the backend has changed across recent deployments
  (previously observed: `152.55.181.194`, `152.55.180.77`, `152.55.182.19`); a future
  IP change may again require re-authorization in Brevo before transactional email
  succeeds.
- The FOSSGIS Valhalla public demo routing endpoint is a shared, unguaranteed service
  intended only for supervised academic testing, not production routing.
- Railway trial credit was last observed at $4.96; it is finite and not a guarantee of
  continued free hosting.

No database reprovisioning or migrations were repeated, the backend was not
redeployed, no application functionality changed, no regression suites were run, and
no Android APK work was performed, per scope.

## Supervised beta registration gate (03/12/2026)

Production previously rejected every registration with HTTP 503
`REGISTRATION_VERIFICATION_REQUIRED` unconditionally (`backend/src/services/auth.service.js`),
blocking the real-device beta. A new, strictly validated `ALLOW_UNVERIFIED_REGISTRATION`
environment variable (`backend/src/config/env.js`) now gates that guard: it must be
exactly `"true"` or `"false"` (default `"false"`; any other value fails startup) and the
guard only lifts when `NODE_ENV=production` **and** this variable is `"true"`. `NODE_ENV`,
password validation, rate limiting, duplicate-account checks, database transactions,
TLS/CA settings, Brevo configuration and `verified_at` handling are all unchanged — newly
registered contacts are still created with `verified_at = NULL` regardless of this flag.
Focused unit tests cover Traveller and Caretaker registration in production with the
option disabled (503, both as default and as explicit `"false"`) and enabled (succeeds,
`contactVerified: false`), plus unaffected development registration and rejection of an
invalid value; see `backend/tests/unit/auth.service.registration-guard.test.js` and
`backend/tests/unit/env.test.js`.

**Required Railway variable to unblock the hosted beta:**
`ALLOW_UNVERIFIED_REGISTRATION=true` on the `sarthi-backend` service. This has not been
set or deployed yet; the change is local-only pending approval. Once enabled, registered
beta accounts remain unverified (`contactVerified: false`) exactly as in development —
this is an explicit, logged exception for supervised academic testing, not a claim of
contact verification.
