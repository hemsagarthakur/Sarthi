import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../models/auth_flow_data.dart';
import '../models/user_role.dart';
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
      for (final step in AuthStep.values) _authRoute(step),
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
