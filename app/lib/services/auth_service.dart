import '../models/user_role.dart';

/// Outcome of a sign-in attempt, kept free of transport details so screens
/// do not depend on how authentication is implemented.
sealed class SignInResult {
  const SignInResult();
}

final class SignInSuccess extends SignInResult {
  const SignInSuccess(this.role);

  final UserRole role;
}

/// The details did not match an account.
final class SignInRejected extends SignInResult {
  const SignInRejected();
}

/// Sign-in could not be attempted (for example no connection).
final class SignInUnavailable extends SignInResult {
  const SignInUnavailable();
}

/// Password-based sign-in with an email address or mobile number (FD9).
///
/// The real implementation calls the backend once its authentication API is
/// defined (Phase 4). Until then the app uses `MockAuthService` from
/// `lib/mock/`, which is for interface development only.
abstract interface class AuthService {
  Future<SignInResult> signIn({
    required UserRole role,
    required String identifier,
    required String password,
  });
}
