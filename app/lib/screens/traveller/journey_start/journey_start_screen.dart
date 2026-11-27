import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/travel_route.dart';
import '../../../models/user_role.dart';
import '../../../routes/app_route_names.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/status_message_layout.dart';

/// Where a journey starts: reached only from J02 with a complete route
/// ([plan]). Step-by-step guidance (J03–J07) replaces this screen in 3G.2;
/// until then it says plainly that guidance is not ready.
class JourneyStartScreen extends StatelessWidget {
  const JourneyStartScreen({super.key, required this.plan});

  final JourneyPlan plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StatusMessageLayout(
      title: l10n.journeyStartTitle,
      artwork: plan.place.kind.artwork,
      message: l10n.journeyGuidanceNotReady,
      actions: [
        SarthiButton(
          key: const Key('journey-start-back'),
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
