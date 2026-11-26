import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../models/auth_flow_data.dart';
import '../models/user_role.dart';
import '../providers/session_state.dart';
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
import '../screens/common/page_not_found/page_not_found_screen.dart';
import '../screens/common/signed_in_placeholder/signed_in_placeholder_screen.dart';
import '../screens/onboarding/role_choice/role_choice_screen.dart';
import '../screens/onboarding/welcome/welcome_screen.dart';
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
      for (final role in UserRole.values)
        GoRoute(
          path: AppRoutePaths.home(role),
          builder: (context, state) => SignedInPlaceholderScreen(role: role),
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
    for (final homeRole in UserRole.values) {
      if (path == AppRoutePaths.home(homeRole) && role != homeRole) {
        return AppRoutePaths.auth(homeRole, AuthStep.signIn);
      }
    }
    final isAccountScreen =
        path == AppRoutePaths.welcome ||
        path == AppRoutePaths.roleChoice ||
        path.startsWith('/auth/');
    if (role != null && isAccountScreen) return AppRoutePaths.home(role);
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
