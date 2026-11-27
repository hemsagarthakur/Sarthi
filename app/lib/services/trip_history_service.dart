import '../models/trip_record.dart';

/// Thrown when trips cannot be loaded (for example no connection).
class TripsUnavailableException implements Exception {
  const TripsUnavailableException();
}

/// Thrown when a caretaker asks for the trips of a traveller who is not
/// (or no longer) linked to them.
class TripsAccessDeniedException implements Exception {
  const TripsAccessDeniedException();
}

/// Finished trips of one traveller, newest first. Trips are recorded by the
/// journey screens (3G) and the backend; this interface only reads them.
/// Travellers read their own trips; caretakers read a linked traveller's
/// trips from the same records, with the link checked on every call.
abstract interface class TripHistoryService {
  Future<List<TripRecord>> recentTrips(String travellerId);

  Future<List<TripRecord>> tripsForCaretaker({
    required String caretakerId,
    required String travellerId,
  });
}
