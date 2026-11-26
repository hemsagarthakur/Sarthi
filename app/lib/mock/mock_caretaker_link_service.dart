import '../models/linked_caretaker.dart';
import '../services/caretaker_link_service.dart';

/// TEMPORARY in-memory caretaker links, per traveller id (FD8).
///
/// Empty by default: no caretaker can be linked until 3F, and none is
/// invented. Tests pass [links]. (The place-request mock keeps its own
/// linked names for now; 3F will serve both from one link source.)
class MockCaretakerLinkService implements CaretakerLinkService {
  MockCaretakerLinkService({
    Map<String, List<LinkedCaretaker>> links = const {},
  }) : _links = {for (final e in links.entries) e.key: List.of(e.value)};

  final Map<String, List<LinkedCaretaker>> _links;

  @override
  Future<List<LinkedCaretaker>> linkedCaretakers(String travellerId) async =>
      List.unmodifiable(_links[travellerId] ?? const <LinkedCaretaker>[]);
}
