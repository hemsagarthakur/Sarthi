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

/// Traveller features that are planned for a later phase.
enum TravellerFeature {
  settings('settings'),
  linkCaretaker('link-caretaker');

  const TravellerFeature(this.segment);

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

  /// Role home: D01 for travellers; a temporary placeholder for caretakers
  /// until C06 exists (3E).
  static String home(UserRole role) => '/${role.name}/home';

  /// After choosing a saved place; J01 route choice replaces it in 3G.
  static String travellerDestination(String placeId) =>
      '/traveller/places/${Uri.encodeComponent(placeId)}';

  /// N01 "Choose a new place".
  static const travellerNewPlace = '/traveller/new-place';

  /// N02 ask the caretaker for a place; N03 only after the service confirms.
  static const travellerPlaceRequest = '/traveller/new-place/request';
  static const travellerPlaceRequestSent = '/traveller/new-place/request/sent';

  /// L01 "My profile".
  static const travellerProfile = '/traveller/profile';

  /// Y01 recent trips and Y02 one trip.
  static const travellerTrips = '/traveller/trips';
  static String travellerTrip(String tripId) =>
      '/traveller/trips/${Uri.encodeComponent(tripId)}';

  static String travellerNotReady(TravellerFeature feature) =>
      '/traveller/not-ready/${feature.segment}';

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
