import 'package:flutter/foundation.dart';

import '../services/speech_service.dart';

/// Listen on every screen (3H.2): one speech at a time, started only by a
/// tap, stopped by a second tap, by leaving the screen or by changing the
/// language.
class SpeechController extends ChangeNotifier {
  SpeechController(this._speech) {
    _speech.onDone = _finished;
  }

  final SpeechService _speech;
  bool _speaking = false;

  bool get speaking => _speaking;

  void _finished() {
    if (!_speaking) return;
    _speaking = false;
    notifyListeners();
  }

  /// Speaks [text]; anything already being spoken stops first.
  Future<SpeechResult> speak(String text, String languageCode) async {
    final result = await _speech.speak(text, languageCode: languageCode);
    _speaking = result == SpeechResult.started;
    notifyListeners();
    return result;
  }

  Future<void> stop() async {
    await _speech.stop();
    _finished();
  }
}
