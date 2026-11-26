import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../models/auth_flow_data.dart';
import '../models/user_role.dart';
import '../providers/session_state.dart';
import '../services/place_request_service.dart';
import '../screens/caretaker/dashboard/caretaker_dashboard_screen.dart';
import '../screens/caretaker/profile/caretaker_profile_screen.dart';
import '../screens/caretaker/tools/caretaker_tools_screen.dart';
import '../screens/authentication/forgot_password/forgot_password_screen.dart';
import '../screens/authentication/new_password/new_password_screen.dart';
import '../screens/authentication/password_changed/password_changed_screen.dart';
import '../screens/authentication/register/register_screen.dart';
import '../screens/authentication/register_review/register_review_screen.dart';
import '../screens/authentication/registered/registered_screen.dart';
import '../screens/authentication/reset_code/reset_code_screen.dart';
import '../screens/authentication/sign_in/sign_in_screen.dart';
import '../screens/authentication/sign_in_failed/sign_in_failed_screen.dart';
import '../screens/common/component_gallery/component_gallery_screen.dart';
import '../screens/common/foundation_screen.dart';
import '../screens/common/navigation_verification_screen.dart';
import '../screens/common/not_ready/not_ready_screen.dart';
import '../screens/common/page_not_found/page_not_found_screen.dart';
import '../screens/onboarding/role_choice/role_choice_screen.dart';
import '../screens/onboarding/welcome/welcome_screen.dart';
import '../screens/traveller/destination/destination_screen.dart';
import '../screens/traveller/home/traveller_home_screen.dart';
import '../screens/traveller/new_place/new_place_screen.dart';
import '../screens/traveller/place_request/place_request_screen.dart';
import '../screens/traveller/profile/traveller_profile_screen.dart';
import '../screens/traveller/place_request_sent/place_request_sent_screen.dart';
import '../screens/traveller/trip_detail/trip_detail_screen.dart';
import '../screens/traveller/trip_history/trip_history_screen.dart';
import 'app_route_names.dart';

abstract final class AppRouter {
  /// [initialLocation] lets tests open a screen directly; the app starts at
  /// [AppRoutePaths.root], which leads to Welcome.
  static GoRouter createRouter({
    required SessionState session,
    String initialLocation = AppRoutePaths.root,
  }) => GoRouter(
    initialLocation: initialLocation,
    refreshListenable: session,
    redirect: (context, state) => _guard(session, state.uri.path),
    routes: [
      GoRoute(
        path: AppRoutePaths.root,
        // Always redirected by [_guard]; never shown.
        builder: (context, state) => const SizedBox.shrink(),
      ),
      GoRoute(
        path: AppRoutePaths.welcome,
        name: AppRouteNames.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.roleChoice,
        name: AppRouteNames.roleChoice,
        builder: (context, state) => const RoleChoiceScreen(),
      ),
      for (final step in AuthStep.values) _authRoute(step),
      GoRoute(
        path: AppRoutePaths.home(UserRole.traveller),
        builder: (context, state) => const TravellerHomeScreen(),
      ),
      GoRoute(
        path: '/traveller/places/:placeId',
        builder: (context, state) =>
            DestinationScreen(placeId: state.pathParameters['placeId']!),
      ),
      GoRoute(
        path: AppRoutePaths.travellerNewPlace,
        builder: (context, state) => const NewPlaceScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.travellerPlaceRequest,
        builder: (context, state) => const PlaceRequestScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.travellerPlaceRequestSent,
        // Only with the service's confirmation; otherwise back to N02.
        redirect: (context, state) => state.extra is PlaceRequestSent
            ? null
            : AppRoutePaths.travellerPlaceRequest,
        builder: (context, state) =>
            PlaceRequestSentScreen(result: state.extra! as PlaceRequestSent),
      ),
      GoRoute(
        path: AppRoutePaths.travellerProfile,
        builder: (context, state) => const TravellerProfileScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.travellerTrips,
        builder: (context, state) => const TripHistoryScreen(),
      ),
      GoRoute(
        path: '/traveller/trips/:tripId',
        builder: (context, state) =>
            TripDetailScreen(tripId: state.pathParameters['tripId']!),
      ),
      GoRoute(
        path: '/traveller/not-ready/:feature',
        redirect: (context, state) =>
            _feature(state, TravellerFeature.values) == null
            ? AppRoutePaths.home(UserRole.traveller)
            : null,
        builder: (context, state) => NotReadyScreen.traveller(
          feature: _feature(state, TravellerFeature.values)!,
        ),
      ),
      GoRoute(
        path: AppRoutePaths.home(UserRole.caretaker),
        builder: (context, state) => const CaretakerDashboardScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.caretakerProfile,
        builder: (context, state) => const CaretakerProfileScreen(),
      ),
      GoRoute(
        path: AppRoutePaths.caretakerTools,
        // Tools are for one chosen, linked traveller; C06 chooses first.
        redirect: (context, state) => session.selectedTraveller == null
            ? AppRoutePaths.home(UserRole.caretaker)
            : null,
        builder: (context, state) => const CaretakerToolsScreen(),
      ),
      GoRoute(
        path: '/caretaker/not-ready/:feature',
        redirect: (context, state) =>
            _feature(state, CaretakerFeature.values) == null
            ? AppRoutePaths.home(UserRole.caretaker)
            : null,
        builder: (context, state) => NotReadyScreen.caretaker(
          feature: _feature(state, CaretakerFeature.values)!,
        ),
      ),
      // Debug-only tools: the component gallery (FD19) and the Phase 1C
      // verification views. None is registered in release builds.
      if (kDebugMode) ...[
        GoRoute(
          path: AppRoutePaths.componentGallery,
          name: AppRouteNames.componentGallery,
          builder: (context, state) => const ComponentGalleryScreen(),
        ),
        GoRoute(
          path: AppRoutePaths.foundation,
          name: AppRouteNames.foundation,
          builder: (context, state) => const FoundationScreen(),
        ),
        GoRoute(
          path: AppRoutePaths.navigationCheck,
          name: AppRouteNames.navigationCheck,
          builder: (context, state) => const NavigationVerificationScreen(),
        ),
      ],
    ],
    errorBuilder: (context, state) => const PageNotFoundScreen(),
  );

