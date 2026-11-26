/// Where a traveller stands with asking their caretaker for a new place.
sealed class PlaceRequestStatus {
  const PlaceRequestStatus();
}

/// No caretaker is linked, so there is nobody to ask (linking is 3F).
final class NoCaretakerLinked extends PlaceRequestStatus {
  const NoCaretakerLinked();
}

final class ReadyToRequest extends PlaceRequestStatus {
  const ReadyToRequest(this.caretakerName);

  final String caretakerName;
}

/// A request was already sent and the caretaker has not acted on it yet.
final class RequestPending extends PlaceRequestStatus {
  const RequestPending(this.caretakerName);

  final String caretakerName;
}

sealed class PlaceRequestResult {
  const PlaceRequestResult();
}

/// The service confirms it has the request for [caretakerName].
final class PlaceRequestSent extends PlaceRequestResult {
  const PlaceRequestSent(this.caretakerName);

  final String caretakerName;
}

final class PlaceRequestAlreadyPending extends PlaceRequestResult {
  const PlaceRequestAlreadyPending(this.caretakerName);

  final String caretakerName;
}

final class PlaceRequestNoCaretaker extends PlaceRequestResult {
  const PlaceRequestNoCaretaker();
}

final class PlaceRequestUnavailable extends PlaceRequestResult {
  const PlaceRequestUnavailable();
}

/// Thrown when a caretaker's incoming requests cannot be loaded.
class PlaceRequestsUnavailableException implements Exception {
  const PlaceRequestsUnavailableException();
}

/// An open request from a linked traveller to add a new place. The
/// traveller only asks; they do not say which place.
class IncomingPlaceRequest {
  const IncomingPlaceRequest({required this.id, required this.travellerId});

  final String id;
  final String travellerId;
}

/// How the caretaker answered: they added a place, or closed the request.
enum PlaceRequestOutcome { placeAdded, closed }

sealed class PlaceRequestResolution {
  const PlaceRequestResolution();
}

/// The request is closed; the traveller can ask again.
final class PlaceRequestResolved extends PlaceRequestResolution {
  const PlaceRequestResolved();
}

/// The request was already answered or no longer exists.
final class PlaceRequestNotOpen extends PlaceRequestResolution {
  const PlaceRequestNotOpen();
}

/// The traveller is not linked to this caretaker; nothing changed.
final class PlaceRequestDenied extends PlaceRequestResolution {
  const PlaceRequestDenied();
}

final class PlaceRequestResolutionUnavailable extends PlaceRequestResolution {
  const PlaceRequestResolutionUnavailable();
}

/// A traveller asking their linked caretaker to add a new place (N02/N03),
/// and the caretaker answering it (3E.2). Caretaker calls name the
/// caretaker so the link is checked on every call. No endpoints are
/// assumed here.
abstract interface class PlaceRequestService {
  Future<PlaceRequestStatus> status(String travellerId);

  Future<PlaceRequestResult> sendRequest(String travellerId);

  /// Open requests from travellers linked to [caretakerId] only.
  Future<List<IncomingPlaceRequest>> incomingRequests(String caretakerId);

  Future<PlaceRequestResolution> resolveRequest({
    required String caretakerId,
    required String requestId,
    required PlaceRequestOutcome outcome,
  });
}
