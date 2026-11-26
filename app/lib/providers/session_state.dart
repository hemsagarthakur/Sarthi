import 'package:flutter/foundation.dart';

import '../models/signed_in_account.dart';
import '../models/user_role.dart';

/// Who is signed in during this app session.
///
/// Memory only: no token, password or session is written to the device, so
/// closing the app signs the person out. Real sessions (a JWT kept in
/// `SecureTokenStore`) arrive with the backend in Phase 4.
class SessionState extends ChangeNotifier {
  SignedInAccount? _account;

  SignedInAccount? get account => _account;
  UserRole? get role => _account?.role;
  bool get isSignedIn => _account != null;

  void signIn(SignedInAccount account) {
    _account = account;
    notifyListeners();
  }

  void signOut() {
    if (_account == null) return;
    _account = null;
    notifyListeners();
  }
}
