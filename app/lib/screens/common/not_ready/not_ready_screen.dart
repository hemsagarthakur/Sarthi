import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/user_role.dart';
import '../../../routes/app_route_names.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/status_message_layout.dart';

/// Honest placeholder for a traveller or caretaker feature planned for a
/// later phase: it says the feature is not ready and offers Back. Nothing
/// is simulated.
class NotReadyScreen extends StatelessWidget {
  const NotReadyScreen.traveller({
    super.key,
    required TravellerFeature this.feature,
  }) : role = UserRole.traveller;

  const NotReadyScreen.caretaker({
    super.key,
    required CaretakerFeature this.feature,
  }) : role = UserRole.caretaker;

  final UserRole role;
  final FeatureSegment feature;

  String _message(AppLocalizations l10n) => switch (feature) {
    TravellerFeature.settings ||
    CaretakerFeature.settings => l10n.settingsNotReady,
    TravellerFeature.linkCaretaker => l10n.linkCaretakerNotReady,
    CaretakerFeature.linkTraveller => l10n.linkTravellerNotReady,
    CaretakerFeature.journeyProgress => l10n.journeyProgressNotReady,
    CaretakerFeature.alerts => l10n.alertsNotReady,
    CaretakerFeature.savedPlaces => l10n.savedPlacesNotReady,
    CaretakerFeature.placeRequests => l10n.placeRequestsNotReady,
    CaretakerFeature.history => l10n.journeyHistoryNotReady,
    CaretakerFeature.call => l10n.callNotReady,
    _ => l10n.notReadyTitle,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StatusMessageLayout(
      title: l10n.notReadyTitle,
      message: _message(l10n),
      actions: [
        SarthiButton(
          key: const Key('not-ready-back'),
          label: l10n.backAction,
          icon: Icons.arrow_back,
          variant: SarthiButtonVariant.secondary,
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(AppRoutePaths.home(role)),
        ),
      ],
    );
  }
}