  /// App-wide rules: the entry point, role-specific homes, and keeping a
  /// signed-in person out of the account screens.
  static String? _guard(SessionState session, String path) {
    final role = session.role;
    if (path == AppRoutePaths.root) {
      return role == null ? AppRoutePaths.welcome : AppRoutePaths.home(role);
    }
    // Everything under /traveller/ or /caretaker/ belongs to that role.
    for (final area in UserRole.values) {
      if (path.startsWith('/${area.name}/') && role != area) {
        return AppRoutePaths.auth(area, AuthStep.signIn);
      }
    }
    final isAccountScreen =
        path == AppRoutePaths.welcome ||
        path == AppRoutePaths.roleChoice ||
        path.startsWith('/auth/');
    if (role != null && isAccountScreen) return AppRoutePaths.home(role);
    return null;
  }

  static T? _feature<T extends FeatureSegment>(
    GoRouterState state,
    List<T> values,
  ) {
    final segment = state.pathParameters['feature'];
    for (final feature in values) {
      if (feature.segment == segment) return feature;
    }
    return null;
  }

  static UserRole? _role(GoRouterState state) {
    final name = state.pathParameters['role'];
    for (final role in UserRole.values) {
      if (role.name == name) return role;
    }
    return null;
  }

  /// Steps that only make sense with data from the previous step; opened
  /// without it (for example after the app restarts), they go back to the
  /// start of their flow.
  static AuthStep? _restartFor(AuthStep step, Object? extra) => switch (step) {
    AuthStep.registerReview when extra is! RegistrationDraft =>
      AuthStep.register,
    AuthStep.signInFailed ||
    AuthStep.registered ||
    AuthStep.passwordChanged when extra is! AuthFlowOutcome => AuthStep.signIn,
    AuthStep.resetCode || AuthStep.newPassword
        when extra is! PasswordResetProgress =>
      AuthStep.forgotPassword,
    _ => null,
  };

  static GoRoute _authRoute(AuthStep step) => GoRoute(
    path: '/auth/:role/${step.segment}',
    redirect: (context, state) {
      final role = _role(state);
      if (role == null) return AppRoutePaths.roleChoice;
      final restart = _restartFor(step, state.extra);
      return restart == null ? null : AppRoutePaths.auth(role, restart);
    },
    builder: (context, state) => _authScreen(step, _role(state)!, state.extra),
  );

  static Widget _authScreen(AuthStep step, UserRole role, Object? extra) =>
      switch (step) {
        AuthStep.signIn => SignInScreen(role: role),
        AuthStep.signInFailed => SignInFailedScreen(role: role),
        AuthStep.register => RegisterScreen(role: role),
        AuthStep.registerReview => RegisterReviewScreen(
          draft: extra! as RegistrationDraft,
        ),
        AuthStep.registered => RegisteredScreen(role: role),
        AuthStep.forgotPassword => ForgotPasswordScreen(role: role),
        AuthStep.resetCode => ResetCodeScreen(
          role: role,
          progress: extra! as PasswordResetProgress,
        ),
        AuthStep.newPassword => NewPasswordScreen(
          role: role,
          progress: extra! as PasswordResetProgress,
        ),
        AuthStep.passwordChanged => PasswordChangedScreen(role: role),
      };
}
