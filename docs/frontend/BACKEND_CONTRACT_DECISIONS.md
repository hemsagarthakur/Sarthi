# Backend contract decisions needed before frontend integration

**Integration update (28/11/2026):** A1–A4, L2 and the supported part of P2
are implemented. Phase 5/6 adapters use keyset pagination and string IDs. The
place-kind, route-origin and route-metric limitations are resolved truthfully
under D63; P1, P3 and Phase 7 per-journey consent remain open.

Prepared 27/11/2026 (Phase 3I.2B) for the student and the backend agent
(Codex). Backend inspected read-only: `main` at **`a321be0`**. Frontend:
`feature/frontend`. Details and reasoning:
[FRONTEND_BACKEND_HANDOVER.md](FRONTEND_BACKEND_HANDOVER.md).

**Rules kept:** no approved backend security or privacy rule is overridden
here. Each item says who must act: **F** frontend, **B** backend, **S**
student decision.

## 0. Approval status (27/11/2026)

The student approved FD45 and these recommendations for coordination with
the backend:
- keep the backend's 15-character password minimum, with accessible
  passphrase guidance (A1);
- normalize Nepali mobile numbers to `+977` (A2);
- follow the backend's email normalization;
- secure token storage, refresh-token rotation and single-flight refresh;
- restore sessions only after appropriate validation (A4);
- keep `SAR-XXXX-XXXX` link codes;
- localized rate-limit and network errors;
- keep account linking separate from journey-sharing consent, and update
  T10 when the shared contract is final (L1);
- keep D52's link-list privacy while using the separate active-link-checked
  Caretaker contact endpoint for Traveller-initiated dialler handoff (P1);
- keep language and text size device-wide (P2);
- support account-specific journey-sharing preferences (P3);
- recommend nullable journey references for eligible assistance alerts;
- recommend explicit saved-place types;
- keep the prototype, development and production separation, never fall
  back to mock data silently in a backend mode, and keep release HTTPS and
  certificate validation.

**Still open (recorded for explicit review, not assumed approved):**

| ID | Open condition |
|---|---|
| A1 | Whether a security review should be requested if participants find 15 characters too hard. The exact guidance wording, in English and Nepali (Nepali review). |
| A2 | The exact accepted local forms: 10 digits starting 96/97/98; `977…` and `00977…` prefixes; spaces and dashes; landlines refused; other countries only with `+`. |
| A3 | Not covered by the approval: starting the session right after registration and skipping the second sign-in. The current flow stays until reviewed. |
| A4 | The exact validation step (`GET /api/auth/me` before showing account data), and keeping FD29 (sign-out on restart) in prototype mode. |
| L1 | The new T10 wording and its Nepali review; it waits for the backend's per-journey consent contract (Phase 7). |
| L2 | Not covered: accepting that declined requests disappear from the caretaker's list, and whether to add a caretaker Cancel action. |
| P1 | The endpoint and consent design (backend). Whether, until it exists, backend mode shows "no phone number" or hides calling. The alternatives (a number typed on the phone; no calling). |
| P2 | Not covered: also saving language and text size to the account when changed while signed in, and applying account values only on a phone with no saved choice. Until reviewed: device-only. |
| P3 | Field name and default: `journeySharingDefault`, default true per FD40, in the preferences API (backend design). |

## 1. Decisions for the student

| ID | Decision | Recommendation | Who |
|---|---|---|---|
| A1 | New-password rule: app ≥ 8 vs backend ≥ 15 characters, ≤ 72 UTF-8 bytes, blocklist | Keep the backend rule with accessible EN/NE passphrase guidance and localized `PASSWORD_*` messages. Human usability review remains required; never lower it in the app alone. | Approved and implemented 3I.2C.1 |
| A2 | Mobile numbers typed without `+977` | Accept Nepali mobiles typed as `98XXXXXXXX`, `97…`, `96…` (10 digits), with separators, `977…`, `00977…` or `+977…`, and send E.164. Landlines and ambiguous values are refused. | Approved and implemented 3I.2C.1 |
| A3 | After registration | **Approved override:** preserve account-created then sign-in. Revoke the registration session returned by the backend and never store it. | Implemented 3I.2C.1 |
| A4 | App restart (FD29 signs out on restart) | With a backend, restore from secure storage, refresh if needed, and confirm with `GET /api/auth/me`; prototype mode keeps FD29. | Approved and implemented 3I.2C.1 |
| L1 | T10 "Yes, share" when approving a link vs "a link never grants sharing" (D54) | Keep T10 as the approval step. Its wording must say the caretaker sees a trip **only when the traveller shares that trip** (FD40 default and the J02 switch). Consent is then recorded per journey (B, Phase 7). Wording change needs Nepali review. | S, then F + B |
| L2 | Caretaker's declined requests | Declined requests disappear from L02; caretakers can cancel their own pending request. | Implemented 28/11/2026 |
| P1 | Calling a linked person: D52 forbids contact identifiers in link responses | Do **not** change D52 silently. Recommended: a separate, link-checked contact endpoint that returns the other side's mobile number **only after that person agreed to share it** (new per-link consent). Until decided, the app shows "no phone number" in backend mode. Alternatives: let each person type a contact number on their own phone (unverified), or drop in-app calling in backend mode. | S + B |
| P2 | Language and large text: device-wide (app) vs per account (API) | Device settings remain authoritative and work before sign-in; signed-in changes are also saved to the account. Automatic account-to-device application remains deferred. | Implemented supported subset 28/11/2026 |
| P3 | Default journey sharing (FD40/FD43, per account) | Add a backend preference field so the choice follows the account to another phone. Alternative: keep it on the phone only. | S + B |

