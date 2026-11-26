import 'user_role.dart';

/// Registration details carried from T04 to T05. Kept in memory only for the
/// two screens; never stored.
class RegistrationDraft {
  const RegistrationDraft({
    required this.role,
    required this.name,
    required this.identifier,
    required this.password,
  });

  final UserRole role;
  final String name;
  final String identifier;
  final String password;
}

/// Password-recovery progress carried between T06, T07 and T09.
class PasswordResetProgress {
  const PasswordResetProgress({required this.identifier, this.code});

  final String identifier;
  final String? code;
}
