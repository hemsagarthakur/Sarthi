# Safety assistance and alerts API

Status: **Phase 9 completed and connected (29/11/2026)**

All routes require a valid bearer session, use the standard `{success,
message, ...}` envelope, and return `Cache-Control: no-store`. IDs are decimal
strings and timestamps are UTC ISO-8601 values.

| Method and path | Role | Purpose |
|---|---|---|
| `POST /api/alerts` | Traveller | Create an assistance alert with `alertType`, `includeCurrentStep`, explicit `shareContact` and a UUID v4 `idempotencyKey`. |
| `GET /api/alerts?travellerId=...` | Caretaker | List newest-first alert history for one actively linked Traveller. Optional `beforeId` and `limit` provide bounded pagination. |
| `POST /api/alerts/:id/acknowledge` | Caretaker recipient | Record that this recipient saw the alert. Repeating it is idempotent. |
| `GET /api/alerts/:id/contact` | Caretaker recipient | Return the Traveller's number only while that alert's explicit 24-hour contact access is valid. |

Supported `alertType` values are `help_request`, `lost`, `missed_stop`,
`delay`, and `cannot_find_destination`. HELP, lost, and cannot-find-destination
may be raised without a journey. Delay and missed-stop require the Traveller's
current active or paused journey. A route step is included only when the app
explicitly requests it and a journey is active. No alert changes progress or
location-sharing consent.

`shareContact` is true only after the assistance screen displays the localized
24-hour contact notice and the Traveller submits. It remains false for the
journey bus-delay shortcut, which does not show that notice. A false value
leaves both recipient contact timestamps null, so the contact endpoint returns
no number for that alert.

Creation snapshots every active Traveller–Caretaker link into a separate
recipient row. A request with the same Traveller/idempotency key returns the
existing alert; a repeated open alert with the same type and journey context
within 30 seconds is also returned rather than inserted. With no active
Caretaker, creation fails with `ALERT_NO_ACTIVE_CARETAKER` instead of claiming
delivery.

An authenticated Caretaker subscribes with Socket.IO event
`alerts:subscribe` and `{travellerId}`. The server rechecks the active link on
subscription, periodically while connected, and immediately before delivery.
It emits `alert:new` only to an alert recipient. `delivery_status` becomes
`notified` and `notified_at` is set only after that client acknowledges the
event with `{success: true}`; otherwise REST history remains available with
`pending`. Unlinking emits `alerts:revoked` and removes further REST, contact,
acknowledgement, and realtime access.

Alert acknowledgement is recipient-specific. It does not resolve the alert,
prove phone contact, contact emergency services, or guarantee a response.
Calling opens the platform dialler only after a fresh authorized contact lookup;
Sarthi never reports that a call was answered.

Migrations 019–020 make `journey_id` nullable only for appropriate standalone
types, add per-Traveller UUID idempotency, and add checked alert-recipient
contact-access timestamps. They do not add GPS access, SMS, external push, or
an external emergency integration.
