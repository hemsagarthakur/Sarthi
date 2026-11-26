import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../models/saved_place.dart';
import '../../../models/user_role.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../services/places_service.dart';
import '../../../theme/app_typography.dart';
import '../../../utils/place_labels.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';
import '../../../widgets/status_message_layout.dart';

/// The chosen destination, shown until J01 route choice exists (3G). It
/// confirms the choice and says plainly that routes are not ready. A place
/// that is not one of this traveller's saved places is never shown.
class DestinationScreen extends StatefulWidget {
  const DestinationScreen({super.key, required this.placeId});

  final String placeId;

  @override
  State<DestinationScreen> createState() => _DestinationScreenState();
}

class _DestinationScreenState extends State<DestinationScreen> {
  Future<SavedPlace?>? _place;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _place ??= _find();
  }

  Future<SavedPlace?> _find() async {
    final account = context.read<SessionState>().account;
    if (account == null) return null;
    try {
      final places = await context.read<PlacesService>().savedPlaces(
        account.id,
      );
      for (final place in places) {
        if (place.id == widget.placeId) return place;
      }
    } on PlacesUnavailableException {
      return null;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void back() => context.canPop()
        ? context.pop()
        : context.go(AppRoutePaths.home(UserRole.traveller));
    final backButton = SarthiButton(
      key: const Key('destination-back'),
      label: l10n.backAction,
      icon: Icons.arrow_back,
      variant: SarthiButtonVariant.secondary,
      onPressed: back,
    );

    return FutureBuilder<SavedPlace?>(
      future: _place,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return SarthiScreenLayout(
            title: l10n.travellerHomeTitle,
            content: Semantics(
              liveRegion: true,
              child: Text(l10n.placesLoading, style: AppTypography.body),
            ),
            actions: [backButton],
          );
        }
        final place = snapshot.data;
        if (place == null) {
          return StatusMessageLayout(
            title: l10n.placeNotFoundTitle,
            artwork: AppArtwork.help,
            message: l10n.placeNotFound,
            actions: [backButton],
          );
        }
        return StatusMessageLayout(
          title: l10n.goingToTitle(placeLabel(l10n, place)),
          artwork: place.kind.artwork,
          message: l10n.routesNotReady,
          actions: [backButton],
        );
      },
    );
  }
}