## 2. Backend changes requested from Codex

Do these in the backend's own phases, with its own tests and approval.
**Nothing here changes an approved rule** except where a student decision
above asks for it.

1. **Verify Phases 4 and 5 before the app connects.** Add automated
   Jest/Supertest tests for every auth, profile and linking endpoint:
   success; validation; role checks; refresh rotation and reuse revoking the
   family; logout and logout-all invalidating access tokens; rate limits with
   `Retry-After`; link-code normalization, expiry, single use and replacement;
   approve, decline and cancel; unlink revoking consents. Record the results
   and mark the phases verified. **The frontend will not connect an
   unverified endpoint.**
2. **Keep the documented contract stable**: envelope
   `{ success, message, code }`, the error codes, `tokenType: "Bearer"`,
   `accessTokenExpiresIn`, `refreshTokenExpiresAt`, the `user` object, role
   strings `traveller` / `caretaker`, string ids, keyset pagination. Document
   any new code before use.
3. **Alerts outside a journey (H-6):** allow `alerts.journey_id` to be NULL
   for `help_request` and `lost`, and keep it required for `delay`,
   `missed_stop` and `cannot_find_destination` (forward-only migration).
   The traveller can ask for help from any screen.
4. **Sharing default (P3, if approved):** add `journey_sharing_default`
   (boolean, default true per FD40) to `user_preferences` and to
   `GET`/`PATCH /api/profile/preferences` as `journeySharingDefault`.
5. **Contact numbers (P1, if approved):** design the consent and a
   link-checked endpoint that returns one number to the other side of an
   **active** link; never list numbers; record the decision next to D52.
6. **Phase 6 — places and requests:**
   - places API (traveller reads own; linked caretakers create, update,
     remove) with an explicit place kind `home | centre | market | other`
     (the app chooses its picture from it; `image_ref` stays for artwork);
   - migrate `place_requests` and add send (one pending per traveller),
     incoming list for linked caretakers, and resolve;
   - routes API returning **verified routes only**, each with `route_type`,
     ordered steps (`step_type`, `instruction_en`, `instruction_ne`), and
     duration, bus, transfer and walking figures.
7. **Phase 7 — journeys, consent, history:**
   - start a journey for a verified route, with a sharing choice that
     creates `journey_progress` consent for the active links;
   - post events (`started`, `step_completed`, `paused`, `resumed`,
     `delay_reported`, `arrived`, `ended`) with an `idempotency_key`;
   - read the traveller's own active journey (resume after a restart);
   - caretaker read of the current journey only with an active link **and**
     active consent;
   - paginated history (traveller: own trips; caretaker: shared trips only).
8. **Phase 9 — alerts:** raise (traveller, idempotency key), list and
   acknowledge (linked recipients only); `delivery_status` stays `pending`
   until a real channel exists. Nothing may report delivery that did not
   happen.
9. **Deferred and blocked:** password recovery, production registration and
   SMS or push delivery stay blocked until a real verification and delivery
   channel is approved. No sample OTP.
10. **Local device testing:** keep `http://localhost:3000` reachable through
    `adb reverse tcp:3000 tcp:3000` (debug builds allow cleartext only to
    `localhost`).

## 3. Frontend changes that need no backend change

Done in 3I.2B:
- `SAR-XXXX-XXXX` codes in the mock.
- 429 results for linking.
- Integration modes; the API client and error mapping.
- Session manager.
- Identifier normalizer.

