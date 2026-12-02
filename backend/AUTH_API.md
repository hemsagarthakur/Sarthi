# Authentication API contract

Status: **Phase 4 authentication plus Phase 11.1 password recovery implemented
and connected to Flutter (02/12/2026)**

The isolated MySQL/Supertest acceptance gate passes 17/17 tests. The complete
backend regression passes 73/73 tests, and an actual HTTP Flutter check passes
registration, separate sign-in, `/me`, refresh rotation and logout. See
[`../docs/integration/AUTHENTICATION_VERIFICATION.md`](../docs/integration/AUTHENTICATION_VERIFICATION.md).

Base path: `/api/auth`

All requests and responses use JSON. Authentication responses include
`Cache-Control: no-store` and `Pragma: no-cache`. Tokens must never be logged.
The Flutter client must store access and refresh tokens only in Flutter Secure
Storage, never SharedPreferences, SQLite, analytics or crash reports.

## Common token response

Registration, login and refresh return these fields in the standard success
envelope:

```json
{
  "success": true,
  "message": "Login successful",
  "tokenType": "Bearer",
  "accessToken": "<HS256 JWT>",
  "accessTokenExpiresIn": 900,
  "refreshToken": "<opaque 256-bit base64url token>",
  "refreshTokenExpiresAt": "2026-12-27T10:00:00.000Z",
  "user": {
    "id": "42",
    "role": "traveller",
    "displayName": "Example Name",
    "email": "person@example.com",
    "mobile": null,
    "accountStatus": "active",
    "activatedAt": "2026-11-27T10:00:00.000Z",
    "contactVerified": false,
    "verifiedAt": null
  }
}
```

The access token is valid for 15 minutes and contains `sub` (user ID), `sid`
(refresh-session row ID), `role`, `iss=sarthi-api`, `aud=sarthi-mobile`, `iat`,
`exp` and `jti`. Protected requests recheck the referenced session and active
account in MySQL, so logout, family revocation and session rotation invalidate
access tokens tied to the revoked row.

Refresh tokens have a 30-day absolute lifetime, rotate on every successful use
and are exchanged only through JSON bodies. Only SHA-256 hashes are stored.
Reusing a rotated/revoked token revokes every row in its token family.

`JWT_ACCESS_SECRET` must exist only in ignored `backend/.env`, use base64url
text that decodes to at least 32 cryptographically random bytes, and never
appear in source, logs or responses. To rotate it, generate a new secret,
replace the ignored value during a controlled restart and revoke every active
`auth_refresh_sessions` row. That invalidates old access-token signatures and
all old refresh sessions; users must authenticate again. A production rollout
needs coordinated key rotation rather than an unplanned in-place change.

## `POST /register`

Authentication: none.

Request:

```json
{
  "role": "traveller",
  "displayName": "Example Name",
  "email": "person@example.com",
  "mobile": "+9779812345678",
  "password": "a long private passphrase",
  "deviceLabel": "My Android phone"
}
```

- `role` is exactly `traveller` or `caretaker`.
- At least one of `email` or `mobile` is required; both are allowed.
- Email is trimmed and lowercased. Mobile must be a valid canonical E.164
  number. Each supplied identifier is unique.
- `displayName` is 1–100 Unicode characters after outer trimming.
- Password is at least 8 Unicode characters and no more than 72 UTF-8 bytes.
  Spaces and Unicode are allowed. Common compromised values are rejected.
- `deviceLabel` is optional and limited to 120 characters.
- Unknown fields are rejected. Clients cannot set account status, verification,
  activation, timestamps or any user ID.

Success: HTTP 201, message `Account created`, common token response. The local
prototype activates the account immediately but leaves `verifiedAt` null and
`contactVerified` false. Production registration returns 503 until genuine
contact verification is implemented.

Errors:

| Status | Code | Meaning |
|---|---|---|
| 409 | `ACCOUNT_IDENTIFIER_EXISTS` | Email or mobile already belongs to an account. |
| 422 | `VALIDATION_ERROR` | Invalid role, identifier, name or request shape. |
| 422 | `PASSWORD_TOO_SHORT` | Fewer than 15 Unicode characters. |
| 422 | `PASSWORD_TOO_LONG` | More than 72 UTF-8 bytes. |
| 422 | `PASSWORD_COMPROMISED` | Exact match in the local common-password blocklist. |
| 503 | `REGISTRATION_VERIFICATION_REQUIRED` | Production registration is blocked until real verification exists. |

## `POST /login`

Authentication: none.

Request:

```json
{
  "identifier": "person@example.com",
  "password": "a long private passphrase",
  "deviceLabel": "My Android phone"
}
```

`identifier` is a normalized email or canonical E.164 mobile number. Success:
HTTP 200, message `Login successful`, common token response.

