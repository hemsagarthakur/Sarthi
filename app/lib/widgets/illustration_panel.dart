import 'package:flutter/material.dart';

import '../constants/app_artwork.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

/// White panel with one illustration centred, as in the Figma frames.
///
/// Takes an [AppArtwork] value rather than a path, so unapproved files cannot
/// be shown. Artwork awaiting approval appears as a temporary Material icon.
class IllustrationPanel extends StatelessWidget {
  const IllustrationPanel({
    super.key,
    required this.artwork,
    this.decorative = false,
  });

  final AppArtwork artwork;

  /// True when the screen text already says what the picture shows.
  final bool decorative;

  static String semanticsLabelFor(AppLocalizations l10n, AppArtwork artwork) =>
      switch (artwork) {
        AppArtwork.place => l10n.artworkPlace,
        AppArtwork.bus => l10n.artworkBus,
        AppArtwork.done => l10n.artworkDone,
        AppArtwork.help => l10n.artworkHelp,
        AppArtwork.home => l10n.artworkHome,
        AppArtwork.centre => l10n.artworkCentre,
        AppArtwork.market => l10n.artworkMarket,
        AppArtwork.walk => l10n.artworkWalk,
        AppArtwork.traveller => l10n.artworkTraveller,
        AppArtwork.caretaker => l10n.artworkCaretaker,
        AppArtwork.phone => l10n.artworkPhone,
      };

  @override
  Widget build(BuildContext context) {
    final label = semanticsLabelFor(AppLocalizations.of(context), artwork);
    const size = AppSpacing.illustrationSize;
    final assetPath = artwork.assetPath;
    final Widget picture = assetPath != null
        ? Image.asset(assetPath, width: size, height: size, fit: BoxFit.contain)
        : Icon(artwork.placeholderIcon, size: size, color: AppColors.brand);

    return Semantics(
      image: !decorative,
      label: decorative ? null : label,
      excludeSemantics: true,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          minHeight: AppSpacing.illustrationPanelHeight,
        ),
        padding: const EdgeInsets.all(AppSpacing.medium),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        alignment: Alignment.center,
        // Scales the artwork down only when the panel is narrower than it.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(width: size, height: size, child: picture),
        ),
      ),
    );
  }
}
