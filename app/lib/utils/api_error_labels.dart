import '../l10n/generated/app_localizations.dart';
import '../services/api_client.dart';

/// Friendly, localized wording for an [ApiErrorKind].
String apiErrorMessage(AppLocalizations l10n, ApiErrorKind kind) =>
    switch (kind) {
      ApiErrorKind.timeout => l10n.apiErrorTimeout,
      ApiErrorKind.noConnection => l10n.apiErrorNoConnection,
      ApiErrorKind.serviceFailed => l10n.apiErrorServiceFailed,
      ApiErrorKind.cancelled => l10n.apiErrorCancelled,
      ApiErrorKind.unknown => l10n.apiErrorUnknown,
    };
