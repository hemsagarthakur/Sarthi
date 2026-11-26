import 'package:flutter/foundation.dart';

import '../models/user_role.dart';

/// Who is signed in during this app session.
///
/// Memory only: no token, password or session is written to the device, so
/// closing the app signs the person out. Real sessions (a JWT kept in
/// `SecureTokenStore`) arrive with the backend in Phase 4.
class SessionState extends ChangeNotifier {
  UserRole? _role;

  UserRole? get role => _role;
  bool get isSignedIn => _role != null;

  void signIn(UserRole role) {
    if (_role == role) return;
    _role = role;
    notifyListeners();
  }

  void signOut() {
    if (_role == null) return;
    _role = null;
    notifyListeners();
  }
}
