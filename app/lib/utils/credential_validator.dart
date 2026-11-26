/// Problems found before an account request is sent.
enum CredentialIssue {
  nameMissing,
  identifierMissing,
  identifierInvalid,
  passwordMissing,
  passwordTooShort,
  codeMissing,
}

/// Client-side checks only; the server remains responsible for real
/// validation once it exists.
abstract final class CredentialValidator {
  /// Minimum length for a new password (FD27).
  static const minimumPasswordLength = 8;

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _mobile = RegExp(r'^\+?[0-9]{7,15}$');

  static CredentialIssue? checkName(String value) =>
      value.trim().isEmpty ? CredentialIssue.nameMissing : null;

  /// Accepts an email address or a mobile number (spaces and dashes allowed).
  static CredentialIssue? checkIdentifier(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return CredentialIssue.identifierMissing;
    final isEmail = _email.hasMatch(trimmed);
    final isMobile = _mobile.hasMatch(trimmed.replaceAll(RegExp(r'[\s-]'), ''));
    return isEmail || isMobile ? null : CredentialIssue.identifierInvalid;
  }

  /// For signing in: any existing password is accepted as typed.
  static CredentialIssue? checkPassword(String value) =>
      value.isEmpty ? CredentialIssue.passwordMissing : null;

  /// For a new password (registration or reset).
  static CredentialIssue? checkNewPassword(String value) {
    if (value.isEmpty) return CredentialIssue.passwordMissing;
    return value.length < minimumPasswordLength
        ? CredentialIssue.passwordTooShort
        : null;
  }

  static CredentialIssue? checkCode(String value) =>
      value.trim().isEmpty ? CredentialIssue.codeMissing : null;

  static bool isEmail(String identifier) => identifier.contains('@');

  /// Hides the middle digits of a mobile number, as the Figma review screen
  /// does ("98••••1234"); email addresses are shown as typed.
  static String displayIdentifier(String identifier) {
    final trimmed = identifier.trim();
    if (isEmail(trimmed)) return trimmed;
    final digits = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    if (digits.length <= 6) return digits;
    return '${digits.substring(0, 2)}'
        '${'•' * (digits.length - 6)}'
        '${digits.substring(digits.length - 4)}';
  }
}
