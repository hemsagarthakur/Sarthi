import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/user_role.dart';
import '../../../routes/app_route_names.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/status_message_layout.dart';

/// Honest placeholder for a traveller feature planned for a later phase:
/// it says the feature is not ready and offers Back. Nothing is simulated.
class NotReadyScreen extends StatelessWidget {
  const NotReadyScreen({super.key, required this.feature});

  final TravellerFeature feature;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StatusMessageLayout(
      title: l10n.notReadyTitle,
      message: switch (feature) {
        TravellerFeature.recentTrips => l10n.recentTripsNotReady,
        TravellerFeature.settings => l10n.settingsNotReady,
        TravellerFeature.placeRequest => l10n.placeRequestNotReady,
      },
      actions: [
        SarthiButton(
          key: const Key('not-ready-back'),
          label: l10n.backAction,
          icon: Icons.arrow_back,
          variant: SarthiButtonVariant.secondary,
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutePaths.home(UserRole.traveller)),
        ),
      ],
    );
  }
}
