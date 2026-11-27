# Sarthi — external Android testing (frontend prototype)

> **This is a frontend prototype.** All accounts, links, places, trips and
> alerts are mock data kept only on the phone while the app is open. It is
> **not** a travel guide for real streets or buses and **not** an emergency
> service. Do not rely on it to travel or to get help in danger.

**Current testing build: checkpoint 3I.2A, version 1.0.0 (build 2).** Built
27/11/2026. **Source commit: `1600735`** ("feat: finalize frontend UI
accessibility and branding", branch `feature/frontend`). The APKs were built
from the working tree just before that commit; a rebuild from `1600735`
produced byte-identical contents for every file in both APKs (only the
signature block differs between builds). Commands:

```
flutter build apk --release --target-platform=android-arm64 --dart-define=SARTHI_API_BASE_URL=https://api.sarthi.invalid
flutter build apk --release --dart-define=SARTHI_API_BASE_URL=https://api.sarthi.invalid
```

The address is reserved and never resolves; the prototype makes no network
calls. This is an **internal testing build, not a production release.**

Android settings → Apps → SARTHI shows **version 1.0.0**; the build number
is **2** (earlier builds were 1). Version 1.0.0 stays the same until a
release; the build number goes up by one for every APK given to testers.
Signed with the developer's debug key, the same certificate as the earlier
builds, so it installs over them. The app appears on the phone as
**"SARTHI"** with the SARTHI logo. Needs Android 7.0 (API 24) or later.

## Which file to install

**Recommended:** `checkpoint-3i2a-build2/sarthi-prototype-1.0.0-build2-3i2a-arm64-v8a.apk`
- For almost all current 64-bit phones.
- Size: 19,712,598 bytes (19.71 MB).
- SHA-256: `68c5e01c05e641e2240a77f0e73b2ebb18b00b09f7ac2bb93649686bfbef0fe8`

**If unsure which phone type:** `checkpoint-3i2a-build2/sarthi-prototype-1.0.0-build2-3i2a-universal.apk`
- Works on 64-bit, older 32-bit phones and emulators.
- Size: 54,400,960 bytes (54.40 MB).
- SHA-256: `8e39a6d18df51b7d2c7a0db5214b666803b6bb7bf037a10bb64cee7913b51eb0`

Both checksums are in `SHA256SUMS.txt` in this folder.

**Changes since the previous testing build** (3H.3, `fd9c5ca`, build 1):
- Launcher icon is the SARTHI logo (adaptive on Android 8.0+, with a
  themed/monochrome layer); the app name is "SARTHI".
- After a failed sign-in: **Ask a caretaker for help** explains how to get
  help from a trusted person. It sends nothing and shows no account details.
- HELP now works before sign-in (general guidance) and for caretakers (a
  guidance screen with a link to Alerts). Traveller HELP is unchanged.
- Listen stops when the app goes to the background or the screen locks, and
  does not start again by itself.
- Version build number 2.

**Earlier builds, kept unchanged:** `checkpoint-3h3-fd9c5ca/` (3H.3) and the
3H.2 files in this folder's parent. Their checksums still match their own
`SHA256SUMS.txt` files.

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
2. **Create account** (Traveller), then sign in. Try a wrong password once
   and tap **Ask a caretaker for help**; read it, then go back.
3. Tap the language pill — screens switch between English and नेपाली.
4. Tap **Listen** on any screen — it reads aloud; tap **Stop**. Note whether
   Nepali is spoken or a "no Nepali voice" message appears. Tap Listen again
   and press the phone's Home button: speech should stop and not restart
   when you come back.
5. Tap **HELP** — "Help is here"; read the emergency note; tap Back.
   Also tap HELP on the sign-in screen (before signing in) and as a
   caretaker: each shows guidance and sends nothing.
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
15. **Settings** (both roles): change the language there and with the
    EN / नेपाली button — both agree; turn **Large text** on; as the traveller,
    turn **Journey sharing** off and open a route — it says sharing will be
    off; as the caretaker, turn **SMS updates** on — it says no SMS is sent.
16. **Sign out** → "Sign out?" → try **Stay signed in**, then **Sign out**.

The full phone checklist is in `docs/frontend/FINAL_TESTING_CHECKLIST.md`.

## Feedback template

```
Tester (initials only):
Phone model and Android version:
APK file installed:
Language used: English / Nepali / both
Text size: phone normal / phone largest; Sarthi Large text on / off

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
- The SMS updates choice is only saved; no SMS or push notification is sent.
- "Ask a caretaker for help" after a failed sign-in gives guidance only;
  Sarthi cannot contact anyone before sign-in.
- Some pictures are temporary icons; Nepali wording awaits native review.
- Signed with a debug key: updates must come from the same developer
  machine; not suitable for Google Play.
