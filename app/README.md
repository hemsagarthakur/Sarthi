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

The Android and iOS Flutter scaffold exists. `lib/main.dart` and
`test/widget_test.dart` still contain the generated counter demo. No Sarthi
screens, assets, localization files or app-specific packages are installed.
The frontend foundation is planned for Phase 1C. See the root
[README](../README.md) for the full stack and phase tracker.

## Planned code layout

```
lib/
├── main.dart     # app entry point
├── l10n/         # English (app_en.arb) and Nepali (app_ne.arb) text
├── theme/        # colours, text sizes, spacing
├── models/       # data classes (User, Route, Trip, TravelStep, Caregiver)
├── services/     # text-to-speech, routes, alerts, local storage
├── screens/      # one folder per screen
└── widgets/      # shared widgets
assets/
├── icons/  images/
└── data/         # mock route data
test/             # unit and widget tests
```

The planned frontend packages are Provider, GoRouter, Dio, Flutter Map,
Geolocator, sqflite, Flutter TTS, Audioplayers and Flutter Local Notifications.
Select versions and configure required Android/iOS permissions in their
implementation phases. Backend, database and real-time features are planned
in later phases; none are currently connected to this scaffold.
