/// Allowed proximity alert intervals (in minutes) for Bus Near Stop.
const List<int> kNearStopIntervalOptions = [5, 10, 15, 20, 30];

/// Notification preferences configured independently for each child.
class ChildNotificationPreferences {
  const ChildNotificationPreferences({
    required this.childId,
    this.busStarted = true,
    this.busNearStop = true,
    this.nearStopMinutes = 10,
    this.studentPicked = true,
    this.studentDropped = true,
    this.studentAbsent = true,
  });

  final String childId;
  final bool busStarted;
  final bool busNearStop;
  final int nearStopMinutes;
  final bool studentPicked;
  final bool studentDropped;
  final bool studentAbsent;

  ChildNotificationPreferences copyWith({
    String? childId,
    bool? busStarted,
    bool? busNearStop,
    int? nearStopMinutes,
    bool? studentPicked,
    bool? studentDropped,
    bool? studentAbsent,
  }) {
    return ChildNotificationPreferences(
      childId: childId ?? this.childId,
      busStarted: busStarted ?? this.busStarted,
      busNearStop: busNearStop ?? this.busNearStop,
      nearStopMinutes: nearStopMinutes ?? this.nearStopMinutes,
      studentPicked: studentPicked ?? this.studentPicked,
      studentDropped: studentDropped ?? this.studentDropped,
      studentAbsent: studentAbsent ?? this.studentAbsent,
    );
  }
}
