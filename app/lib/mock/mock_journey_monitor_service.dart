import '../models/journey_snapshot.dart';
import '../services/journey_monitor_service.dart';
import '../services/linked_traveller_service.dart';
import 'link_check.dart';

/// TEMPORARY in-memory journey snapshots, per traveller id (FD8).
///
/// Empty by default: no journey runs until 3G produces them, and no
/// position or progress is invented. Tests pass [journeys] as fixtures.
class MockJourneyMonitorService implements JourneyMonitorService {
  MockJourneyMonitorService({
    Map<String, JourneySnapshot> journeys = const {},
    this.links,
  }) : _journeys = Map.of(journeys);

  /// Caretaker → traveller links, asked on every call.
  final LinkedTravellerService? links;
  final Map<String, JourneySnapshot> _journeys;

  @override
  Future<JourneySnapshot?> currentJourney({
    required String caretakerId,
    required String travellerId,
  }) async {
    if (!await isLinked(links, caretakerId, travellerId)) {
      throw const JourneyAccessDeniedException();
    }
    return _journeys[travellerId];
  }
}
