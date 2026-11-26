import '../models/user_role.dart';
import '../services/auth_service.dart';

/// TEMPORARY in-memory authentication for UI development only (FD8).
///
/// It is not real authentication: nothing is sent to a server, nothing is
/// stored on the device, and it contains no built-in or sample accounts, so
/// sign-in fails until an account is added in the same app session. It is
/// replaced by an API-backed [AuthService] in Phase 4 without screen changes.
class MockAuthService implements AuthService {
  MockAuthService({Iterable<MockAccount> accounts = const []}) {
    accounts.forEach(addAccount);
  }

  final Map<String, MockAccount> _accounts = {};

  /// Adds an account for this session only (used by tests and, from 3C.2,
  /// by the mock registration flow).
  void addAccount(MockAccount account) {
    _accounts[_key(account.role, account.identifier)] = account;
  }

  @override
  Future<SignInResult> signIn({
    required UserRole role,
    required String identifier,
    required String password,
  }) async {
    final account = _accounts[_key(role, identifier)];
    if (account == null || account.password != password) {
      return const SignInRejected();
    }
    return SignInSuccess(role);
  }

  static String _key(UserRole role, String identifier) =>
      '${role.name}:${normalizeIdentifier(identifier)}';

  /// Emails ignore case; mobile numbers ignore spaces and dashes.
  static String normalizeIdentifier(String identifier) {
    final trimmed = identifier.trim();
    return trimmed.contains('@')
        ? trimmed.toLowerCase()
        : trimmed.replaceAll(RegExp(r'[\s-]'), '');
  }
}

/// An account known only to [MockAuthService] during one app session.
class MockAccount {
  const MockAccount({
    required this.role,
    required this.identifier,
    required this.password,
  });

  final UserRole role;
  final String identifier;
  final String password;
}
