# Sarthi backend

This directory is reserved for the planned Node.js and Express.js REST API for
Sarthi's traveller and caregiver application. Phase 1D.2 establishes package
metadata and directories only; it does not contain a runnable server, routes,
database connection, authentication or installed packages.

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

Dependency installation is pending Phase 1D.3. Express startup and a health
endpoint are pending Phase 1D.4; configuration, middleware and error handling
follow in 1D.5–1D.6. Test and server commands will be added only when the
corresponding implementations exist. The full backend verification is 1D.7.

For now, inspect the package metadata with `npm pkg get name version private
type main` from this directory. There is no `npm start` or `npm test` command
yet.
