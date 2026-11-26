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
  /// Entry point: redirects to Welcome, or to the signed-in placeholder home.
  static const root = '/';

  /// Phase 1C verification views; registered in debug builds only.
  static const foundation = '/debug/foundation';
  static const navigationCheck = '/debug/navigation-check';

  static const welcome = '/welcome';
  static const roleChoice = '/choose-role';

  static String auth(UserRole role, AuthStep step) =>
      '/auth/${role.name}/${step.segment}';

  static final travellerSignIn = auth(UserRole.traveller, AuthStep.signIn);
  static final caretakerSignIn = auth(UserRole.caretaker, AuthStep.signIn);

  /// Temporary signed-in placeholders until D01 and C06 exist (3D, 3E).
  static String home(UserRole role) => '/${role.name}/home';

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
