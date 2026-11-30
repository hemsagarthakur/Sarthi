import 'dart:async';

import 'package:sarthi/services/realtime_sync_service.dart';

class FakeRealtimeSyncService implements RealtimeSyncService {
  final _destinations = StreamController<String>.broadcast();
  final _journeys = StreamController<String>.broadcast();
  final watchedDestinations = <String>{};
  final watchedJourneys = <String>{};

  @override
  Stream<String> get destinationChanges => _destinations.stream;
  @override
  Stream<String> get journeyChanges => _journeys.stream;

  void destinationChanged(String travellerId) => _destinations.add(travellerId);
  void journeyChanged(String travellerId) => _journeys.add(travellerId);

  @override
  Future<void> watchDestinations(String travellerId) async {
    watchedDestinations.add(travellerId);
  }

  @override
  Future<void> stopWatchingDestinations(String travellerId) async {
    watchedDestinations.remove(travellerId);
  }

  @override
  Future<void> watchJourney(String travellerId) async {
    watchedJourneys.add(travellerId);
  }

  @override
  Future<void> stopWatchingJourney(String travellerId) async {
    watchedJourneys.remove(travellerId);
  }

  @override
  Future<void> reset() async {
    watchedDestinations.clear();
    watchedJourneys.clear();
  }

  Future<void> close() async {
    await _destinations.close();
    await _journeys.close();
  }
}
