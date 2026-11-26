import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_assets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../routes/app_route_names.dart';
import '../../theme/app_spacing.dart';

/// Temporary verification view until the designed, localized screens are built.
class FoundationScreen extends StatelessWidget {
  const FoundationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                  semanticLabel: l10n.logoSemantics,
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  l10n.sarthiBrand,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  l10n.travelGuideTagline,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  l10n.applicationFoundation,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.large),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () =>
                        context.push(AppRoutePaths.navigationCheck),
                    icon: Icon(
                      Icons.arrow_forward,
                      semanticLabel: l10n.nextAction,
                    ),
                    label: Text(l10n.nextAction),
                  ),
                ),
                const SizedBox(height: AppSpacing.medium),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        context.pushNamed(AppRouteNames.navigationCheck),
                    icon: Icon(
                      Icons.route_outlined,
                      semanticLabel: l10n.routeIconLabel,
                    ),
                    label: Text(l10n.namedRouteAction),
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
