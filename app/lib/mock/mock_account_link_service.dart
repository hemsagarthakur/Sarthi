import 'dart:math';

import '../models/account_link.dart';
import '../models/linked_caretaker.dart';
import '../models/linked_traveller.dart';
import '../models/signed_in_account.dart';
import '../models/user_role.dart';
import '../services/account_link_service.dart';

/// TEMPORARY in-memory account links for this app session only (FD8, 3F).
///
/// The one link store: traveller profiles, caretaker dashboards and the
/// places, request, trip, journey and alert mocks all read it. It is empty
/// by default. Accounts registered in this running app can make a code,
/// request a link and approve it (by signing in as each in turn); nothing
/// leaves the phone, so [isLocalOnly] is true. Codes are random, last
/// [LinkCode.lifetime], and work once. Only active links count as linked.
class MockAccountLinkService implements AccountLinkService {
  MockAccountLinkService({
    List<AccountLink> links = const [],
    DateTime Function()? clock,
    Random? random,
  }) : _links = List.of(links),
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  /// Test fixtures: active links listed by caretaker id.
  factory MockAccountLinkService.byCaretaker(
    Map<String, List<LinkedTraveller>> links, {
    Map<String, String> caretakerNames = const {},
    DateTime Function()? clock,
  }) => MockAccountLinkService(
    clock: clock,
    links: [
      for (final MapEntry(key: caretakerId, value: travellers) in links.entries)
        for (final traveller in travellers)
          AccountLink(
            id: 'fixture-$caretakerId-${traveller.id}',
            travellerId: traveller.id,
            travellerName: traveller.name,
            caretakerId: caretakerId,
            caretakerName: caretakerNames[caretakerId] ?? caretakerId,
            status: LinkStatus.active,
          ),
    ],
  );

  /// Test fixtures: active links listed by traveller id.
  factory MockAccountLinkService.byTraveller(
    Map<String, List<LinkedCaretaker>> links, {
    Map<String, String> travellerNames = const {},
  }) => MockAccountLinkService(
    links: [
      for (final MapEntry(key: travellerId, value: caretakers) in links.entries)
        for (final caretaker in caretakers)
          AccountLink(
            id: 'fixture-${caretaker.id}-$travellerId',
            travellerId: travellerId,
            travellerName: travellerNames[travellerId] ?? travellerId,
            caretakerId: caretaker.id,
            caretakerName: caretaker.name,
            status: LinkStatus.active,
          ),
    ],
  );

  final List<AccountLink> _links;
  final DateTime Function() _clock;
  final Random _random;

  /// Unused codes by their digits; used codes are remembered so they can
  /// be reported as used rather than unknown.
  final Map<String, LinkCode> _codes = {};
  final Set<String> _usedCodes = {};
  int _nextId = 1;

  @override
  bool get isLocalOnly => true;

  Iterable<AccountLink> _active() =>
      _links.where((l) => l.status == LinkStatus.active);

  AccountLink? _between(String caretakerId, String travellerId) {
    for (final link in _links) {
      if (link.caretakerId == caretakerId &&
          link.travellerId == travellerId &&
          link.status != LinkStatus.declined) {
        return link;
      }
    }
    return null;
  }

  // --- Read-only interfaces used across the app (active links only). ---

  @override
  Future<List<LinkedTraveller>> linkedTravellers(String caretakerId) async =>
      List.unmodifiable([
        for (final link in _active())
          if (link.caretakerId == caretakerId)
            LinkedTraveller(id: link.travellerId, name: link.travellerName),
      ]);

  @override
  Future<List<LinkedCaretaker>> linkedCaretakers(String travellerId) async =>
      List.unmodifiable([
        for (final link in _active())
          if (link.travellerId == travellerId)
            LinkedCaretaker(id: link.caretakerId, name: link.caretakerName),
      ]);

  // --- Linking workflow. ---

  String _newDigits() {
    while (true) {
      final digits = (_random.nextInt(900000) + 100000).toString();
      if (!_codes.containsKey(digits) && !_usedCodes.contains(digits)) {
        return digits;
      }
    }
  }

  @override
  Future<LinkCodeResult> createCode(SignedInAccount traveller) async {
    if (traveller.role != UserRole.traveller) {
      return const LinkCodeNotAllowed();
    }
    // One code at a time: a new code replaces the old unused one.
    _codes.removeWhere((_, c) => c.travellerId == traveller.id);
    final digits = _newDigits();
    final code = LinkCode(
      code: 'SAR-$digits',
      travellerId: traveller.id,
      expiresAt: _clock().add(LinkCode.lifetime),
    );
    _codes[digits] = code;
    _names[traveller.id] = traveller.name;
    return LinkCodeCreated(code);
  }

