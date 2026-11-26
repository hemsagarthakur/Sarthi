import '../models/saved_place.dart';

/// Thrown when saved places cannot be loaded (for example no connection).
class PlacesUnavailableException implements Exception {
  const PlacesUnavailableException();
}

/// Saved destinations for one traveller.
///
/// The real implementation reads them from the backend once its API is
/// defined; until then the app uses `MockPlacesService` from `lib/mock/`.
abstract interface class PlacesService {
  /// Places saved for [travellerId] only, in display order.
  Future<List<SavedPlace>> savedPlaces(String travellerId);
}
