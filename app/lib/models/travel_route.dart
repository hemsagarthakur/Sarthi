import 'saved_place.dart';

/// The kinds of route J01 offers (Figma: Easiest, Fastest, Less walking).
enum RouteKind { easiest, fastest, lessWalking }

/// What one journey step asks the traveller to do. The order of a complete
/// route is: walk to a stop, board, get off (repeated for each bus), then
/// walk to the destination. A walking-only route is just the last step.
enum StepKind { walkToStop, board, getOff, walkToDestination }

/// One instruction of a route, in the words the traveller will see. The
/// text comes from route data (verified routes later); the app never makes
/// up directions.
class JourneyStep {
  const JourneyStep({required this.kind, required this.instruction});

  final StepKind kind;
  final String instruction;
}

/// Why a route cannot be started.
enum RouteIssue {
  /// No steps at all.
  noSteps,

  /// A step has no instruction.
  emptyInstruction,

  /// A bus is boarded but never left, or left without boarding.
  unmatchedBus,

  /// The last step does not reach the destination (Figma's alternative
  /// routes stop before the final walk; conflict C5).
  doesNotArrive,
}

/// One way to reach a saved place. Summary figures are optional: screens
/// show a figure only when the route data supplies it.
class TravelRoute {
  const TravelRoute({
    required this.id,
    required this.placeId,
    required this.kind,
    required this.steps,
    this.durationMinutes,
    this.busCount,
    this.transferCount,
    this.walkMinutes,
    this.isPractice = false,
  });

  final String id;
  final String placeId;
  final RouteKind kind;
  final List<JourneyStep> steps;
  final int? durationMinutes;
  final int? busCount;
  final int? transferCount;
  final int? walkMinutes;

  /// Practice data, not real directions; screens say so.
  final bool isPractice;

  /// Problems that stop this route from being started, in order.
  List<RouteIssue> get issues {
    if (steps.isEmpty) return const [RouteIssue.noSteps];
    final found = <RouteIssue>[];
    if (steps.any((s) => s.instruction.trim().isEmpty)) {
      found.add(RouteIssue.emptyInstruction);
    }
    var onBus = false;
    var busOk = true;
    for (final step in steps) {
      switch (step.kind) {
        case StepKind.board:
          if (onBus) busOk = false;
          onBus = true;
        case StepKind.getOff:
          if (!onBus) busOk = false;
          onBus = false;
        case StepKind.walkToStop:
        case StepKind.walkToDestination:
          if (onBus) busOk = false;
      }
    }
    if (!busOk || onBus) found.add(RouteIssue.unmatchedBus);
    if (steps.last.kind != StepKind.walkToDestination) {
      found.add(RouteIssue.doesNotArrive);
    }
    return found;
  }

  /// Only a complete route can be started.
  bool get isComplete => issues.isEmpty;
}

/// What 3G.2's journey screens start from: the destination and the chosen,
/// complete route.
class JourneyPlan {
  const JourneyPlan({required this.place, required this.route});

  final SavedPlace place;
  final TravelRoute route;
}
