# Sarthi database foundation

Phase 1E uses a local MySQL database named `sarthi`, with `utf8mb4` and
`utf8mb4_0900_ai_ci`. The application account is
`'sarthi_app'@'127.0.0.1'`, which limits it to TCP connections from the local
loopback host. Phase 1E.2 created the database and restricted account but no
tables, seed data or application schema.

Phase 2.1 now has an approved documentation-only schema design. See
[SCHEMA_DESIGN.md](SCHEMA_DESIGN.md) for scope, relationships, authorization
and deletion policy, and [DATA_DICTIONARY.md](DATA_DICTIONARY.md) for approved
columns, keys, constraints and indexes. Phase 2.1 is **Completed**. These files
remain the design authority for the Phase 2.2 migrations.

Phase 2.2 is **Completed**. The local `sarthi` database contains the 13 approved
essential application tables and `_schema_migrations`.

Phase 2.3 is **Completed**. The local database additionally contains 47
fictional development records across the eight foundation tables used by the
documented demonstration workflows. No deferred table, authentication feature,
application API, journey, consent, alert or GPS sample was created.

Phase 2.4 and overall Phase 2 are **Completed**. The implemented schema,
migration ledger, seed runner and database helpers were reviewed together with
the authorization/deletion rules and found consistent. The feature-layer
contract is documented in
[`backend/ARCHITECTURE.md`](../backend/ARCHITECTURE.md). Feature repositories,
authentication, application APIs and their access-control tests remain assigned
to Phase 4 and later phases; no database object or record changed in 2.4.

Phase 4 backend implementation adds three approved migrations. Migration 014
separates account activation (`activated_at`) from genuine contact verification
(`verified_at`), migration 015 adds `auth_refresh_sessions`, and migration 016
requires the service to supply a UTC session creation time. The local database
now has 14 application tables and 16 migration-ledger records. Contact
verification and password recovery tables remain deferred until a real
email/SMS delivery workflow is approved. Automated authentication verification
and Flutter integration are pending, so Phase 4 is not marked Completed.

Phase 5 profile and account-linking APIs reuse the approved Phase 2 tables and
require no schema migration. They implement display-name/preferences updates,
HMAC-only ten-minute link codes, caretaker requests, traveller decisions,
many-to-many relationship listing/reactivation and atomic unlink/consent
revocation. Existing request, relationship and consent rows are retained.
Phase 5 is **Implemented**, with automated verification and Flutter integration
pending.

Phase 6 adds migration 017 for targeted `place_requests`. Each request belongs
to one traveller and one exact traveller–caretaker relationship; fulfilment
creates one saved destination, while traveller cancellation or unlinking keeps
the historical row in a terminal state. The local database now has 15
application tables and 17 migration-ledger records. Destination removal is
soft, and route/step rows remain available to historical journeys. The
destination/route backend is **Implemented**, with automated verification and
Flutter integration pending.

## Development demonstration seeds

The organized fixture and its scope notes are in `seeds/`. From `backend/`, run:

```bash
npm run seed
npm run seed:verify
```

The seed runner uses only the restricted runtime account from ignored
`backend/.env`; it never loads `database/.env.admin`. It is hard-disabled when
`NODE_ENV` is not `development`, checks the exact migration ledger and applies
the fixture in one DML transaction. Matching records are counted as existing.
It performs no upsert, update, delete or reset; a conflicting stable key stops
the run and rolls it back so existing user data is not overwritten.

The fixture uses reserved `.example` identities and creates four preferences,
three approved account relationships, six familiar places, four inactive draft
routes and 20 bilingual steps. Every route says it is fictional demonstration
data and not verified live transport information. Coordinates are null. No raw
link code, known password, journey, sharing-consent, alert or GPS record is in
the fixture.

For an independent read-only review, authenticate interactively as
`sarthi_app` without putting its password on the command line and run:

```sql
SELECT 'users' AS record_type, COUNT(*) AS fixture_count
FROM users WHERE email LIKE '%@sarthi-demo.example'
UNION ALL
SELECT 'preferences', COUNT(*)
FROM user_preferences p JOIN users u ON u.id = p.user_id
WHERE u.email LIKE '%@sarthi-demo.example'
UNION ALL
SELECT 'links', COUNT(*)
FROM traveller_caretaker_links l
JOIN users t ON t.id = l.traveller_id
JOIN users c ON c.id = l.caretaker_id
WHERE t.email LIKE '%@sarthi-demo.example'
  AND c.email LIKE '%@sarthi-demo.example'
UNION ALL
SELECT 'places', COUNT(*)
FROM places p JOIN users u ON u.id = p.traveller_id
WHERE u.email LIKE '%@sarthi-demo.example'
UNION ALL
SELECT 'routes', COUNT(*)
FROM routes r JOIN users u ON u.id = r.traveller_id
WHERE u.email LIKE '%@sarthi-demo.example'
UNION ALL
SELECT 'route_steps', COUNT(*)
FROM route_steps s
JOIN routes r ON r.id = s.route_id
JOIN users u ON u.id = r.traveller_id
WHERE u.email LIKE '%@sarthi-demo.example';

SELECT verification_status, active, COUNT(*) AS fixture_routes
FROM routes r JOIN users u ON u.id = r.traveller_id
WHERE u.email LIKE '%@sarthi-demo.example'
GROUP BY verification_status, active;
```

