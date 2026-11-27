import '../models/journey_snapshot.dart';

/// Thrown when a caretaker asks about a traveller not linked to them.
class JourneyAccessDeniedException implements Exception {
  const JourneyAccessDeniedException();
}

/// Thrown when journey information cannot be loaded.
class JourneyUnavailableException implements Exception {
  const JourneyUnavailableException();
}

/// The current journey of a linked traveller, for C06 and C08. Journeys are
/// produced by the journey screens (3G); this interface only reads them and
/// checks the link on every call. No endpoints are assumed here.
abstract interface class JourneyMonitorService {
  /// Null when the traveller is not on a journey.
  Future<JourneySnapshot?> currentJourney({
    required String caretakerId,
    required String travellerId,
  });
}
