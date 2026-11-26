import 'package:flutter/foundation.dart';

import '../services/preferences_service.dart';

/// Stores preferences; the root app applies language and retains route state.
class AppState extends ChangeNotifier {
  AppState({this.preferences});

  final PreferencesService? preferences;
  String _languageCode = PreferencesService.defaultLanguageCode;
  bool _largeTextEnabled = PreferencesService.defaultLargeTextEnabled;
  bool _languageSaveFailed = false;
  Future<void> _languageWrites = Future<void>.value();
  int _latestLanguageChange = 0;
  bool _disposed = false;

  String get languageCode => _languageCode;
  bool get largeTextEnabled => _largeTextEnabled;
  bool get languageSaveFailed => _languageSaveFailed;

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

  Future<bool> setLanguagePreference(String value) async {
    if (value != 'en' && value != 'ne') {
      throw ArgumentError.value(value, 'value', 'Use en or ne');
    }
    if (value == _languageCode && !_languageSaveFailed) {
      await _languageWrites;
      return !_languageSaveFailed;
    }

    // Show the chosen language immediately, while serializing disk writes.
    _languageCode = value;
    _languageSaveFailed = false;
    final changeId = ++_latestLanguageChange;
    notifyListeners();

    final write = _languageWrites.then((_) async {
      try {
        await preferences?.saveLanguageCode(value);
        return true;
      } catch (_) {
        return false;
      }
    });
    _languageWrites = write.then((_) {});
    final saved = await write;
    if (!saved && changeId == _latestLanguageChange && !_disposed) {
      _languageSaveFailed = true;
      notifyListeners();
    }
    return saved;
  }

  Future<void> setLargeTextEnabled(bool value) async {
    if (value == _largeTextEnabled) return;
    await preferences?.saveLargeTextEnabled(value);
    _largeTextEnabled = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
