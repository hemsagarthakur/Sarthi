import 'package:shared_preferences/shared_preferences.dart';

import '../constants/preference_keys.dart';

class PreferencesService {
  const PreferencesService(this._preferences);

  final SharedPreferences _preferences;

  static const defaultLanguageCode = 'en';
  static const defaultLargeTextEnabled = false;

  static Future<PreferencesService> create() async =>
      PreferencesService(await SharedPreferences.getInstance());

  String get languageCode {
    final value = _preferences.get(PreferenceKeys.languageCode);
    return value == 'en' || value == 'ne'
        ? value as String
        : defaultLanguageCode;
  }

  bool get largeTextEnabled {
    final value = _preferences.get(PreferenceKeys.largeTextEnabled);
    return value is bool ? value : defaultLargeTextEnabled;
  }

  Future<void> saveLanguageCode(String value) async {
    if (value != 'en' && value != 'ne') {
      throw ArgumentError.value(value, 'value', 'Use en or ne');
    }
    if (!await _preferences.setString(PreferenceKeys.languageCode, value)) {
      throw StateError('Could not save language preference');
    }
  }

  Future<void> saveLargeTextEnabled(bool value) async {
    if (!await _preferences.setBool(PreferenceKeys.largeTextEnabled, value)) {
      throw StateError('Could not save text-size preference');
    }
  }
}
