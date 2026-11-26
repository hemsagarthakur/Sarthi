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
screens, actual assets, localization files or app-specific packages are installed.
The modular directories exist but contain only `.gitkeep` files. The frontend
foundation is planned for later Phase 1C sub-phases. See the root
[README](../README.md) for the full stack and phase tracker.

## Modular code layout

```
lib/
├── main.dart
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

Create individual screen folders within the appropriate `screens/` group when
implementing them. `assets/data/` can be added when route data is needed.

The planned frontend packages are Provider, GoRouter, Dio, Flutter Map,
Geolocator, sqflite, Flutter TTS, Audioplayers and Flutter Local Notifications.
Select versions and configure required Android/iOS permissions in their
implementation phases. Backend, database and real-time features are planned
in later phases; none are currently connected to this scaffold.
