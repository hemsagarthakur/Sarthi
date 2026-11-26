import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../models/user_role.dart';
import '../../../routes/app_route_names.dart';
import '../../../services/auth_service.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_spacing.dart';
import '../../../theme/app_typography.dart';
import '../../../utils/credential_validator.dart';
import '../../../widgets/labelled_text_field.dart';
import '../../../widgets/sarthi_button.dart';
import '../../../widgets/sarthi_screen_layout.dart';

/// T01 Traveller sign in (Figma `1:256`) and C01 Caretaker sign in
/// (`1:1952`): one layout with a [role] parameter (FD7, FD9).
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, required this.role});

  final UserRole role;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  CredentialIssue? _identifierIssue;
  CredentialIssue? _passwordIssue;
  SignInResult? _failure;
  bool _submitting = false;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _message(AppLocalizations l10n, CredentialIssue? issue) =>
      switch (issue) {
        CredentialIssue.identifierMissing => l10n.identifierMissing,
        CredentialIssue.identifierInvalid => l10n.identifierInvalid,
        CredentialIssue.passwordMissing => l10n.passwordMissing,
        null => null,
      };

  Future<void> _submit() async {
    final identifierIssue = CredentialValidator.checkIdentifier(
      _identifier.text,
    );
    final passwordIssue = CredentialValidator.checkPassword(_password.text);
    setState(() {
      _identifierIssue = identifierIssue;
      _passwordIssue = passwordIssue;
      _failure = null;
    });
    if (identifierIssue != null || passwordIssue != null) return;

    setState(() => _submitting = true);
    final result = await context.read<AuthService>().signIn(
      role: widget.role,
      identifier: _identifier.text,
      password: _password.text,
    );
    if (!mounted) return;
    setState(() => _submitting = false);

    switch (result) {
      case SignInSuccess():
        // Temporary destination until the traveller home (D01) and caretaker
        // dashboard (C06) exist in 3D/3E.
        context.go(AppRoutePaths.foundation);
      case SignInRejected() || SignInUnavailable():
        setState(() => _failure = result);
    }
  }

  void _back() =>
      context.canPop() ? context.pop() : context.go(AppRoutePaths.roleChoice);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = switch (_failure) {
      SignInRejected() => l10n.signInRejected,
      SignInUnavailable() => l10n.signInUnavailable,
      _ => null,
    };

    return SarthiScreenLayout(
      title: widget.role == UserRole.traveller
          ? l10n.travellerSignInTitle
          : l10n.caretakerSignInTitle,
      content: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.signInIntro, style: AppTypography.body),
            const SizedBox(height: AppSpacing.section),
            LabelledTextField(
              key: const Key('sign-in-identifier'),
              label: l10n.identifierLabel,
              hint: l10n.identifierHint,
              controller: _identifier,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [
                AutofillHints.email,
                AutofillHints.telephoneNumber,
              ],
              textInputAction: TextInputAction.next,
              errorText: _message(l10n, _identifierIssue),
            ),
            const SizedBox(height: AppSpacing.section),
            LabelledTextField(
              key: const Key('sign-in-password'),
              label: l10n.passwordLabel,
              controller: _password,
              isPassword: true,
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              errorText: _message(l10n, _passwordIssue),
            ),
            if (failure != null) ...[
              const SizedBox(height: AppSpacing.medium),
              Semantics(
                liveRegion: true,
                child: Row(
                  key: const Key('sign-in-failure'),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.brand),
                    const SizedBox(width: AppSpacing.small),
                    Expanded(
                      child: Text(
                        failure,
                        style: AppTypography.fieldValue.copyWith(
                          color: AppColors.brand,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        SarthiButton(
          key: const Key('sign-in-submit'),
          label: l10n.loginAction,
          icon: Icons.login,
          onPressed: _submitting ? null : _submit,
        ),
        // "Register / Create account" is added with the registration screens
        // in 3C.2, so this screen never offers a dead end.
        SarthiButton(
          key: const Key('sign-in-back'),
          label: l10n.backToRoleAction,
          icon: Icons.arrow_back,
          variant: SarthiButtonVariant.secondary,
          onPressed: _back,
        ),
      ],
    );
  }
}
