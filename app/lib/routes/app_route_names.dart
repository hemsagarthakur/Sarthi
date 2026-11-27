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

/// A feature with its own path segment under `/<role>/not-ready/`.
abstract interface class FeatureSegment {
  String get segment;
}

/// Traveller features that are planned for a later phase.
enum TravellerFeature implements FeatureSegment {
  settings('settings');

  const TravellerFeature(this.segment);

  @override
  final String segment;
}

/// Caretaker features that are planned for a later checkpoint.
enum CaretakerFeature implements FeatureSegment {
  call('call'),
  settings('settings');

  const CaretakerFeature(this.segment);

  @override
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

  /// Role home: D01 for travellers; C06 for caretakers (which shows the
  /// chosen traveller, or the list to choose from).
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

  /// L03 linking code, L06 approve, T10 sharing consent, L07 linked and
  /// the declined result (3F).
  static const travellerLink = '/traveller/link';
  static String travellerLinkRequest(String linkId) =>
      '/traveller/link/requests/${Uri.encodeComponent(linkId)}';
  static String travellerShareConsent(String linkId) =>
      '${travellerLinkRequest(linkId)}/share';
  static const travellerLinked = '/traveller/link/linked';
  static const travellerLinkDeclined = '/traveller/link/declined';

  static String travellerNotReady(TravellerFeature feature) =>
      '/traveller/not-ready/${feature.segment}';

  /// L02 caretaker profile and C07 caretaker tools.
  static const caretakerProfile = '/caretaker/profile';
  static const caretakerTools = '/caretaker/tools';

  /// C12 saved places of the chosen traveller, C13 add, C14 check, C15
  /// saved; X01 edit, X02 remove, X03 removed, X10 updated (3E.2).
  static const caretakerPlaces = '/caretaker/places';
  static const caretakerNewPlace = '/caretaker/places/new';
  static String caretakerNewPlaceForRequest(String requestId) =>
      '$caretakerNewPlace?request=${Uri.encodeQueryComponent(requestId)}';
  static const caretakerCheckPlace = '/caretaker/places/new/check';
  static const caretakerPlaceSaved = '/caretaker/places/saved';
  static const caretakerPlaceUpdated = '/caretaker/places/updated';
  static const caretakerPlaceRemoved = '/caretaker/places/removed';
  static String caretakerEditPlace(String placeId) =>
      '/caretaker/places/${Uri.encodeComponent(placeId)}';
  static String caretakerRemovePlace(String placeId) =>
      '${caretakerEditPlace(placeId)}/remove';

  /// Incoming place requests from all linked travellers (3E.2).
  static const caretakerRequests = '/caretaker/requests';
  static const caretakerRequestClosed = '/caretaker/requests/closed';
  static String caretakerRequest(String requestId) =>
      '/caretaker/requests/${Uri.encodeComponent(requestId)}';
  static String caretakerCloseRequest(String requestId) =>
      '${caretakerRequest(requestId)}/close';

  /// C08 journey progress, alerts (list, C09 detail, C10 seen) and C17/C18
  /// journey history of the chosen traveller (3E.3).
  static const caretakerJourney = '/caretaker/journey';
  static const caretakerAlerts = '/caretaker/alerts';
  static const caretakerAlertSeen = '/caretaker/alerts/seen';
  static String caretakerAlert(String alertId) =>
      '/caretaker/alerts/${Uri.encodeComponent(alertId)}';
  static const caretakerHistory = '/caretaker/history';
  static String caretakerTrip(String tripId) =>
      '/caretaker/history/${Uri.encodeComponent(tripId)}';

  /// L04 enter a traveller's code and L05 request sent (3F).
  static const caretakerLink = '/caretaker/link';
  static const caretakerLinkSent = '/caretaker/link/sent';

  static String caretakerNotReady(CaretakerFeature feature) =>
      '/caretaker/not-ready/${feature.segment}';

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
