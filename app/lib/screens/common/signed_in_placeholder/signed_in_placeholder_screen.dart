import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../models/user_role.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/status_message_layout.dart';

/// TEMPORARY screen after signing in, one per role, until the traveller home
/// (D01, 3D) and caretaker dashboard (C06, 3E) replace it. It says plainly
/// that the home screen is not built yet and offers Sign out.
class SignedInPlaceholderScreen extends StatelessWidget {
  const SignedInPlaceholderScreen({super.key, required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StatusMessageLayout(
      title: l10n.signedInTitle,
      artwork: AppArtwork.done,
      message: role == UserRole.traveller
          ? l10n.travellerHomePlaceholder
          : l10n.caretakerHomePlaceholder,
      actions: [
        SarthiButton(
          key: const Key('sign-out'),
          label: l10n.signOutAction,
          icon: Icons.logout,
          variant: SarthiButtonVariant.secondary,
          onPressed: () {
            context.read<SessionState>().signOut();
            context.go(AppRoutePaths.auth(role, AuthStep.signIn));
          },
        ),
      ],
    );
  }
}
