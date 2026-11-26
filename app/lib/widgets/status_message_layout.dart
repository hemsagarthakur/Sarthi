import 'package:flutter/material.dart';

import '../constants/app_artwork.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'illustration_panel.dart';
import 'sarthi_screen_layout.dart';

/// Confirmation and message screens (the "status / message" layout from the
/// 3A frame map): picture, one short message and stacked actions.
class StatusMessageLayout extends StatelessWidget {
  const StatusMessageLayout({
    super.key,
    required this.title,
    required this.artwork,
    required this.message,
    required this.actions,
  });

  final String title;
  final AppArtwork artwork;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return SarthiScreenLayout(
      title: title,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The message says what happened, so the picture is decorative.
          IllustrationPanel(artwork: artwork, decorative: true),
          const SizedBox(height: AppSpacing.section),
          Semantics(
            liveRegion: true,
            child: Text(message, style: AppTypography.body),
          ),
        ],
      ),
      actions: actions,
    );
  }
}
