import '../constants/app_artwork.dart';

/// What kind of place it is; decides the picture and the default label.
enum PlaceKind {
  home(AppArtwork.home),
  centre(AppArtwork.centre),
  market(AppArtwork.market),
  other(AppArtwork.place);

  const PlaceKind(this.artwork);

  final AppArtwork artwork;
}

/// A destination saved for one traveller. Only what D01 needs: no address,
/// coordinates or route data (those come with the backend and 3G).
class SavedPlace {
  const SavedPlace({required this.id, required this.kind, this.name});

  final String id;
  final PlaceKind kind;

  /// Name given by the caretaker; when absent the app shows the localized
  /// name of [kind] ("Home", "घर").
  final String? name;
}
