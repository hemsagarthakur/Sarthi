import 'package:flutter/foundation.dart';

import '../models/travel_route.dart';
import 'session_state.dart';

/// The journey in progress on this phone (3G.2), in memory only.
///
/// The traveller moves on only by tapping: [advance] takes the step the
/// screen showed, so a second tap on the same step (a double tap) does
/// nothing. Nothing advances on a timer or by location. Signing out or in
/// ends the journey. Pause, cancel and caretaker updates come in 3G.3.
class JourneyState extends ChangeNotifier {
  JourneyState(this._session) {
    _session.authChanges.addListener(_endOnAccountChange);
  }

  final SessionState _session;
  JourneyPlan? _plan;
  String? _travellerId;
  int _step = 0;
  bool _arrived = false;

  JourneyPlan? get plan => _plan;

  /// Index of the step on screen (0-based).
  int get step => _step;

  /// True once the traveller confirmed the last step.
  bool get arrived => _arrived;
  bool get isActive => _plan != null;

  void _endOnAccountChange() => end();

  /// Starts [plan] for the signed-in traveller. Refused (false) for an
  /// incomplete route or when no traveller is signed in.
  bool start(JourneyPlan plan) {
    final account = _session.account;
    if (account == null || !plan.route.isComplete) return false;
    _plan = plan;
    _travellerId = account.id;
    _step = 0;
    _arrived = false;
    notifyListeners();
    return true;
  }

  /// Confirms step [fromStep] and moves to the next one, or to arrival after
  /// the last step. Ignored unless [fromStep] is the step on screen.
  bool advance(int fromStep) {
    final plan = _plan;
    if (plan == null || _arrived || fromStep != _step) return false;
    if (_session.account?.id != _travellerId) return false;
    if (_step == plan.route.steps.length - 1) {
      _arrived = true;
    } else {
      _step++;
    }
    notifyListeners();
    return true;
  }

  /// Goes back one step (system Back). False on the first step.
  bool back() {
    if (_plan == null || _arrived || _step == 0) return false;
    _step--;
    notifyListeners();
    return true;
  }

  void end() {
    if (_plan == null) return;
    _plan = null;
    _travellerId = null;
    _step = 0;
    _arrived = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _session.authChanges.removeListener(_endOnAccountChange);
    super.dispose();
  }
}
