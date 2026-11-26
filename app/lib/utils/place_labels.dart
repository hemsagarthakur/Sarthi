import '../l10n/generated/app_localizations.dart';
import '../models/saved_place.dart';

/// The name shown for a place: the caretaker's name for it, or the localized
/// name of its kind.
String placeLabel(AppLocalizations l10n, SavedPlace place) {
  final name = place.name?.trim();
  if (name != null && name.isNotEmpty) return name;
  return switch (place.kind) {
    PlaceKind.home => l10n.placeHome,
    PlaceKind.centre => l10n.placeCentre,
    PlaceKind.market => l10n.placeMarket,
    PlaceKind.other => l10n.placeOther,
  };
}
