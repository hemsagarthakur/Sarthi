import '../models/user_role.dart';

/// Names and paths for the routes that currently have working views.
abstract final class AppRouteNames {
  static const foundation = 'foundation';
  static const navigationCheck = 'navigationCheck';
  static const componentGallery = 'componentGallery';
  static const welcome = 'welcome';
  static const roleChoice = 'roleChoice';
}

/// Account screens live under `/auth/<role>/...` and share one layout per
/// step for Traveller and Caretaker (FD7).
enum AuthStep {
  signIn('sign-in'),
  signInFailed('sign-in-failed'),
  register('register'),
  registerReview('register/check'),
  registered('registered'),
  forgotPassword('forgot-password'),
  resetCode('reset-code'),
  newPassword('new-password'),
  passwordChanged('password-changed');

  const AuthStep(this.segment);

  final String segment;
}

abstract final class AppRoutePaths {
  static const foundation = '/';
  static const navigationCheck = '/navigation-check';

  static const welcome = '/welcome';
  static const roleChoice = '/choose-role';

  static String auth(UserRole role, AuthStep step) =>
      '/auth/${role.name}/${step.segment}';

  static final travellerSignIn = auth(UserRole.traveller, AuthStep.signIn);
  static final caretakerSignIn = auth(UserRole.caretaker, AuthStep.signIn);

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
