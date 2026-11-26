import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/app_artwork.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../routes/app_route_names.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../widgets/illustration_panel.dart';
import '../../../widgets/labelled_text_field.dart';
import '../../../widgets/linked_person_row.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';
import '../../../widgets/step_indicator.dart';

/// Debug-only gallery of every shared component for the 3B device check
/// (FD19). Registered only when `kDebugMode` is true; removed before 3I.
class ComponentGalleryScreen extends StatefulWidget {
  const ComponentGalleryScreen({super.key});

  @override
  State<ComponentGalleryScreen> createState() => _ComponentGalleryScreenState();
}

class _ComponentGalleryScreenState extends State<ComponentGalleryScreen> {
  String? _lastAction;

  void _record(String action) => setState(() => _lastAction = action);

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutePaths.foundation);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SarthiScreenLayout(
      title: l10n.galleryTitle,
      onListen: () => _record(l10n.listenAction),
      onHelp: () => _record(l10n.helpAction),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              _lastAction == null
                  ? l10n.galleryNoAction
                  : l10n.galleryLastAction(_lastAction!),
              key: const Key('gallery-last-action'),
              style: AppTypography.body,
            ),
          ),
          _Section(
            title: l10n.galleryButtons,
            children: [
              SarthiButton(
                label: l10n.galleryPrimarySample,
                icon: Icons.play_arrow,
                onPressed: () => _record(l10n.galleryPrimarySample),
              ),
              SarthiButton(
                label: l10n.backAction,
                icon: Icons.arrow_back,
                variant: SarthiButtonVariant.secondary,
                onPressed: () => _record(l10n.backAction),
              ),
              SarthiButton(
                label: l10n.galleryRouteSample,
                detail: l10n.galleryRouteDetail,
                icon: Icons.directions_bus,
                variant: SarthiButtonVariant.route,
                onPressed: () => _record(l10n.galleryRouteSample),
              ),
            ],
          ),
          _Section(
            title: l10n.galleryFields,
            children: [
              LabelledTextField(
                label: l10n.galleryFieldLabel,
                keyboardType: TextInputType.emailAddress,
              ),
              LabelledTextField(
                label: l10n.galleryPasswordLabel,
                isPassword: true,
              ),
              LabelledTextField(
                label: l10n.galleryFieldLabel,
                errorText: l10n.galleryErrorSample,
              ),
            ],
          ),
          _Section(
            title: l10n.gallerySteps,
            children: const [
              StepIndicator(current: 1, total: 4),
              StepIndicator(current: 4, total: 4),
            ],
          ),
          _Section(
            title: l10n.galleryPeople,
            children: [
              LinkedPersonRow(
                name: l10n.gallerySampleName,
                status: l10n.gallerySampleStatus,
                onTap: () => _record(l10n.gallerySampleName),
              ),
              LinkedPersonRow(
                name: l10n.gallerySampleName,
                status: l10n.gallerySampleStatus,
              ),
            ],
          ),
          _Section(
            title: l10n.galleryIllustrations,
            children: [
              Text(l10n.galleryTemporaryNote, style: AppTypography.fieldValue),
              for (final artwork in AppArtwork.values)
                IllustrationPanel(artwork: artwork),
            ],
          ),
        ],
      ),
      actions: [
        SarthiButton(
          key: const Key('gallery-back'),
          label: l10n.backAction,
          icon: Icons.arrow_back,
          variant: SarthiButtonVariant.secondary,
          onPressed: _back,
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: AppTypography.personName),
          ),
          for (final child in children) ...[
            const SizedBox(height: AppSpacing.medium),
            child,
          ],
        ],
      ),
    );
  }
}
