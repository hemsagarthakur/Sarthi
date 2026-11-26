import '../models/trip_record.dart';
import '../services/trip_history_service.dart';

/// TEMPORARY in-memory trip history, kept per traveller id (FD8).
///
/// Empty by default: no journeys exist until 3G, and finished trips are
/// never invented. Tests pass [trips] to exercise the screens.
class MockTripHistoryService implements TripHistoryService {
  MockTripHistoryService({Map<String, List<TripRecord>> trips = const {}}) {
    trips.forEach((id, list) => _trips[id] = List.of(list));
  }

  final Map<String, List<TripRecord>> _trips = {};

  @override
  Future<List<TripRecord>> recentTrips(String travellerId) async {
    final trips = List.of(_trips[travellerId] ?? const <TripRecord>[])
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return List.unmodifiable(trips);
  }
}
