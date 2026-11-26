import 'package:flutter_test/flutter_test.dart';
import 'package:sarthi/mock/mock_auth_service.dart';
import 'package:sarthi/models/user_role.dart';
import 'package:sarthi/services/auth_service.dart';
import 'package:sarthi/utils/credential_validator.dart';

void main() {
  test('identifier accepts an email or a mobile number', () {
    for (final ok in [
      'a@b.co',
      ' Name@Example.com ',
      '9800000000',
      '+977 980-000-0000',
    ]) {
      expect(CredentialValidator.checkIdentifier(ok), isNull, reason: ok);
    }
    expect(
      CredentialValidator.checkIdentifier('   '),
      CredentialIssue.identifierMissing,
    );
    for (final bad in ['abc', 'a@b', '12345', 'name@ example.com']) {
      expect(
        CredentialValidator.checkIdentifier(bad),
        CredentialIssue.identifierInvalid,
        reason: bad,
      );
    }
    expect(
      CredentialValidator.checkPassword(''),
      CredentialIssue.passwordMissing,
    );
    expect(CredentialValidator.checkPassword(' '), isNull);
  });

  test('mock service has no built-in accounts', () async {
    final result = await MockAuthService().signIn(
      role: UserRole.traveller,
      identifier: 'anyone@example.com',
      password: 'anything',
    );
    expect(result, isA<SignInRejected>());
  });

  test('mock service matches role, identifier and exact password', () async {
    final auth = MockAuthService()
      ..addAccount(
        const MockAccount(
          role: UserRole.traveller,
          identifier: 'Me@Example.com',
          password: 'Secret',
        ),
      );
    Future<SignInResult> signIn(UserRole role, String id, String pw) =>
        auth.signIn(role: role, identifier: id, password: pw);

    expect(
      await signIn(UserRole.traveller, 'me@example.com', 'Secret'),
      isA<SignInSuccess>(),
    );
    expect(
      await signIn(UserRole.traveller, 'me@example.com', 'secret'),
      isA<SignInRejected>(),
    );
    expect(
      await signIn(UserRole.caretaker, 'me@example.com', 'Secret'),
      isA<SignInRejected>(),
    );
  });
}
