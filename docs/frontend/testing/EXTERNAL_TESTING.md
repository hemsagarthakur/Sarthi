# Sarthi — external Android testing (frontend prototype)

> **This is a frontend prototype.** All accounts, links, places, trips and
> alerts are mock data kept only on the phone while the app is open. It is
> **not** a travel guide for real streets or buses and **not** an emergency
> service. Do not rely on it to travel or to get help in danger.

Version 1.0.0 (build 1), built 27/11/2026 from commit `73622cb` with
`--dart-define=SARTHI_API_BASE_URL=https://api.sarthi.invalid` (a reserved
address that never resolves; the prototype makes no network calls).
Signed with the developer's debug key — for testing only, not for a store.
The app appears on the phone as "sarthi". Needs Android 7.0 (API 24) or
later.

## Which file to install

| File | For | Size |
|---|---|---|
| `sarthi-prototype-1.0.0-build1-arm64-v8a.apk` | **Recommended** — almost all current phones (64-bit) | 19,578,894 bytes (19.58 MB) |
| `sarthi-prototype-1.0.0-build1-universal.apk` | Any phone, if unsure | 54,191,535 bytes (54.19 MB) |
| `sarthi-prototype-1.0.0-build1-armeabi-v7a.apk` | Older 32-bit phones | 17,118,584 bytes (17.12 MB) |
| `sarthi-prototype-1.0.0-build1-x86_64.apk` | Emulators / Intel devices | 21,013,469 bytes (21.01 MB) |

SHA-256 checksums are in `SHA256SUMS.txt` next to the files.

## Install (Android 7.0 or later)

1. Copy the APK to the phone (USB, Google Drive, or a direct link).
2. Open it from **Files** or **Downloads**.
3. If asked, allow **Install unknown apps** for that app (Settings opens;
   switch it on, then go back).
4. Tap **Install**, then **Open**. If Play Protect warns about an unknown
   developer, choose **Install anyway** only if the file came from the
   Sarthi team and its checksum matches.
5. To remove: long-press the Sarthi icon → **Uninstall**.

Closing the app clears all test accounts and data.

## Testing checklist

Use two made-up accounts (no real personal details). Register with a mobile
number of a phone you own if you want to test Call.

1. The app opens on **Welcome**; Start → choose **I am travelling**.
2. **Create account** (Traveller), then sign in.
3. Tap the language pill — screens switch between English and नेपाली.
4. Tap **Listen** on any screen — it reads aloud; tap **Stop**. Note whether
   Nepali is spoken or a "no Nepali voice" message appears.
5. Tap **HELP** — "Help is here"; read the emergency note; tap Back.
6. **Practice a trip**: step through, try **Pause trip**, **Bus is late**,
   **I missed my stop**, then **End trip** (Keep travelling first).
7. Profile → **Link a caretaker** — note the code.
8. Sign out; choose **I am a caretaker**, create an account, sign in.
9. **Link a traveller** → enter the code → "Request sent".
10. Sign out; sign in as the traveller → Profile → the request → approve.
11. As the traveller: **New place** → ask the caretaker.
12. As the caretaker: More → **Place requests** → add the place; check it
    appears on the traveller's home screen; then edit and remove it.
13. As the caretaker: **Call** — the phone app opens with the number; you
    decide whether to press call.
14. Profile → the linked person → **Unlink** → confirm.

## Feedback template

```
Tester (initials only):
Phone model and Android version:
APK file installed:
Language used: English / Nepali / both
Text size: normal / large / largest

Checklist steps completed (numbers):
Step that did not work, what you expected, what happened:
Words or screens that were confusing:
Buttons that were hard to see or press:
Listen: worked in English? in Nepali? (or "no voice" message)
Call: did the phone app open with the right number?
Anything that felt unsafe or misleading:
Screenshot attached: yes / no
```

## Known limitations

- Mock services only: data disappears when the app closes; linking works
  only between accounts on the same phone; no backend.
- No real routes: saved places say "No route is ready"; only **Practice a
  trip** shows journey steps, and they are made up.
- No GPS or live tracking; progress is what the traveller taps.
- Help requests and journey updates are visible only inside Sarthi on the
  same phone; no SMS, push notification or emergency call is sent.
- Call opens the phone's dialler; Sarthi cannot tell if a call is answered.
  Accounts registered with an email have no number to call.
- Listen depends on the phone's text-to-speech voices; Nepali may be missing.
- Settings, sign-out confirmation and some caretaker settings are not
  finished ("Not ready yet").
- Some pictures are temporary icons; Nepali wording awaits native review.
- Signed with a debug key: updates must come from the same developer
  machine; not suitable for Google Play.