Invalid account, password or disabled-account cases all return HTTP 401,
`AUTHENTICATION_FAILED`, and the same generic message. The endpoint permits at
most five failed attempts per normalized identifier across IP addresses, ten
total attempts per identifier/IP pair, and 50 total attempts per IP in a
rolling 15-minute window. A limited request returns HTTP 429,
`LOGIN_RATE_LIMITED`, plus `Retry-After` seconds.

The limiter is process-local and suitable only for the approved single-instance
development environment. Public/multi-instance deployment requires a trusted
proxy configuration and a persistent shared limiter before launch.

## Password recovery

Password recovery is email-only and shared by Traveller and Caretaker roles.
Every request response is conditional so it does not disclose whether an email
is registered. OTPs, passwords, API keys and reset authorizations are never
logged.

### `POST /password-reset/request` and `POST /password-reset/resend`

```json
{ "role": "traveller", "email": "person@example.com", "locale": "en" }
```

`locale` is `en` or `ne`. Success is HTTP 202 with `cooldownSeconds: 60` and
`expiresInSeconds: 300`. The message says only that a code will arrive if the
account is eligible and Brevo accepted the email; it never confirms account
existence or delivery. Resend invalidates every previous OTP for the address.

Defaults are five requests per account/email and 20 per IP per rolling hour, a
60-second per-email cooldown, and 100 pending/accepted sends per UTC day. HTTP
429 includes `Retry-After`; these limits are configurable by environment.
Counters are durable MySQL rows and work across deployment instances.
Production trusts one front-proxy hop for the IP address.

### `POST /password-reset/verify`

```json
{ "role": "traveller", "email": "person@example.com", "otp": "123456" }
```

The cryptographically generated code expires after five minutes. Only its
HMAC-SHA-256 digest under `PASSWORD_RESET_HMAC_SECRET` is stored. Five
incorrect attempts invalidate it. Success returns a random 256-bit
`resetAuthorization` valid for ten minutes; only its SHA-256 digest is stored
and the OTP is removed. Errors are `PASSWORD_RESET_CODE_INVALID`,
`PASSWORD_RESET_CODE_EXPIRED` and `PASSWORD_RESET_ATTEMPTS_EXCEEDED`.

### `POST /password-reset/complete`

```json
{
  "resetAuthorization": "<43-character base64url value>",
  "newPassword": "a new private passphrase"
}
```

The existing password policy and bcrypt cost apply. Success atomically changes
the password, consumes the authorization, invalidates other recovery requests
and revokes every refresh session. Replay or expiry returns HTTP 401
`PASSWORD_RESET_AUTHORIZATION_INVALID`.

Brevo is called over `https://api.brevo.com/v3/smtp/email` using native fetch,
an abort timeout, plain-text plus accessible HTML content and the restricted
API-key header. Provider rejection/timeout marks the row failed and removes
its OTP; the generic public response never claims delivery.

## `POST /refresh`

Authentication: none; the refresh token is the credential.

Request:

```json
{ "refreshToken": "<opaque refresh token>" }
```

Success: HTTP 200, message `Session refreshed`, common token response containing
new access and refresh tokens. The submitted refresh token becomes unusable.
Missing, malformed, unknown, expired, revoked or reused tokens return HTTP 401
with `REFRESH_TOKEN_INVALID`. Do not retry an old token after a successful
rotation; concurrent reuse revokes the family.

## `POST /logout`

Authentication: `Authorization: Bearer <accessToken>`.

No request body; non-empty bodies are rejected. Revokes the current token
family. Success: HTTP 200:

```json
{ "success": true, "message": "Current session logged out" }
```

## `POST /logout-all`

Authentication: `Authorization: Bearer <accessToken>`.

No request body; non-empty bodies are rejected. Revokes every refresh session
for the authenticated user, including the caller. Success: HTTP 200:

```json
{ "success": true, "message": "All sessions logged out" }
```

## `GET /me`

Authentication: `Authorization: Bearer <accessToken>`.

Success: HTTP 200 with the safe `user` object shown above. Password hashes,
refresh hashes, session-family IDs and internal database fields are never
returned.

## Protected-endpoint errors

Missing, malformed, expired, incorrectly signed, wrong issuer/audience,
unsupported-algorithm, revoked-session, expired-session, disabled-account or
role-mismatch credentials return HTTP 401 `ACCESS_TOKEN_INVALID` with the same
generic `Authentication required` message. Future role-restricted routes use
HTTP 403 `ROLE_FORBIDDEN`; registration cannot change an existing role.

## Deferred workflows

Registration email verification and SMS delivery remain outside Phase 11.1.
The Figma sample OTP is never accepted.
