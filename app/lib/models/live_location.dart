class LiveLocation {
  const LiveLocation({
    required this.journeyId,
    required this.latitude,
    required this.longitude,
    required this.accuracyMetres,
    required this.observedAt,
    required this.receivedAt,
  });
  final String journeyId;
  final double latitude;
  final double longitude;
  final double accuracyMetres;
  final DateTime observedAt;
  final DateTime receivedAt;
  static const staleAfter = Duration(seconds: 30);
  bool isStale(DateTime now) => now.difference(receivedAt) > staleAfter;
}
