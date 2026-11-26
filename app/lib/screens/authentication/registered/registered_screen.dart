import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../models/user_role.dart';
import '../../../routes/app_route_names.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/status_message_layout.dart';

/// Registration confirmation, built on the status layout (FD21). Figma goes
/// from T05 to T10 sharing consent, which is account linking (3F); the
/// person signs in themselves rather than being signed in automatically.
class RegisteredScreen extends StatelessWidget {
  const RegisteredScreen({super.key, required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StatusMessageLayout(
      title: l10n.registeredTitle,
      artwork: AppArtwork.done,
      message: l10n.registeredMessage,
      actions: [
        SarthiButton(
          key: const Key('registered-sign-in'),
          label: l10n.signInAction,
          icon: Icons.login,
          onPressed: () =>
              context.go(AppRoutePaths.auth(role, AuthStep.signIn)),
        ),
      ],
    );
  }
}
