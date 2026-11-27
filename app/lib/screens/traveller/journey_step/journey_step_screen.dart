import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../models/travel_route.dart';
import '../../../models/user_role.dart';
import '../../../providers/journey_state.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../utils/place_labels.dart';
import '../../../widgets/illustration_panel.dart';
import '../../../widgets/inline_notice.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';
import '../../../widgets/status_message_layout.dart';
import '../../../widgets/step_indicator.dart';

/// The journey in progress: one step at a time in the J03–J06 layout
/// (Figma `1:873`, `1:924`, `1:964`, `1:1004`; R04 `1:3941` for changing
/// buses), then J07 arrival (`1:1077`). Heading and picture follow the step
/// kind; "STEP n OF m" and the route's instruction sit under the picture;
/// the one button confirms the step. Nothing moves on by itself, and arrival
/// is what the traveller confirmed, not a location check. Practice journeys
/// say so on every screen.
class JourneyStepScreen extends StatelessWidget {
  const JourneyStepScreen({super.key});

  void _leave(BuildContext context, JourneyState journey) {
    final practice = journey.plan?.isPractice ?? false;
    journey.end();
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(
        practice
            ? AppRoutePaths.travellerPractice
            : AppRoutePaths.home(UserRole.traveller),
      );
    }
  }

  void _finish(BuildContext context, JourneyState journey) {
    journey.end();
    context.go(AppRoutePaths.home(UserRole.traveller));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final journey = context.watch<JourneyState>();
    final plan = journey.plan;
    if (plan == null) {
      return StatusMessageLayout(
        key: const Key('no-trip'),
        title: l10n.noTripInProgress,
        message: l10n.noTripInProgress,
        actions: [
          SarthiButton(
            key: const Key('no-trip-home'),
            label: l10n.backHomeAction,
            icon: Icons.home_outlined,
            onPressed: () => context.go(AppRoutePaths.home(UserRole.traveller)),
          ),
        ],
      );
    }

    final place = plan.isPractice
        ? l10n.practicePlace
        : placeLabel(l10n, plan.place);
    final banner = plan.isPractice
        ? InlineNotice(
            key: const Key('practice-banner'),
            message: l10n.practiceBanner,
          )
        : null;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // Back goes to the previous step; from the first step it leaves
        // the journey (pause and cancel come in 3G.3).
        if (journey.arrived) {
          _finish(context, journey);
        } else if (!journey.back()) {
          _leave(context, journey);
        }
      },
      child: journey.arrived
          ? _Arrival(
              place: place,
              banner: banner,
              onFinish: () {
                _finish(context, journey);
              },
            )
          : _Step(
              plan: plan,
              index: journey.step,
              place: place,
              banner: banner,
              // The step shown is passed along, so a second tap on the same
              // step is ignored (no double progression).
              onDone: (index) => journey.advance(index),
            ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.plan,
    required this.index,
    required this.place,
    required this.banner,
    required this.onDone,
  });

  final JourneyPlan plan;
  final int index;
  final String place;
  final Widget? banner;
  final void Function(int index) onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final steps = plan.route.steps;
    final step = steps[index];
    final (title, done, artwork) = switch (step.kind) {
      StepKind.walkToStop => (
        l10n.stepTitleWalkToStop,
        l10n.stepDoneAtStop,
        AppArtwork.walk,
      ),
      StepKind.board => (
        l10n.stepTitleBoard,
        l10n.stepDoneOnBus,
        AppArtwork.bus,
      ),
      StepKind.ride => (l10n.stepTitleRide, l10n.stepDoneRide, AppArtwork.bus),
      StepKind.transfer => (
        l10n.stepTitleTransfer,
        l10n.stepDoneTransfer,
        AppArtwork.bus,
      ),
      StepKind.getOff => (
        l10n.stepTitleGetOff,
        l10n.stepDoneGotOff,
        AppArtwork.bus,
      ),
      StepKind.walkToDestination => (
        l10n.stepTitleWalkToPlace(place),
        l10n.stepDoneAtPlace(place),
        plan.place.kind.artwork,
      ),
    };

    return SarthiScreenLayout(
      // A new key per step so screen readers start at the new step.
      key: ValueKey('journey-step-$index'),
      title: title,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (banner case final banner?) ...[
            banner,
            const SizedBox(height: AppSpacing.medium),
          ],
          IllustrationPanel(artwork: artwork, decorative: true),
          const SizedBox(height: AppSpacing.section),
          StepIndicator(current: index + 1, total: steps.length),
          const SizedBox(height: AppSpacing.small),
          Semantics(
            liveRegion: true,
            child: Text(
              step.instruction,
              key: const Key('step-instruction'),
              style: AppTypography.body,
            ),
          ),
        ],
      ),
      actions: [
        SarthiButton(
          key: const Key('step-done'),
          label: done,
          icon: Icons.check,
          onPressed: () => onDone(index),
        ),
      ],
    );
  }
}

class _Arrival extends StatelessWidget {
  const _Arrival({
    required this.place,
    required this.banner,
    required this.onFinish,
  });

  final String place;
  final Widget? banner;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = context.select<SessionState, String>(
      (s) => s.account?.name.trim() ?? '',
    );
    return StatusMessageLayout(
      key: const Key('journey-arrived'),
      title: l10n.arrivedTitle,
      artwork: AppArtwork.done,
      message: name.isEmpty
          ? l10n.arrivedMessageNoName(place)
          : l10n.arrivedMessage(name, place),
      footer: banner,
      actions: [
        // Figma's "Tell Mum" needs caretaker updates (3G.3).
        SarthiButton(
          key: const Key('finish-trip'),
          label: l10n.finishTripAction,
          icon: Icons.home_outlined,
          onPressed: onFinish,
        ),
      ],
    );
  }
}
