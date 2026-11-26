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

/// A traveller asking their linked caretaker to add a new place (N02/N03).
/// The caretaker's side (3E) and linking (3F) build on the same backend
/// data; no endpoints are assumed here.
abstract interface class PlaceRequestService {
  Future<PlaceRequestStatus> status(String travellerId);

  Future<PlaceRequestResult> sendRequest(String travellerId);
}