Expected counts are 4 users, 4 preferences, 3 links, 6 places, 4 routes and 20
route steps; all four routes must report `draft` and `active = 0`. Link codes
and requests are verified by `npm run seed:verify` without displaying hashes.

## Versioned migrations

The `migrations/` directory contains the 13 original forward-only table
migrations, three approved Phase 4 authentication migrations, the Phase 6
targeted-place-request migration, the Phase 8 latest-location migration and two
Phase 9 alert-context/contact-access migrations.

Phase 7 required no new migration. Migrations 009–011 already implement the
approved journey state, globally idempotent event ledger and append-only
per-link consent intervals used by the journey API.
Migration 018 adds latest-only journey locations. Migration 019 permits only
the approved standalone assistance types, adds per-Traveller idempotency and
recipient contact-access timestamps. Because that file alters two tables,
migration 020 records the final `alert_recipients` checksum for strict drift
verification on both fresh and upgraded databases.
From `backend/`, use:

```bash
npm run migrate:status
npm run migrate
npm run migrate:verify
```

The runner at `backend/scripts/migrate-database.js` parses credentials only
from the ignored `database/.env.admin`; it never loads the file into Express or
copies values into process environment. The target database name is fixed as
`sarthi`. `migrate:status` performs a read-only preflight and rejects unknown
tables/records, missing tables, file checksum changes, live schema drift and
untracked partial DDL. `migrate` uses an advisory lock and records version,
filename, target table, file checksum, live `SHOW CREATE TABLE` checksum and
execution time. A recorded version is skipped on every later run.

`migrate:verify` requires all 20 recorded versions, checks migration-file and
current live-schema checksums and rechecks the runtime account's exact DML-only
privileges. It permits existing rows; fixture consistency remains the separate
responsibility of `npm run seed:verify`.

MySQL DDL performs implicit commits. The 20-file sequence is not atomic and the
project intentionally has no automatic down migration. If a file fails, stop:
do not claim rollback. Record the runner's actual table and version output and
inspect the state before a reviewed forward recovery. The first migration 014
attempt committed its ledger-index and `activated_at` changes before a later
constraint conflict stopped it. The file was made repeat-safe for that exact
partial state and then 014–015 completed successfully. A subsequent read-only
timezone check found `SYSTEM` at +05:30 and zero session rows, so migration 016
removed the mixed-clock default before authentication data existed.

### Independent student verification

The npm status/verify commands above print no credential. For a second,
interactive read-only check, authenticate without placing the password on the
command line:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p sarthi
```

Then run:

```sql
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'sarthi'
ORDER BY TABLE_NAME;

SELECT version, name, table_name, applied_at
FROM sarthi._schema_migrations
ORDER BY version;

SELECT CONSTRAINT_TYPE, COUNT(*) AS constraint_count
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'sarthi'
  AND TABLE_NAME <> '_schema_migrations'
GROUP BY CONSTRAINT_TYPE
ORDER BY CONSTRAINT_TYPE;

SHOW CREATE TABLE sarthi.journey_sharing_consents;
SHOW GRANTS FOR 'sarthi_app'@'127.0.0.1';
```

Expected inventory: `_schema_migrations`, the 13 Phase 2 names in
[DATA_DICTIONARY.md](DATA_DICTIONARY.md), `auth_refresh_sessions` and
`place_requests` and `journey_locations`, with 20 ordered ledger rows. No
contact-verification/recovery
table is expected.
`SHOW GRANTS` may include global `USAGE`, which grants no
capability; the only `sarthi.*` privileges must be `SELECT`, `INSERT`, `UPDATE`
and `DELETE`, without grant option.

The student manually verified MySQL 9.5.0 at `127.0.0.1:3306`, the configured
character set and collation, the exact account host, its four schema-level
privileges, successful restricted-user authentication, `SELECT 1`, and an
empty `SHOW TABLES` result. Phase 1E.2 is therefore complete.

## Responsibilities and privileges

The application account receives only `SELECT`, `INSERT`, `UPDATE` and
`DELETE` on `sarthi.*`. It must not receive global privileges, `GRANT OPTION`,
or schema-changing privileges such as `CREATE`, `ALTER` or `DROP`. Future
migrations will use a separate administrative or migration workflow rather
than the runtime application account.

Root or another authorized administrator owns database and account creation,
privilege review, password rotation and future migration access. Application
code must obtain its password from ignored environment configuration. Never
put a real root or application password in this directory, shell history,
source code, documentation or Git.

## Local credential separation

Runtime variables are documented in `backend/.env.example`; the application
loads only the ignored `backend/.env` and must use `sarthi_app`. The tracked
`.env.admin.example` documents an administrator used only by approved
initialization or migration operations; its local `.env.admin` copy is ignored.
The Express process never loads the administrative file. Any password
that was previously disclosed outside its intended local secret store must be
rotated manually before future automated use; this project does not reset or
rotate credentials automatically.

## Manual initialization

First authenticate interactively. Enter the root password only at the MySQL
prompt:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p
```

