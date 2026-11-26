import 'package:flutter/foundation.dart';

import '../services/preferences_service.dart';

/// Stores preferences; applying locale and text-size controls belongs to 1C.8.
class AppState extends ChangeNotifier {
  AppState({this.preferences});

  final PreferencesService? preferences;
  String _languageCode = PreferencesService.defaultLanguageCode;
  bool _largeTextEnabled = PreferencesService.defaultLargeTextEnabled;

  String get languageCode => _languageCode;
  bool get largeTextEnabled => _largeTextEnabled;

  void loadPreferences() {
    final storedPreferences = preferences;
    if (storedPreferences == null) return;
    final languageCode = storedPreferences.languageCode;
    final largeTextEnabled = storedPreferences.largeTextEnabled;
    if (languageCode == _languageCode &&
        largeTextEnabled == _largeTextEnabled) {
      return;
    }
    _languageCode = languageCode;
    _largeTextEnabled = largeTextEnabled;
    notifyListeners();
  }

  Future<void> setLanguagePreference(String value) async {
    if (value != 'en' && value != 'ne') {
      throw ArgumentError.value(value, 'value', 'Use en or ne');
    }
    if (value == _languageCode) return;
    await preferences?.saveLanguageCode(value);
    _languageCode = value;
    notifyListeners();
  }

  Future<void> setLargeTextEnabled(bool value) async {
    if (value == _largeTextEnabled) return;
    await preferences?.saveLargeTextEnabled(value);
    _largeTextEnabled = value;
    notifyListeners();
  }
}
