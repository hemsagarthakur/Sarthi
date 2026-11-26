import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_assets.dart';
import '../../routes/app_route_names.dart';
import '../../theme/app_spacing.dart';

/// Temporary verification view until the designed, localized screens are built.
class FoundationScreen extends StatelessWidget {
  const FoundationScreen({super.key});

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
                Image.asset(
                  AppAssets.logo,
                  width: 160,
                  height: 160,
                  semanticLabel: 'Sarthi logo: route line with two pins',
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  'SARTHI',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'Your Travel Guide',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'Application foundation',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.large),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () =>
                        context.push(AppRoutePaths.navigationCheck),
                    icon: const Icon(
                      Icons.arrow_forward,
                      semanticLabel: 'Next',
                    ),
                    label: const Text('Next'),
                  ),
                ),
                const SizedBox(height: AppSpacing.medium),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        context.pushNamed(AppRouteNames.navigationCheck),
                    icon: const Icon(
                      Icons.route_outlined,
                      semanticLabel: 'Route',
                    ),
                    label: const Text('By name'),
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
