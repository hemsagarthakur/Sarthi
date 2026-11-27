/// The latest known state of a traveller's journey, as reported by the
/// journey screens (3G) and the backend. It is a snapshot, not a live feed:
/// [updatedAt] says when it was true, and screens must not present an old
/// snapshot as current.
class JourneySnapshot {
  const JourneySnapshot({
    required this.id,
    required this.fromName,
    required this.toName,
    required this.steps,
    required this.currentStep,
    required this.updatedAt,
  });

  final String id;
  final String fromName;
  final String toName;

  /// The journey's instructions in order, as the traveller sees them.
  final List<String> steps;

  /// Index into [steps] of the step the traveller is on.
  final int currentStep;
  final DateTime updatedAt;

  /// After this long without an update, the snapshot may be out of date.
  static const staleAfter = Duration(minutes: 10);

  bool isStale(DateTime now) => now.difference(updatedAt) > staleAfter;
}

/// Where one step stands, shown in words and with an icon, never by colour
/// alone.
enum JourneyStepState { done, now, next, later }

JourneyStepState stepState(int index, int current) {
  if (index < current) return JourneyStepState.done;
  if (index == current) return JourneyStepState.now;
  if (index == current + 1) return JourneyStepState.next;
  return JourneyStepState.later;
}
