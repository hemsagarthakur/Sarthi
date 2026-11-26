/// Names and paths for the routes that currently have working views.
abstract final class AppRouteNames {
  static const foundation = 'foundation';
  static const navigationCheck = 'navigationCheck';
  static const componentGallery = 'componentGallery';
  static const welcome = 'welcome';
  static const roleChoice = 'roleChoice';
  static const travellerSignIn = 'travellerSignIn';
  static const caretakerSignIn = 'caretakerSignIn';
}

abstract final class AppRoutePaths {
  static const foundation = '/';
  static const navigationCheck = '/navigation-check';

  static const welcome = '/welcome';
  static const roleChoice = '/choose-role';
  static const travellerSignIn = '/auth/traveller/sign-in';
  static const caretakerSignIn = '/auth/caretaker/sign-in';

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
