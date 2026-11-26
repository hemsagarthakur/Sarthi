import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/linked_caretaker.dart';
import '../../../models/user_role.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../services/caretaker_link_service.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_radii.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../utils/credential_validator.dart';
import '../../../widgets/inline_notice.dart';
import '../../../widgets/linked_person_row.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';

/// L01 "My profile" (Figma `76:2636`) for the signed-in traveller: name,
/// role and the email or masked mobile they signed in with (never a
/// password), linked caretakers from the link service, then Link a
/// caretaker (3F), Settings (3H), Sign out and Back to home. It uses the
/// standard layout so HELP stays visible (FD32).
class TravellerProfileScreen extends StatefulWidget {
  const TravellerProfileScreen({super.key});

  @override
  State<TravellerProfileScreen> createState() => _TravellerProfileScreenState();
}

class _TravellerProfileScreenState extends State<TravellerProfileScreen> {
  Future<List<LinkedCaretaker>>? _links;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _links ??= _load();
  }

  Future<List<LinkedCaretaker>> _load() {
    final id = context.read<SessionState>().account?.id ?? '';
    return context.read<CaretakerLinkService>().linkedCaretakers(id);
  }

  void _retry() {
    final links = _load();
    setState(() {
      _links = links;
    });
  }

  void _home() => context.canPop()
      ? context.pop()
      : context.go(AppRoutePaths.home(UserRole.traveller));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final account = context.watch<SessionState>().account;
    final name = account?.name.trim() ?? '';
    final identifier = account?.identifier.trim() ?? '';

    return SarthiScreenLayout(
      title: l10n.profileTitle,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Account details card (Figma 76:2638).
          MergeSemantics(
            child: Container(
              key: const Key('profile-account'),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.card),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name.isEmpty
                        ? l10n.roleTravellerLabel
                        : l10n.accountNameRole(name, l10n.roleTravellerLabel),
                    style: AppTypography.accountName,
                  ),
                  if (identifier.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.small),
                    Text(
                      CredentialValidator.isEmail(identifier)
                          ? l10n.accountEmail(identifier)
                          : l10n.accountMobile(
                              CredentialValidator.displayIdentifier(identifier),
                            ),
                      style: AppTypography.fieldValue,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.section),
          Semantics(
            header: true,
            child: Text(
              l10n.linkedCaretakersTitle,
              style: AppTypography.sectionHeading,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          FutureBuilder<List<LinkedCaretaker>>(
            future: _links,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return Semantics(
                  liveRegion: true,
                  child: Text(l10n.loadingMessage, style: AppTypography.body),
                );
              }
              if (snapshot.hasError) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InlineNotice(
                      key: const Key('links-load-failed'),
                      message: l10n.loadFailed,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    SarthiButton(
                      key: const Key('links-retry'),
                      label: l10n.tryAgainAction,
                      icon: Icons.replay,
                      variant: SarthiButtonVariant.secondary,
                      onPressed: _retry,
                    ),
                  ],
                );
              }
              final links = snapshot.data ?? const <LinkedCaretaker>[];
              if (links.isEmpty) {
                return Text(
                  l10n.noLinkedCaretakers,
                  key: const Key('no-linked-caretakers'),
                  style: AppTypography.body,
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final link in links) ...[
                    LinkedPersonRow(
                      key: ValueKey('linked-${link.id}'),
                      name: link.name,
                      status: l10n.linkedStatus,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                  ],
                ],
              );
            },
          ),
        ],
      ),
      actions: [
        SarthiButton(
          key: const Key('link-caretaker'),
          label: l10n.linkCaretakerAction,
          icon: Icons.person_add_alt,
          onPressed: () => context.push(
            AppRoutePaths.travellerNotReady(TravellerFeature.linkCaretaker),
          ),
        ),
        SarthiButton(
          key: const Key('profile-settings'),
          label: l10n.settingsAction,
          icon: Icons.settings_outlined,
          variant: SarthiButtonVariant.secondary,
          onPressed: () => context.push(
            AppRoutePaths.travellerNotReady(TravellerFeature.settings),
          ),
        ),
        // Moved here from D01; a confirmation (Figma 1:1832) comes with
        // Settings in 3H.
        SarthiButton(
          key: const Key('sign-out'),
          label: l10n.signOutAction,
          icon: Icons.logout,
          variant: SarthiButtonVariant.secondary,
          onPressed: () {
            context.read<SessionState>().signOut();
            context.go(AppRoutePaths.travellerSignIn);
          },
        ),
        SarthiButton(
          key: const Key('profile-home'),
          label: l10n.backToHomeAction,
          icon: Icons.home_outlined,
          variant: SarthiButtonVariant.secondary,
          onPressed: _home,
        ),
      ],
    );
  }
}
