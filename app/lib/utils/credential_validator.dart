/// Problems found before a sign-in or registration is attempted.
enum CredentialIssue { identifierMissing, identifierInvalid, passwordMissing }

/// Client-side checks only; the server remains responsible for real
/// validation once it exists.
abstract final class CredentialValidator {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _mobile = RegExp(r'^\+?[0-9]{7,15}$');

  /// Accepts an email address or a mobile number (spaces and dashes allowed).
  static CredentialIssue? checkIdentifier(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return CredentialIssue.identifierMissing;
    final isEmail = _email.hasMatch(trimmed);
    final isMobile = _mobile.hasMatch(trimmed.replaceAll(RegExp(r'[\s-]'), ''));
    return isEmail || isMobile ? null : CredentialIssue.identifierInvalid;
  }

  static CredentialIssue? checkPassword(String value) =>
      value.isEmpty ? CredentialIssue.passwordMissing : null;
}
