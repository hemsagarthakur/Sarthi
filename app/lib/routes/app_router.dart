import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../models/user_role.dart';
import '../screens/authentication/sign_in/sign_in_screen.dart';
import '../screens/common/component_gallery/component_gallery_screen.dart';
import '../screens/common/foundation_screen.dart';
import '../screens/common/navigation_verification_screen.dart';
import '../screens/onboarding/role_choice/role_choice_screen.dart';
import '../screens/onboarding/welcome/welcome_screen.dart';
import 'app_route_names.dart';

abstract final class AppRouter {
  /// [initialLocation] lets tests open a screen directly.
  static GoRouter createRouter({
    String initialLocation = AppRoutePaths.foundation,
  }) => GoRouter(
    initialLocation: initialLocation,
    routes: [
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
      GoRoute(
        path: AppRoutePaths.travellerSignIn,
        name: AppRouteNames.travellerSignIn,
        builder: (context, state) =>
            const SignInScreen(role: UserRole.traveller),
      ),
      GoRoute(
        path: AppRoutePaths.caretakerSignIn,
        name: AppRouteNames.caretakerSignIn,
        builder: (context, state) =>
            const SignInScreen(role: UserRole.caretaker),
      ),
      // Temporary component gallery (FD19); never registered in release.
      if (kDebugMode)
        GoRoute(
          path: AppRoutePaths.componentGallery,
          name: AppRouteNames.componentGallery,
          builder: (context, state) => const ComponentGalleryScreen(),
        ),
    ],
    errorBuilder: (context, state) =>
        const NavigationVerificationScreen(isUnknownRoute: true),
  );
}
