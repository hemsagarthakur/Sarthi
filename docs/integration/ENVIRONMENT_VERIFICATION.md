# Phase 8.2 environment verification

Verified on 29/11/2026 for local Android development on
`integration/sarthi`.

## Verified toolchain

| Component | Verified value | Result |
|---|---:|---|
| Flutter | 3.50.1 stable at `~/development/flutter` | Compatible |
| Dart | 3.14.0 stable | Compatible with `sdk: ^3.13.0` |
| Android Gradle Plugin | 9.1.1 | Compatible patch release |
| Gradle wrapper | 9.3.1 | Exact AGP 9.1.1 baseline |
| Build Tools | 36.0.0 | Exact AGP 9.1.1 baseline |
| NDK | 28.2.13676358 | Exact AGP 9.1.1 baseline |
| Gradle JVM | Oracle JDK 25.0.2 | Supported by Gradle 9.3.1 |
| Android Studio JVM | OpenJDK 25.0.4.1 | Detected by Flutter |
| Java/Kotlin bytecode target | 17 | Configured in the app module |
| Android platform | SDK 36 compile/target; SDK 24 minimum | Verified in APK |

`flutter doctor -v` passes the Android toolchain and licences. Its local
warnings are that Flutter/Dart are not on `PATH`, two `adb` installations are
discoverable, and the optional iOS toolchain is incomplete. Use the SDK-local
commands below so Android development does not depend on the duplicate
Homebrew `adb`.

## Dependency lock review

Running `flutter pub get --offline` with Flutter 3.50.1 reproduces the tracked
lockfile without further change. Direct application dependencies are unchanged.
The SDK transition adds Flutter's transitive `listen 1.0.1` package and updates
the SDK-constrained transitive packages `meta` to 1.19.0, `test_api` to 0.7.14
and `vector_math` to 2.4.4. This is the minimum resolution produced by the new
SDK, not a broad dependency upgrade.

## Android build evidence

The development-mode build passed:

```text
flutter build apk --debug \
  --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

The generated debug APK is approximately 167 MB and reports package
`com.sarthi.sarthi`, version `1.0.0+2`, compile/target SDK 36 and minimum SDK
24. The verification SHA-256 was
`69562b59249074bbca1f49e5d7a387b0bab055f474547ce0cbed126932299386`.
Build output is ignored and is not a release artifact.

## Analyzer assessment

Flutter 3.50 moved Material and Cupertino APIs toward standalone packages. The
existing source therefore reports 148 `deprecated_member_use` information
diagnostics: 105 in `lib/` (including generated localization code) and 43 in
tests. There are no analyzer warnings or errors, and analysis exits successfully
with `--no-fatal-infos`.

This phase does not suppress the diagnostics globally or perform the broad
`material_ui`/`cupertino_ui` migration. That migration changes imports,
dependencies and localization delegates across most of the app and should be a
separate reviewed compatibility task. Flutter's own migration guidance also
records a Flutter 3.50 `gen-l10n` limitation for these delegates.

## Known forward-compatibility warnings

- Flutter warns that later releases will require Gradle 9.5+, AGP 9.3.1+ and
  Kotlin 2.4.20+. The currently pinned versions build successfully and were not
  expanded beyond the approved AGP 9.1.1 patch.
- AGP 9 temporarily runs with `android.builtInKotlin=false` and
  `android.newDsl=false`. Several plugins still apply the legacy Kotlin plugin;
  Flutter identifies `flutter_tts` as a future blocker. Built-in Kotlin migration
  is deferred until the app and all required plugins support it.
- No emulator or phone was attached to the SDK-local `adb` during this check,
  so this phase verifies APK compilation rather than installation or launch.

## Local Android startup

Start each terminal with the repository-compatible tools first on `PATH`:

```bash
export SARTHI_FLUTTER="${HOME}/development/flutter"
export SARTHI_ANDROID="${HOME}/Library/Android/sdk"
export PATH="${SARTHI_FLUTTER}/bin:${SARTHI_ANDROID}/platform-tools:${PATH}"
flutter --version
adb version
```

Start the backend from the repository root:

```bash
brew services start mysql
cd backend
npm ci
npm run migrate:status
npm start
```

Then verify the backend and launch one connected Android device:

```bash
curl --fail http://localhost:3000/api/health
curl --fail http://localhost:3000/api/ready
adb devices
adb -s <device-id> reverse tcp:3000 tcp:3000
cd app
flutter pub get
flutter run -d <device-id> \
  --dart-define=SARTHI_MODE=development \
  --dart-define=SARTHI_API_BASE_URL=http://localhost:3000
```

Repeat the device-specific `adb reverse` and `flutter run` commands for the
second device. `/health` is not an endpoint; use `/api/health` and `/api/ready`.

## References

- [Android Gradle Plugin 9.1.1 compatibility](https://developer.android.com/build/releases/agp-9-1-0-release-notes)
- [Gradle Java compatibility matrix](https://docs.gradle.org/current/userguide/compatibility.html)
- [Flutter standalone Material/Cupertino migration](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui)
- [Flutter built-in Kotlin migration](https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin)
