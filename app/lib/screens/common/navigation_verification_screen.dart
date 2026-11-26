import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/app_route_names.dart';
import '../../theme/app_spacing.dart';

/// Temporary route check, shared with the unknown-route fallback.
class NavigationVerificationScreen extends StatelessWidget {
  const NavigationVerificationScreen({super.key, this.isUnknownRoute = false});

  final bool isUnknownRoute;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
              vertical: AppSpacing.large,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isUnknownRoute ? Icons.info_outline : Icons.route_outlined,
                  size: 64,
                  semanticLabel: isUnknownRoute
                      ? 'Page unavailable'
                      : 'Navigation check',
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  isUnknownRoute ? 'Page unavailable' : 'Navigation check',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  isUnknownRoute
                      ? 'Return to the Sarthi foundation.'
                      : 'Routes are connected.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.large),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      if (!isUnknownRoute && context.canPop()) {
                        context.pop();
                      } else {
                        context.goNamed(AppRouteNames.foundation);
                      }
                    },
                    icon: Icon(
                      isUnknownRoute ? Icons.home_outlined : Icons.arrow_back,
                      semanticLabel: isUnknownRoute ? 'Home' : 'Back',
                    ),
                    label: Text(isUnknownRoute ? 'Home' : 'Back'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
