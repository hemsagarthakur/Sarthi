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
are not migrations and have not changed the database.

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
followed in Phase 1E.5; migrations remain a future checkpoint.

Phase 1E.5 subsequently used the rotated `sarthi_app` credential from ignored
`backend/.env` for read-only verification. The mysql2 pool authenticated to
MySQL 9.5.0, selected `sarthi`, returned `1`, reported the intended account,
found no tables, reused sequential access and closed cleanly. The API now has a
separate bounded database readiness check; liveness remains independent.
Schema migrations, tables and application data remain unimplemented.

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
