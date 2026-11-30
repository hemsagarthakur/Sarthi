# Phase 8.3 controlled emulator journey fixture

This development-only fixture prepares one fictional route for the existing
Traveller/Caretaker pair. It never creates users, changes links, modifies the
GPS implementation, or represents the route as genuine transport information.

## Safety boundary

- The command requires `NODE_ENV=development`, database `sarthi`, and the
  restricted `sarthi_app` account.
- `--traveller-id` must identify an existing active Traveller with an active
  Caretaker link.
- An unambiguous existing active place named `home` is reused. If none exists,
  a clearly marked fixture home is created. Existing places are never edited.
- Setup is idempotent. Cleanup retires the fixture route and soft-deactivates
  only places whose address carries the exact fixture marker. Historical
  journey rows remain valid.
- API verification refuses to run while the Traveller has an active journey.
  It creates short-lived authentication sessions and one temporary shared
  journey, exercises the real Express routes, ends it, then deletes only those
  temporary verification records.

## Setup, API verification, and cleanup

Use the numeric ID of the already linked Traveller account:

```bash
cd backend
npm run fixture:journey -- setup --traveller-id <traveller-id>
npm run fixture:journey -- verify --traveller-id <traveller-id>
```

The setup output gives the origin, destination and route IDs. The verify command
checks Traveller and Caretaker route discovery, six bilingual steps, journey
start, shared Caretaker visibility, and journey ending through the implemented
APIs. It does not leave its verification journey or sessions behind.

After manual testing, first end the journey in the Traveller app, then run:

```bash
cd backend
npm run fixture:journey -- cleanup --traveller-id <traveller-id>
```

Cleanup is safe to repeat. Run setup again whenever a fresh selectable fixture
is needed.

## Route and emulator GPS coordinates

The visible route is **Phase 8.3 Emulator Test Route**, from the Traveller's
`home` to **Phase 8.3 GPS Test Point**. It is the `easiest` option, has a
fictional eight-minute estimate, and contains six English/Nepali steps. All
names, addresses, route provenance, and transport wording label it as fictional
development data.

Send coordinates only to the Traveller emulator. `adb emu geo fix` takes
**longitude before latitude**:

```bash
adb -s <traveller-emulator> emu geo fix 85.323960 27.717245
adb -s <traveller-emulator> emu geo fix 85.324400 27.717600
adb -s <traveller-emulator> emu geo fix 85.324900 27.718000
adb -s <traveller-emulator> emu geo fix 85.325300 27.718400
```

These points are a short emulator-only path near central Kathmandu. They are
not evidence of a verified stop, road, bus route, schedule, or service.

## Two-emulator manual sequence

1. Start MySQL and the backend, then confirm `/api/health` and `/api/ready`.
2. Forward port 3000 on both emulators:

   ```bash
   adb -s <traveller-emulator> reverse tcp:3000 tcp:3000
   adb -s <caretaker-emulator> reverse tcp:3000 tcp:3000
   ```

3. Start the app in development mode on each emulator using the existing
   accounts. Do not register or relink them.
4. On the Traveller, choose **Phase 8.3 GPS Test Point**, select the test route,
   enable sharing, and start the journey.
5. On the Caretaker, open C06 and then C08. Send the four GPS fixes above in
   order and confirm that the authorized marker and last-update state change.
6. Confirm the bilingual instructions by switching the app language. Advance
   steps manually; GPS must not advance a step automatically.
7. End or complete the journey in the Traveller app. Confirm the Caretaker no
   longer receives a live location, then run the cleanup command.

Alerts were unavailable at the Phase 8.3 fixture checkpoint. Phase 9 is now
implemented separately; this fixture still creates or modifies no alert data.
