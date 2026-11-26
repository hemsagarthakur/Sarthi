import 'package:go_router/go_router.dart';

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
    ],
    errorBuilder: (context, state) =>
        const NavigationVerificationScreen(isUnknownRoute: true),
  );
}
