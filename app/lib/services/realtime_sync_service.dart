import 'dart:async';

import 'package:socket_io_client/socket_io_client.dart' as io;

import '../config/app_config.dart';
import 'api_client.dart';

abstract interface class RealtimeSyncService {
  Stream<String> get destinationChanges;
  Stream<String> get journeyChanges;

  Future<void> watchDestinations(String travellerId);
  Future<void> stopWatchingDestinations(String travellerId);
  Future<void> watchJourney(String travellerId);
  Future<void> stopWatchingJourney(String travellerId);
  Future<void> reset();
}

class LocalRealtimeSyncService implements RealtimeSyncService {
  const LocalRealtimeSyncService();

  @override
  Stream<String> get destinationChanges => const Stream.empty();
  @override
  Stream<String> get journeyChanges => const Stream.empty();
  @override
  Future<void> watchDestinations(String travellerId) async {}
  @override
  Future<void> stopWatchingDestinations(String travellerId) async {}
  @override
  Future<void> watchJourney(String travellerId) async {}
  @override
  Future<void> stopWatchingJourney(String travellerId) async {}
  @override
  Future<void> reset() async {}
}

class ApiRealtimeSyncService implements RealtimeSyncService {
  ApiRealtimeSyncService(this._client, this._config);

  final ApiClient _client;
  final AppConfig _config;
  final _destinationChanges = StreamController<String>.broadcast();
  final _journeyChanges = StreamController<String>.broadcast();
  final _destinationTravellers = <String>{};
  final _journeyTravellers = <String>{};
  io.Socket? _socket;

  @override
  Stream<String> get destinationChanges => _destinationChanges.stream;
  @override
  Stream<String> get journeyChanges => _journeyChanges.stream;

  Future<io.Socket> _connectedSocket() async {
    final existing = _socket;
    if (existing != null) return existing;
    final token = await _client.session?.accessTokenForRequest();
    if (token == null) throw StateError('No authenticated session');
    final socket = io.io(
      _config.apiBaseUrl,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .disableAutoConnect()
          .enableReconnection()
          .setReconnectionAttempts(20)
          .setReconnectionDelay(1000)
          .build(),
    );
    socket.onConnect((_) {
      for (final travellerId in _destinationTravellers) {
        _subscribe(socket, 'destinations', travellerId, _destinationChanges);
      }
      for (final travellerId in _journeyTravellers) {
        _subscribe(socket, 'journey', travellerId, _journeyChanges);
      }
    });
    socket.on('destinations:changed', (value) {
      final travellerId = _travellerId(value);
      if (travellerId != null) _destinationChanges.add(travellerId);
    });
    socket.on('journey:changed', (value) {
      final travellerId = _travellerId(value);
      if (travellerId != null) _journeyChanges.add(travellerId);
    });
    socket.on('destinations:revoked', (value) {
      final travellerId = _travellerId(value);
      if (travellerId != null) _destinationTravellers.remove(travellerId);
    });
    socket.on('journey:revoked', (value) {
      final travellerId = _travellerId(value);
      if (travellerId != null) _journeyTravellers.remove(travellerId);
    });
    socket.on('session:expired', (_) => unawaited(_refreshSocket(socket)));
    _socket = socket..connect();
    return socket;
  }

  String? _travellerId(Object? value) =>
      value is Map && value['travellerId'] is String
      ? value['travellerId'] as String
      : null;

  void _subscribe(
    io.Socket socket,
    String channel,
    String travellerId,
    StreamController<String> refreshes,
  ) {
    socket.emitWithAck(
      '$channel:subscribe',
      {'travellerId': travellerId},
      ack: (value) {
        if (value is Map && value['success'] == true) {
          // REST remains authoritative. Refresh after every initial or
          // reconnected subscription so missed changes are reconciled.
          refreshes.add(travellerId);
        }
      },
    );
  }

  Future<void> _refreshSocket(io.Socket expired) async {
    if (!identical(_socket, expired)) return;
    expired.dispose();
    _socket = null;
    try {
      await _connectedSocket();
    } catch (_) {}
  }

  @override
  Future<void> watchDestinations(String travellerId) async {
    if (!_destinationTravellers.add(travellerId)) return;
    try {
      final socket = await _connectedSocket();
      if (socket.connected) {
        _subscribe(socket, 'destinations', travellerId, _destinationChanges);
      }
    } catch (_) {}
  }

  @override
  Future<void> stopWatchingDestinations(String travellerId) async {
    _destinationTravellers.remove(travellerId);
  }

  @override
  Future<void> watchJourney(String travellerId) async {
    if (!_journeyTravellers.add(travellerId)) return;
    try {
      final socket = await _connectedSocket();
      if (socket.connected) {
        _subscribe(socket, 'journey', travellerId, _journeyChanges);
      }
    } catch (_) {}
  }

  @override
  Future<void> stopWatchingJourney(String travellerId) async {
    _journeyTravellers.remove(travellerId);
  }

  @override
  Future<void> reset() async {
    _destinationTravellers.clear();
    _journeyTravellers.clear();
    _socket?.dispose();
    _socket = null;
  }

  void dispose() {
    reset();
    _destinationChanges.close();
    _journeyChanges.close();
  }
}