  /// Names the travellers gave when they made a code.
  final Map<String, String> _names = {};

  @override
  Future<LinkCode?> currentCode(String travellerId) async {
    for (final code in _codes.values) {
      if (code.travellerId == travellerId) return code;
    }
    return null;
  }

  @override
  Future<LinkRequestResult> requestLink({
    required SignedInAccount caretaker,
    required String code,
  }) async {
    if (caretaker.role != UserRole.caretaker) {
      return const LinkRequestNotAllowed();
    }
    final digits = LinkCode.normalize(code);
    if (_usedCodes.contains(digits)) return const LinkCodeAlreadyUsed();
    final found = _codes[digits];
    if (found == null) return const LinkCodeInvalid();
    if (found.isExpired(_clock())) return const LinkCodeExpired();
    if (found.travellerId == caretaker.id) {
      return const LinkRequestNotAllowed();
    }
    final travellerName = _names[found.travellerId] ?? '';
    final existing = _between(caretaker.id, found.travellerId);
    if (existing?.status == LinkStatus.active) {
      return LinkAlreadyActive(existing!.travellerName);
    }
    if (existing?.status == LinkStatus.pending) {
      return LinkAlreadyPending(existing!.travellerName);
    }

    // The code is spent; the new request gives no access until approved.
    _codes.remove(digits);
    _usedCodes.add(digits);
    _links.removeWhere(
      (l) =>
          l.caretakerId == caretaker.id &&
          l.travellerId == found.travellerId &&
          l.status == LinkStatus.declined,
    );
    final link = AccountLink(
      id: 'link-${_nextId++}',
      travellerId: found.travellerId,
      travellerName: travellerName,
      caretakerId: caretaker.id,
      caretakerName: caretaker.name,
      status: LinkStatus.pending,
    );
    _links.add(link);
    return LinkRequestSent(link);
  }

  @override
  Future<List<AccountLink>> pendingForTraveller(String travellerId) async =>
      List.unmodifiable(
        _links.where(
          (l) => l.travellerId == travellerId && l.status == LinkStatus.pending,
        ),
      );

  @override
  Future<List<AccountLink>> requestsFromCaretaker(String caretakerId) async =>
      List.unmodifiable(
        _links.where(
          (l) => l.caretakerId == caretakerId && l.status != LinkStatus.active,
        ),
      );

  Future<LinkDecisionResult> _decide(
    SignedInAccount traveller,
    String linkId,
    LinkStatus status,
  ) async {
    if (traveller.role != UserRole.traveller) {
      return const LinkDecisionNotPending();
    }
    final index = _links.indexWhere(
      (l) =>
          l.id == linkId &&
          l.travellerId == traveller.id &&
          l.status == LinkStatus.pending,
    );
    if (index < 0) return const LinkDecisionNotPending();
    final decided = _links[index].withStatus(status);
    _links[index] = decided;
    return status == LinkStatus.active
        ? LinkApproved(decided)
        : LinkDeclined(decided);
  }

  @override
  Future<LinkDecisionResult> approve({
    required SignedInAccount traveller,
    required String linkId,
  }) => _decide(traveller, linkId, LinkStatus.active);

  @override
  Future<LinkDecisionResult> decline({
    required SignedInAccount traveller,
    required String linkId,
  }) => _decide(traveller, linkId, LinkStatus.declined);

  @override
  Future<UnlinkResult> unlink({
    required SignedInAccount account,
    required String otherId,
  }) async {
    final index = _links.indexWhere(
      (l) =>
          l.status == LinkStatus.active &&
          switch (account.role) {
            UserRole.traveller =>
              l.travellerId == account.id && l.caretakerId == otherId,
            UserRole.caretaker =>
              l.caretakerId == account.id && l.travellerId == otherId,
          },
    );
    if (index < 0) return const UnlinkNotLinked();
    return Unlinked(_links.removeAt(index));
  }

  /// Ends a link without either account acting, so tests can check that
  /// access stops even while a screen is open.
  void removeLink(String caretakerId, String travellerId) => _links.removeWhere(
    (l) => l.caretakerId == caretakerId && l.travellerId == travellerId,
  );
}
