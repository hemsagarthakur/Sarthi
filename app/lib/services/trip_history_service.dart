import '../models/trip_record.dart';

/// Thrown when trips cannot be loaded (for example no connection).
class TripsUnavailableException implements Exception {
  const TripsUnavailableException();
}

/// Finished trips of one traveller, newest first. Trips are recorded by the
/// journey screens (3G) and the backend; this interface only reads them.
abstract interface class TripHistoryService {
  Future<List<TripRecord>> recentTrips(String travellerId);
}
