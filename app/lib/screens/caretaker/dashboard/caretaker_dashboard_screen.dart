import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../models/linked_traveller.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../services/linked_traveller_service.dart';
import '../../../services/traveller_selection.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../widgets/illustration_panel.dart';
import '../../../widgets/inline_notice.dart';
import '../../../widgets/linked_person_row.dart';
import '../../../widgets/profile_button.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';

/// C06 caretaker dashboard (Figma `1:2140`) for the signed-in caretaker.
///
/// With one linked traveller it shows "`name`'s journey"; with several it
/// first asks which traveller to support; with none it says so. There is
/// no live journey data yet, so the status says that instead of Figma's
/// sample microbus update. View progress and Alerts open
/// honest "not ready yet" screens; Saved places opens C12; More opens C07. The header's profile
/// button (Figma `76:2733`) opens L02.
class CaretakerDashboardScreen extends StatefulWidget {
  const CaretakerDashboardScreen({super.key});

  @override
  State<CaretakerDashboardScreen> createState() =>
      _CaretakerDashboardScreenState();
}

class _CaretakerDashboardScreenState extends State<CaretakerDashboardScreen> {
  Future<List<LinkedTraveller>>? _travellers;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _travellers ??= _load();
  }

  Future<List<LinkedTraveller>> _load() => loadLinkedTravellers(
    context.read<SessionState>(),
    context.read<LinkedTravellerService>(),
  );

  void _retry() {
    final travellers = _load();
    // Block body: an arrow would return the Future to setState.
    setState(() {
      _travellers = travellers;
    });
  }

  void _notReady(CaretakerFeature feature) =>
      context.push(AppRoutePaths.caretakerNotReady(feature));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final chosen = context.select<SessionState, LinkedTraveller?>(
      (session) => session.selectedTraveller,
    );

    return FutureBuilder<List<LinkedTraveller>>(
      future: _travellers,
      builder: (context, snapshot) {
        final loaded =
            snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError;
        final travellers = loaded
            ? snapshot.data ?? const <LinkedTraveller>[]
            : const <LinkedTraveller>[];
        final current = loaded ? chosen : null;

        final String title;
        final Widget content;
        final List<Widget> actions;
        if (snapshot.connectionState != ConnectionState.done) {
          title = l10n.caretakerHomeTitle;
          content = Semantics(
            liveRegion: true,
            child: Text(l10n.loadingMessage, style: AppTypography.body),
          );
          actions = const [];
        } else if (snapshot.hasError) {
          title = l10n.caretakerHomeTitle;
          content = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InlineNotice(
                key: const Key('travellers-load-failed'),
                message: l10n.loadFailed,
              ),
            ],
          );
          actions = [
            SarthiButton(
              key: const Key('travellers-retry'),
              label: l10n.tryAgainAction,
              icon: Icons.replay,
              onPressed: _retry,
            ),
          ];
        } else if (travellers.isEmpty) {
          title = l10n.caretakerHomeTitle;
          content = Text(
            l10n.noLinkedTravellers,
            key: const Key('no-linked-travellers'),
            style: AppTypography.body,
          );
          actions = [_linkTraveller(l10n, SarthiButtonVariant.primary)];
        } else if (current == null) {
          title = l10n.chooseTravellerTitle;
          content = _TravellerChoices(travellers: travellers);
          actions = [_linkTraveller(l10n, SarthiButtonVariant.secondary)];
        } else {
          title = l10n.travellerJourneyTitle(current.name);
          content = _JourneyStatus(traveller: current);
          actions = _journeyActions(l10n, canChange: travellers.length > 1);
        }

        return SarthiScreenLayout(
          title: title,
          headerTrailing: ProfileButton(
            key: const Key('open-profile'),
            label: l10n.profileTitle,
            onTap: () => context.push(AppRoutePaths.caretakerProfile),
          ),
          headerTrailingWidth: ProfileButton.size,
          content: content,
          actions: actions,
        );
      },
    );
  }

  Widget _linkTraveller(AppLocalizations l10n, SarthiButtonVariant variant) =>
      SarthiButton(
        key: const Key('link-traveller'),
        label: l10n.linkTravellerAction,
        icon: Icons.person_add_alt,
        variant: variant,
        onPressed: () => _notReady(CaretakerFeature.linkTraveller),
      );

  List<Widget> _journeyActions(
    AppLocalizations l10n, {
    required bool canChange,
  }) => [
    SarthiButton(
      key: const Key('view-progress'),
      label: l10n.viewProgressAction,
      icon: Icons.route_outlined,
      onPressed: () => _notReady(CaretakerFeature.journeyProgress),
    ),
    // Figma shows "Alerts · 1 new"; no count is shown until alerts exist.
    SarthiButton(
      key: const Key('alerts'),
      label: l10n.alertsAction,
      icon: Icons.notifications_none,
      variant: SarthiButtonVariant.secondary,
      onPressed: () => _notReady(CaretakerFeature.alerts),
    ),
    SarthiButton(
      key: const Key('saved-places'),
      label: l10n.savedPlacesAction,
      icon: Icons.place_outlined,
      variant: SarthiButtonVariant.secondary,
      onPressed: () => context.push(AppRoutePaths.caretakerPlaces),
    ),
    SarthiButton(
      key: const Key('more'),
      label: l10n.moreAction,
      icon: Icons.more_horiz,
      variant: SarthiButtonVariant.secondary,
      onPressed: () => context.push(AppRoutePaths.caretakerTools),
    ),
    if (canChange)
      SarthiButton(
        key: const Key('change-traveller'),
        label: l10n.changeTravellerAction,
        icon: Icons.swap_horiz,
        variant: SarthiButtonVariant.secondary,
        onPressed: () => context.read<SessionState>().selectTraveller(null),
      ),
  ];
}

class _TravellerChoices extends StatelessWidget {
  const _TravellerChoices({required this.travellers});

  final List<LinkedTraveller> travellers;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.chooseTravellerMessage, style: AppTypography.body),
        for (final traveller in travellers) ...[
          const SizedBox(height: AppSpacing.medium),
          LinkedPersonRow(
            key: ValueKey('traveller-${traveller.id}'),
            name: traveller.name,
            status: l10n.linkedStatus,
            onTap: () =>
                context.read<SessionState>().selectTraveller(traveller),
          ),
        ],
      ],
    );
  }
}

class _JourneyStatus extends StatelessWidget {
  const _JourneyStatus({required this.traveller});

  final LinkedTraveller traveller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Figma shows the bus; with no journey data a traveller picture
        // avoids implying they are on a bus.
        const IllustrationPanel(
          artwork: AppArtwork.traveller,
          decorative: true,
        ),
        const SizedBox(height: AppSpacing.medium),
        Semantics(
          liveRegion: true,
          child: Text(
            l10n.noJourneyInfo,
            key: const Key('no-journey-info'),
            style: AppTypography.body,
          ),
        ),
      ],
    );
  }
}