Before creating anything, run these read-only preflight queries:

```sql
SELECT SCHEMA_NAME
FROM INFORMATION_SCHEMA.SCHEMATA
WHERE SCHEMA_NAME = 'sarthi';

SELECT User, Host
FROM mysql.user
WHERE User = 'sarthi_app' AND Host = '127.0.0.1';
```

If either query returns a row, stop. Inspect the existing object; do not drop,
replace or reset it. Otherwise, choose a strong local application password and
run the following in the same authenticated session, replacing the placeholder
only in the terminal. Do not edit the tracked template with the real password.

```sql
CREATE DATABASE sarthi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

CREATE USER 'sarthi_app'@'127.0.0.1'
  IDENTIFIED BY 'REPLACE_WITH_STRONG_LOCAL_PASSWORD';

GRANT SELECT, INSERT, UPDATE, DELETE
  ON sarthi.*
  TO 'sarthi_app'@'127.0.0.1';
```

The tracked [initialize.sql](initialize.sql) contains the same reviewed
template. Do not execute it until its placeholder has been replaced in a
private, untracked copy or directly in the interactive session.

## Administrative verification

While authenticated as root, verify the database settings, account and grants:

```sql
SELECT SCHEMA_NAME, DEFAULT_CHARACTER_SET_NAME, DEFAULT_COLLATION_NAME
FROM INFORMATION_SCHEMA.SCHEMATA
WHERE SCHEMA_NAME = 'sarthi';

SELECT User, Host
FROM mysql.user
WHERE User = 'sarthi_app' AND Host = '127.0.0.1';

SHOW GRANTS FOR 'sarthi_app'@'127.0.0.1';

SELECT PRIVILEGE_TYPE, IS_GRANTABLE
FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE GRANTEE = '''sarthi_app''@''127.0.0.1''';

SELECT PRIVILEGE_TYPE, IS_GRANTABLE
FROM INFORMATION_SCHEMA.SCHEMA_PRIVILEGES
WHERE GRANTEE = '''sarthi_app''@''127.0.0.1'''
  AND TABLE_SCHEMA = 'sarthi'
ORDER BY PRIVILEGE_TYPE;

SELECT COUNT(*) AS table_count
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'sarthi';
```

Expected results are one `sarthi` schema using the configured character set
and collation, one exact host-bound account, no rows for global privileges,
only the four required schema privileges with `IS_GRANTABLE = 'NO'`, and a
table count of zero. `SHOW GRANTS` may also display `USAGE ON *.*`; `USAGE`
does not grant an administrative capability.

Finally, leave the root session and authenticate as the application account:

```bash
mysql -h 127.0.0.1 -P 3306 -u sarthi_app -p sarthi
```

Enter its password only at the prompt, then run:

```sql
SELECT 1 AS connection_test;
SHOW TABLES;
```

The student reported the expected non-secret results. Phase 1E.3 installed
mysql2 3.24.6 and verified its CommonJS and promise interfaces without making
a database connection. Phase 1E.4 added validated runtime configuration and a
lazy reusable pool without connecting. Live connectivity and readiness
followed in Phase 1E.5; migrations were still a future checkpoint at that time.

Phase 1E.5 subsequently used the rotated `sarthi_app` credential from ignored
`backend/.env` for read-only verification. The mysql2 pool authenticated to
MySQL 9.5.0, selected `sarthi`, returned `1`, reported the intended account,
found no tables, reused sequential access and closed cleanly. The API now has a
separate bounded database readiness check; liveness remains independent.
That empty-schema result is historical Phase 1 evidence; Phase 2.2 has now
created the approved schema without inserting application data.

## Repeatable runtime verification

From `backend/`, run:

```bash
npm run test:db
```

This command uses only the restricted runtime configuration in ignored
`backend/.env`. It performs read-only checks for `SELECT 1`, database/account
identity, MySQL version, character set and collation, exact approved grants,
schema table count, connection release/reuse and pool shutdown. It never loads
`database/.env.admin`, prints no credential or connection string, and returns a
non-zero status on failure. Normal `npm test` remains independent of MySQL and
local credentials.

Phase 1E.6 observed zero tables, as expected before Phase 2. The command treats
the table count as informational so it remains useful after migrations create
the application schema. Final checks again confirmed only `USAGE` globally and
`SELECT`, `INSERT`, `UPDATE`, `DELETE` on `sarthi.*`; no account, password,
grant, schema object or record was modified.
