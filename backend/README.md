# Sarthi backend

This directory contains the local Node.js and Express.js REST foundation for
Sarthi's traveller and caregiver application. Phase 1D.4 adds a runnable
localhost server and one API-process health route. Database, authentication
and application APIs are not implemented.

## Requirements and conventions

- Verified locally: Node.js v24.13.0 and npm 11.6.2 on macOS ARM64.
- Use CommonJS (`require` and `module.exports`) consistently. `package.json`
  explicitly sets `"type": "commonjs"`.
- The entry point is `src/server.js`; `src/app.js` exports the Express app
  without listening so it can be tested independently later.
- The development server binds to `127.0.0.1:3000` only.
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

Intentionally empty directories contain `.gitkeep` files so Git can track
the structure.

## Setup and running

Copy `.env.example` to `.env` for local work if `.env` does not already exist.
The local file is ignored by Git. External process variables take precedence
over values loaded by dotenv. Supported values:

| Variable | Local default | Rule |
|---|---|---|
| `NODE_ENV` | `development` | `development`, `test` or `production` |
| `HOST` | `127.0.0.1` | Local development must bind to loopback; production must specify a host |
| `PORT` | `3000` | Integer 1–65535; production must specify a port |
| `CORS_ORIGINS` | empty | Comma-separated exact browser origins; HTTPS only in production |

For example, `CORS_ORIGINS=http://localhost:4200` permits that browser
origin during local development. An empty list grants no browser origin.
Native Android, curl and other clients without an `Origin` header still work;
this preserves future `adb reverse` localhost development. CORS is a browser
access policy, not authentication or authorization. Helmet sets HTTP security
headers, but does not add authentication, authorization or HTTPS transport.
The app also omits `X-Powered-By` and limits JSON bodies to 100 KB.

Verify headers and an allowed preflight with:

```bash
curl -i http://localhost:3000/api/health
curl -i -H 'Origin: http://localhost:4200' http://localhost:3000/api/health
curl -i -X OPTIONS -H 'Origin: http://localhost:4200' \
  -H 'Access-Control-Request-Method: GET' http://localhost:3000/api/health
```

Set `CORS_ORIGINS=http://localhost:4200` in the ignored `.env` before the
allowed-origin checks. Confirm `Content-Security-Policy` is present,
`X-Powered-By` is absent, and only the approved origin receives
`Access-Control-Allow-Origin`. An unapproved origin should receive no such
header. Invalid environment settings stop startup with a clear error.

The production dependencies are Express 5.3.0, dotenv 18.0.10, cors 2.8.6 and
helmet 8.3.0. Development dependencies are nodemon 3.1.11, Jest 29.7.0 and
supertest 7.3.2. Jest and nodemon are pinned to exact versions; use `npm ci`
with the tracked `package-lock.json` when a
reproducible install is needed. Jest and nodemon are held below newer releases
because the newer dependency graph produced 19 moderate audit findings; the
reviewed lockfile currently reports zero. Jest's transitive `glob@7` and
`inflight` still emit deprecation warnings; recheck this choice at a later
dependency review.

Run from `backend/`:

```bash
npm start
# In another terminal:
curl -i http://localhost:3000/api/health
# Stop the server with Ctrl+C in its terminal.
```

For automatic restarts during local development, use `npm run dev` instead
of `npm start`; stop it with Ctrl+C. The health route returns HTTP 200,
`Content-Type: application/json`, and
`{"success":true,"message":"Sarthi API is running","status":"healthy"}`.
It indicates only that the API process responds. It does not check MySQL or
other services.

## API response and error convention

Successful responses use `{ "success": true, "message": "..." }` plus only
route-specific fields. The health response keeps its existing `status` field
and exact JSON contract. Errors use
`{ "success": false, "message": "...", "code": "STABLE_CODE" }`.
Current errors are 400 `INVALID_JSON`, 404 `NOT_FOUND`, 413
`PAYLOAD_TOO_LARGE`, and 500 `INTERNAL_SERVER_ERROR`. Future handlers can
throw `AppError(statusCode, safeMessage, code)` for expected errors; invalid
arguments normalize to a generic 500. Unexpected exceptions never send their
message or stack to the client. The server logs only a generic marker for
unexpected errors, without request content.

Middleware runs in this order: Helmet/CORS, 100 KB JSON parser, API routes,
not-found handler, error handler. Express 5 forwards rejected asynchronous
handlers to the error middleware. If headers were already sent, handling is
delegated to Express rather than attempting a second response.

After starting `npm start` in `backend/`, check the current responses with:

```bash
curl -i http://127.0.0.1:3000/api/health
curl -i http://127.0.0.1:3000/api/missing
curl -i -X POST -H 'Content-Type: application/json' --data '{bad' http://127.0.0.1:3000/api/health
head -c 110000 /dev/zero | tr '\0' a | curl -i -X POST -H 'Content-Type: application/json' --data-binary @- http://127.0.0.1:3000/api/health
```

Use a different configured `PORT` if 3000 is occupied. The 500 case was
verified with an isolated in-memory harness; there is no public route that
intentionally fails. The full Jest test suite is Phase 1D.7; there is still
no `npm test` script.

Inspect package metadata with `npm pkg get name version private type main`
and resolved packages with `npm ls --depth=0`.
