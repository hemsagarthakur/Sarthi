import '../models/saved_place.dart';
import '../services/places_service.dart';

/// SAMPLE DATA for interface development only (FD8): the three D01 place
/// kinds, with no names, addresses or coordinates. Labels are localized
/// from the kind, so nothing here is presented as a real location.
const samplePlaceKinds = [PlaceKind.home, PlaceKind.centre, PlaceKind.market];

/// TEMPORARY in-memory saved places, kept separately for each traveller id.
///
/// With [seedSamplePlaces], a traveller with no places yet is given the
/// [samplePlaceKinds] for this app session so the dashboard can be tried.
/// Nothing is sent or stored. Replaced by an API-backed [PlacesService].
class MockPlacesService implements PlacesService {
  MockPlacesService({
    Map<String, List<SavedPlace>> places = const {},
    this.seedSamplePlaces = true,
  }) {
    places.forEach((id, list) => _places[id] = List.of(list));
  }

  final bool seedSamplePlaces;
  final Map<String, List<SavedPlace>> _places = {};

  @override
  Future<List<SavedPlace>> savedPlaces(String travellerId) async {
    final places = _places.putIfAbsent(
      travellerId,
      () => seedSamplePlaces
          ? [
              for (final kind in samplePlaceKinds)
                SavedPlace(id: '$travellerId-${kind.name}', kind: kind),
            ]
          : [],
    );
    return List.unmodifiable(places);
  }
}
