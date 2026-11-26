import 'package:flutter/material.dart';

import '../constants/app_artwork.dart';
import '../theme/app_colors.dart';
import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'artwork_image.dart';

/// White card with a large picture and a label, used for role choice (S02)
/// and destinations (D01). The whole card is one button named by [label];
/// the picture is decorative because the label already says what it shows.
class PictureCard extends StatelessWidget {
  const PictureCard({
    super.key,
    required this.artwork,
    required this.label,
    required this.onTap,
  });

  final AppArtwork artwork;

  /// Shown under the picture; for destinations it comes from data.
  final String label;
  final VoidCallback? onTap;

  static const padding = AppSpacing.medium;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.card),
            side: const BorderSide(color: AppColors.line, width: 1.5),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.pictureCardMinHeight,
              ),
              child: Padding(
                padding: const EdgeInsets.all(padding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ExcludeSemantics(
                      child: ArtworkImage(
                        artwork: artwork,
                        size: AppSpacing.pictureCardArtwork,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: AppTypography.button,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
