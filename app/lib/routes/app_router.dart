import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../screens/common/component_gallery/component_gallery_screen.dart';
import '../screens/common/foundation_screen.dart';
import '../screens/common/navigation_verification_screen.dart';
import 'app_route_names.dart';

abstract final class AppRouter {
  static GoRouter createRouter() => GoRouter(
    initialLocation: AppRoutePaths.foundation,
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
