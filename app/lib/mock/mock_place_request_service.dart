import '../services/linked_traveller_service.dart';
import '../services/place_request_service.dart';

/// TEMPORARY in-memory place requests for UI development only (FD8).
///
/// No caretaker is linked by default, because linking arrives in 3F; the
/// app therefore shows "No caretaker linked" on a device. Tests pass
/// [linkedCaretakers] (traveller id → caretaker name) for the traveller
/// side and [links] for the caretaker side (3F will serve both from one
/// link source). A sent request is kept in memory for this session as open
/// until a linked caretaker answers it; nothing is delivered to a person or
/// a server.
class MockPlaceRequestService implements PlaceRequestService {
  MockPlaceRequestService({
    Map<String, String> linkedCaretakers = const {},
    this.links,
  }) : _linked = Map.of(linkedCaretakers);

  final Map<String, String> _linked;

  /// Caretaker → traveller links, asked on every caretaker call.
  final LinkedTravellerService? links;

  /// Open requests by traveller id, in the order they were sent.
  final Map<String, IncomingPlaceRequest> _open = {};
  int _nextId = 1;

  @override
  Future<PlaceRequestStatus> status(String travellerId) async {
    final name = _linked[travellerId];
    if (name == null) return const NoCaretakerLinked();
    return _open.containsKey(travellerId)
        ? RequestPending(name)
        : ReadyToRequest(name);
  }

  @override
  Future<PlaceRequestResult> sendRequest(String travellerId) async {
    final name = _linked[travellerId];
    if (name == null) return const PlaceRequestNoCaretaker();
    if (_open.containsKey(travellerId)) return PlaceRequestAlreadyPending(name);
    _open[travellerId] = IncomingPlaceRequest(
      id: 'request-${_nextId++}',
      travellerId: travellerId,
    );
    return PlaceRequestSent(name);
  }

  Future<Set<String>> _linkedIds(String caretakerId) async {
    final links = this.links;
    if (links == null) return const {};
    return {for (final t in await links.linkedTravellers(caretakerId)) t.id};
  }

  @override
  Future<List<IncomingPlaceRequest>> incomingRequests(
    String caretakerId,
  ) async {
    final linked = await _linkedIds(caretakerId);
    return List.unmodifiable(
      _open.values.where((r) => linked.contains(r.travellerId)),
    );
  }

  @override
  Future<PlaceRequestResolution> resolveRequest({
    required String caretakerId,
    required String requestId,
    required PlaceRequestOutcome outcome,
  }) async {
    final Set<String> linked;
    try {
      linked = await _linkedIds(caretakerId);
    } on Exception {
      return const PlaceRequestResolutionUnavailable();
    }
    IncomingPlaceRequest? request;
    for (final open in _open.values) {
      if (open.id == requestId) request = open;
    }
    if (request == null) return const PlaceRequestNotOpen();
    if (!linked.contains(request.travellerId)) {
      return const PlaceRequestDenied();
    }
    _open.remove(request.travellerId);
    return const PlaceRequestResolved();
  }
}
