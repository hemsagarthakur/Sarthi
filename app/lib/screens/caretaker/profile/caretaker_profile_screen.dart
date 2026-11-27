import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/linked_traveller.dart';
import '../../../models/user_role.dart';
import '../../../providers/session_state.dart';
import '../../../routes/app_route_names.dart';
import '../../../services/linked_traveller_service.dart';
import '../../../services/traveller_selection.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../widgets/account_card.dart';
import '../../../widgets/inline_notice.dart';
import '../../../widgets/linked_person_row.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';

/// L02 "My profile" for the signed-in caretaker (Figma `76:2655`): name,
/// role and email or masked mobile (never a password), then the linked
/// travellers. Tapping a traveller chooses them and returns to C06. Link a
/// traveller (3F) and Settings (3H) are not ready yet. The standard layout
/// keeps Listen and HELP, as on L01 (FD32).
class CaretakerProfileScreen extends StatefulWidget {
  const CaretakerProfileScreen({super.key});

  @override
  State<CaretakerProfileScreen> createState() => _CaretakerProfileScreenState();
}

class _CaretakerProfileScreenState extends State<CaretakerProfileScreen> {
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
    final travellers = _load()..ignore();
    setState(() {
      _travellers = travellers;
    });
  }

  void _backToJourney() => context.canPop()
      ? context.pop()
      : context.go(AppRoutePaths.home(UserRole.caretaker));

  void _choose(LinkedTraveller traveller) {
    context.read<SessionState>().selectTraveller(traveller);
    context.go(AppRoutePaths.home(UserRole.caretaker));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = context.watch<SessionState>();
    final chosenId = session.selectedTraveller?.id;

    return SarthiScreenLayout(
      title: l10n.profileTitle,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AccountCard(
            key: const Key('profile-account'),
            account: session.account,
            roleLabel: l10n.roleCaretakerLabel,
          ),
          const SizedBox(height: AppSpacing.section),
          Semantics(
            header: true,
            child: Text(
              l10n.linkedTravellersTitle,
              style: AppTypography.sectionHeading,
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          FutureBuilder<List<LinkedTraveller>>(
            future: _travellers,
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
                      key: const Key('travellers-load-failed'),
                      message: l10n.loadFailed,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    SarthiButton(
                      key: const Key('travellers-retry'),
                      label: l10n.tryAgainAction,
                      icon: Icons.replay,
                      variant: SarthiButtonVariant.secondary,
                      onPressed: _retry,
                    ),
                  ],
                );
              }
              final travellers = snapshot.data ?? const <LinkedTraveller>[];
              if (travellers.isEmpty) {
                return Text(
                  l10n.noLinkedTravellers,
                  key: const Key('no-linked-travellers'),
                  style: AppTypography.body,
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.chooseTravellerMessage,
                    style: AppTypography.fieldValue,
                  ),
                  for (final traveller in travellers) ...[
                    const SizedBox(height: AppSpacing.medium),
                    LinkedPersonRow(
                      key: ValueKey('linked-${traveller.id}'),
                      name: traveller.name,
                      status: traveller.id == chosenId
                          ? l10n.supportingNowStatus
                          : l10n.linkedStatus,
                      onTap: () => _choose(traveller),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
      actions: [
        SarthiButton(
          key: const Key('link-traveller'),
          label: l10n.linkTravellerAction,
          icon: Icons.person_add_alt,
          onPressed: () => context.push(
            AppRoutePaths.caretakerNotReady(CaretakerFeature.linkTraveller),
          ),
        ),
        SarthiButton(
          key: const Key('profile-settings'),
          label: l10n.settingsAction,
          icon: Icons.settings_outlined,
          variant: SarthiButtonVariant.secondary,
          onPressed: () => context.push(
            AppRoutePaths.caretakerNotReady(CaretakerFeature.settings),
          ),
        ),
        // Sign-out confirmation (Figma 1:1832) comes with Settings in 3H.
        SarthiButton(
          key: const Key('sign-out'),
          label: l10n.signOutAction,
          icon: Icons.logout,
          variant: SarthiButtonVariant.secondary,
          onPressed: () {
            context.read<SessionState>().signOut();
            context.go(AppRoutePaths.caretakerSignIn);
          },
        ),
        SarthiButton(
          key: const Key('profile-back'),
          label: l10n.backToJourneyAction,
          icon: Icons.arrow_back,
          variant: SarthiButtonVariant.secondary,
          onPressed: _backToJourney,
        ),
      ],
    );
  }
}
