import 'package:flutter/foundation.dart';

import '../models/linked_traveller.dart';
import '../models/signed_in_account.dart';
import '../models/user_role.dart';

/// Who is signed in during this app session.
///
/// Memory only: no token, password or session is written to the device, so
/// closing the app signs the person out. Real sessions (a JWT kept in
/// `SecureTokenStore`) arrive with the backend in Phase 4.
class SessionState extends ChangeNotifier {
  SignedInAccount? _account;
  LinkedTraveller? _selectedTraveller;

  SignedInAccount? get account => _account;
  UserRole? get role => _account?.role;
  bool get isSignedIn => _account != null;

  /// The traveller a signed-in caretaker is supporting now. Only set from
  /// that caretaker's own linked-traveller list, and cleared whenever the
  /// account changes, so it never carries over to another person.
  LinkedTraveller? get selectedTraveller => _selectedTraveller;

  /// The signed-in caretaker's id and chosen traveller, or null when either
  /// is missing. Caretaker place screens act only within this scope; the
  /// services still check the link on every call.
  ({String caretakerId, LinkedTraveller traveller})? get caretakerScope {
    final account = _account;
    final traveller = _selectedTraveller;
    if (account == null ||
        account.role != UserRole.caretaker ||
        traveller == null) {
      return null;
    }
    return (caretakerId: account.id, traveller: traveller);
  }

  void signIn(SignedInAccount account) {
    _account = account;
    _selectedTraveller = null;
    notifyListeners();
  }

  void signOut() {
    if (_account == null) return;
    _account = null;
    _selectedTraveller = null;
    notifyListeners();
  }

  /// Pass null to go back to choosing a traveller.
  void selectTraveller(LinkedTraveller? traveller) {
    if (_account?.role != UserRole.caretaker) return;
    if (traveller == _selectedTraveller) return;
    _selectedTraveller = traveller;
    notifyListeners();
  }
}
