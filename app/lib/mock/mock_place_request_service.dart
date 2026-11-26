import '../services/place_request_service.dart';

/// TEMPORARY in-memory place requests for UI development only (FD8).
///
/// No caretaker is linked by default, because linking arrives in 3F; the
/// app therefore shows "No caretaker linked" on a device. Tests pass
/// [linkedCaretakers] (traveller id → caretaker name). A sent request is
/// kept in memory for this session as pending; nothing is delivered to a
/// person or a server.
class MockPlaceRequestService implements PlaceRequestService {
  MockPlaceRequestService({Map<String, String> linkedCaretakers = const {}})
    : _linked = Map.of(linkedCaretakers);

  final Map<String, String> _linked;
  final Set<String> _pending = {};

  @override
  Future<PlaceRequestStatus> status(String travellerId) async {
    final name = _linked[travellerId];
    if (name == null) return const NoCaretakerLinked();
    return _pending.contains(travellerId)
        ? RequestPending(name)
        : ReadyToRequest(name);
  }

  @override
  Future<PlaceRequestResult> sendRequest(String travellerId) async {
    final name = _linked[travellerId];
    if (name == null) return const PlaceRequestNoCaretaker();
    if (!_pending.add(travellerId)) return PlaceRequestAlreadyPending(name);
    return PlaceRequestSent(name);
  }
}
