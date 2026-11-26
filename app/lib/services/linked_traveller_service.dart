import '../models/linked_traveller.dart';

/// Thrown when a caretaker's linked travellers cannot be loaded.
class TravellersUnavailableException implements Exception {
  const TravellersUnavailableException();
}

/// Travellers who have linked one caretaker. A caretaker may support several
/// travellers. 3F adds linking and consent on top of this; no endpoints are
/// assumed here.
abstract interface class LinkedTravellerService {
  Future<List<LinkedTraveller>> linkedTravellers(String caretakerId);
}
