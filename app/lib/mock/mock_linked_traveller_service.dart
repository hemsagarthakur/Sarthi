import '../models/linked_traveller.dart';
import '../services/linked_traveller_service.dart';

/// TEMPORARY in-memory traveller links, per caretaker id (FD8).
///
/// Empty by default: no traveller can be linked until 3F, and none is
/// invented. Tests pass [links] as fixtures; a caretaker only ever sees the
/// travellers listed under their own id. The places and request mocks ask
/// this service on every caretaker call, so [removeLink] takes effect at
/// once.
class MockLinkedTravellerService implements LinkedTravellerService {
  MockLinkedTravellerService({
    Map<String, List<LinkedTraveller>> links = const {},
  }) : _links = {for (final e in links.entries) e.key: List.of(e.value)};

  final Map<String, List<LinkedTraveller>> _links;

  @override
  Future<List<LinkedTraveller>> linkedTravellers(String caretakerId) async =>
      List.unmodifiable(_links[caretakerId] ?? const <LinkedTraveller>[]);

  /// Ends a link (tests now; unlinking itself is designed in 3F).
  void removeLink(String caretakerId, String travellerId) =>
      _links[caretakerId]?.removeWhere((t) => t.id == travellerId);
}