Done in 3I.2C, after approval:
- Map invalid, expired and used codes to one `LinkCodeInvalid` message.
- Resolve `linkId` for unlink from `GET /api/links`.
- Map request ids to link ids after approval.
- Map the profile to `SignedInAccount` (identifier = email or mobile).
- Map `smsUpdatesEnabled`. `audioGuidanceEnabled` has no app setting and is
  left unchanged.
- Map route and step types:
  - `walk` → walk to stop or walk to destination, by position;
  - `alight` → get off;
  - `arrive` → arrival;
  - `wait` → waiting step;
  - instructions follow the app language.

## 4. Integration order

Each step waits for the backend verification listed above.

1. Auth and session (A1–A4).
2. Profile and preferences (P2, P3).
3. Linking (L1, L2; calling waits for P1).
4. Places, then place requests.
5. Routes (verified data only).
6. Journeys, consent and history.
7. Alerts.
8. Notifications and SMS (needs packages and permissions, each approved).

## 5. Coordination summary for Codex

Copy as-is.

```text
SARTHI frontend → backend coordination (27/11/2026)
Backend inspected: main @ a321be0 (read-only). Frontend: feature/frontend.
Frontend status: UI complete; API client, error mapping and secure session
foundation ready and tested with a fake network. No endpoint is connected.

1. VERIFY BEFORE THE APP CONNECTS (Phases 4 and 5 are "implemented, not verified")
   Add Jest/Supertest tests and record the results for:
   - register, login, refresh, logout, logout-all, me: success, 422 codes
     (PASSWORD_TOO_SHORT / _TOO_LONG / _COMPROMISED, VALIDATION_ERROR),
     409 ACCOUNT_IDENTIFIER_EXISTS, 401 AUTHENTICATION_FAILED,
     429 LOGIN_RATE_LIMITED + Retry-After, refresh rotation, reuse revoking
     the family, logout invalidating access tokens, no-store headers;
   - profile and preferences: GET/PATCH, unknown fields rejected;
   - linking: code creation (traveller only), SAR-XXXX-XXXX normalization,
     10-minute expiry, single use, replacement, 429 limits; request, approve,
     decline, cancel, list (pagination), unlink revoking consents; role and
     ownership checks (403/404).
   The frontend connects only verified endpoints.

2. KEEP STABLE
   Envelope { success, message, code }; error codes; tokenType "Bearer",
   accessTokenExpiresIn, refreshToken, refreshTokenExpiresAt; user object;
   roles "traveller" / "caretaker"; string ids; keyset pagination
   (limit, afterId, nextAfterId). Document any new code before use.
   Keep http://localhost:3000 reachable via `adb reverse` for device tests.

3. APPROVED DIRECTIONS NEEDING BACKEND WORK
   a. Alerts: allow alerts.journey_id NULL for help_request and lost only
      (forward-only migration); keep it required for delay, missed_stop,
      cannot_find_destination.
   b. Account-specific journey-sharing default: add a preference
      (proposed journeySharingDefault, default true) to user_preferences
      and GET/PATCH /api/profile/preferences.
   c. Phone numbers: keep D52. Design a separate consent-based, link-checked
      mechanism that returns one number to the other side of an active
      link, only after that person agreed. Never list numbers.
   d. Places: explicit kind home | centre | market | other (image_ref stays
      for artwork).
   e. Linking stays separate from sharing: per-journey journey_progress
      consent is created when a traveller starts a shared trip (Phase 7).

4. PLANNED PHASES THE APP NEEDS
   - Phase 6: places API (traveller reads; linked caretakers write);
     migrate place_requests + send / incoming / resolve; routes API returning
     verified routes only (route_type, ordered steps with step_type,
     instruction_en, instruction_ne, duration and counts).
   - Phase 7: start journey (verified route, sharing choice → consent),
     events with idempotency_key (started, step_completed, paused, resumed,
     delay_reported, arrived, ended), own active journey (resume),
     caretaker read only with active link AND consent, paginated history
     (caretaker: shared trips only).
   - Phase 9: alerts raise (idempotency key) / list / acknowledge for linked
     recipients; never report delivery that did not happen.

5. BLOCKED (do not build without a real channel and approval)
   Password recovery, production registration (503), SMS/push delivery.
   No sample OTP.

6. OPEN STUDENT DECISIONS (do not assume)
   A1 security review if 15 characters proves too hard; A2 exact local
   mobile forms; A3 session straight after registration; A4 /me validation
   on restore; L1 T10 wording; L2 declined requests and Cancel; P1 contact
   consent design; P2 also syncing language/text size to the account;
   P3 field name and default.

Integration blockers: backend verification of Phases 4–5; decisions above;
no verified route data; no physical-device run yet; Nepali review, TalkBack,
artwork approval and human safety validation pending.
```
