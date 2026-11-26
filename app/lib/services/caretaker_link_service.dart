import '../models/linked_caretaker.dart';

/// Thrown when linked caretakers cannot be loaded.
class LinksUnavailableException implements Exception {
  const LinksUnavailableException();
}

/// Caretakers linked to one traveller. 3F adds linking and consent on top
/// of this; no endpoints are assumed here.
abstract interface class CaretakerLinkService {
  Future<List<LinkedCaretaker>> linkedCaretakers(String travellerId);
}
