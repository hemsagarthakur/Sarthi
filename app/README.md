# Sarthi – Flutter App

Source code for **Sarthi – Your Travel Guide**, a step-by-step public transport guide for
people with intellectual and developmental disabilities in Nepal, with a caregiver view.

CIS099-2 Mobile Application Development · University of Bedfordshire (PCPS College)

## Requirements

- Flutter 3.47 or newer
- A real Android or iOS phone with developer mode / USB debugging on

## Run

```bash
flutter pub get
flutter devices
flutter run
```

## Check

```bash
flutter analyze
flutter test
```

## Current state

The Android and iOS Flutter scaffold exists. `lib/main.dart` initializes
Flutter and launches `SarthiApp` from `lib/app.dart`. A temporary
`screens/common/foundation_screen.dart` displays the three verification labels,
and `test/widget_test.dart` checks that they load. It is not a Figma screen or
a travel feature. No actual assets or localization files are implemented.
The Phase 1C.3 packages are installed but not yet wired into application logic.
Other modular directories still contain only `.gitkeep` files. See the root
[README](../README.md) for the full stack and phase tracker.

## Modular code layout

```
lib/
├── main.dart
├── app.dart
├── config/  constants/  theme/  routes/
├── models/  providers/  services/
├── screens/
│   ├── onboarding/  authentication/  traveller/
│   └── caretaker/  common/
├── widgets/  utils/
└── l10n/         # English and Nepali resources in Phase 1C.8
assets/
├── images/  icons/
└── audio/  fonts/
test/             # unit and widget tests
```

The foundation screen uses three temporary English literals solely for this
checkpoint. Replace them with English and Nepali resources in Phase 1C.8;
do not treat this screen as an implemented Figma frame.

Create individual screen folders within the appropriate `screens/` group when
implementing them. `assets/data/` can be added when route data is needed.

## Installed foundation packages

| Package | Resolved version | Planned role |
|---|---|---|
| provider | 6.1.5+1 | App state |
| go_router | 18.1.4 | Navigation |
| dio | 5.11.1 | REST requests |
| flutter_secure_storage | 11.2.0 | Sensitive local values |
| shared_preferences | 2.5.6 | Non-sensitive preferences |
| flutter_localizations | Flutter SDK | English/Nepali localization support |
| intl | 0.20.3 | Locale-aware formatting; matches Flutter SDK constraint |

The lockfile holds `shared_preferences_android` at 2.4.28 and
`path_provider_android` at 2.2.23. These stable pre-JNI implementations use
the existing Android SDK for the debug build. A generic `flutter pub upgrade`
may select JNI-based releases that require Android CMake; review this before
upgrading. A build attempt also installed Android Platform 34 automatically
before it could be stopped; the final successful build did not use CMake.

Flutter Map, Geolocator, sqflite, Flutter TTS, Audioplayers and Flutter Local
Notifications remain planned for later phases. Permissions will be configured
when those features are implemented. Backend, database and real-time features
are not connected to this scaffold.
