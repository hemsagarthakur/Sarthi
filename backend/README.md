# Sarthi backend

This directory is reserved for the planned Node.js and Express.js REST API for
Sarthi's traveller and caregiver application. Phase 1D.2 establishes package
metadata and directories. Phase 1D.3 installed the foundation packages; there
is still no runnable server, route, database connection or authentication.

## Requirements and conventions

- Verified locally: Node.js v24.13.0 and npm 11.6.2 on macOS ARM64.
- Use CommonJS (`require` and `module.exports`) consistently. `package.json`
  explicitly sets `"type": "commonjs"`.
- The planned entry point is `src/server.js`; it does not exist yet.
- The planned development port is 3000. No process was listening on it during
  Phase 1D.1 verification.
- Keep credentials out of Git. A future `.env.example` may document variable
  names without real values; local `.env` files are ignored.

## Structure

| Directory | Planned responsibility |
|---|---|
| `src/config/` | Validated environment and service configuration |
| `src/controllers/` | HTTP request handling |
| `src/routes/` | Express route definitions |
| `src/middleware/` | Cross-cutting request and security checks |
| `src/services/` | Application operations and integrations |
| `src/models/` | Domain and data models |
| `src/validators/` | Input validation |
| `src/utils/` | Small shared helpers |
| `tests/unit/` | Isolated module tests |
| `tests/integration/` | API integration tests |

The directories currently contain `.gitkeep` files so Git can track the
intentional structure.

## Setup and running

The production dependencies are Express 5.3.0, dotenv 18.0.10, cors 2.8.6 and
helmet 8.3.0. Development dependencies are nodemon 3.1.11, Jest 29.7.0 and
supertest 7.3.2. Jest and nodemon are pinned to exact versions; use `npm ci`
with the tracked `package-lock.json` when a
reproducible install is needed. Jest and nodemon are held below newer releases
because the newer dependency graph produced 19 moderate audit findings; the
reviewed lockfile currently reports zero. Jest's transitive `glob@7` and
`inflight` still emit deprecation warnings; recheck this choice at a later
dependency review.

Express startup and a health
endpoint are pending Phase 1D.4; configuration, middleware and error handling
follow in 1D.5–1D.6. Test and server commands will be added only when the
corresponding implementations exist. The full backend verification is 1D.7.

For now, inspect package metadata with `npm pkg get name version private type
main` and resolved packages with `npm ls --depth=0`. There is no `npm start`
or `npm test` command yet.
