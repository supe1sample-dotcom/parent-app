/// Trip direction for a school bus assignment.
enum TripType {
  pickup('Pickup'),
  drop('Drop');

  const TripType(this.label);
  final String label;
}

/// Live operational state of the assigned school bus.
enum BusRunningStatus {
  running('Bus Running'),
  notRunning('Bus Not Running');

  const BusRunningStatus(this.label);
  final String label;

  bool get isRunning => this == BusRunningStatus.running;
}

/// Student's current trip attendance state.
enum StudentAttendanceStatus {
  picked('Picked'),
  dropped('Dropped'),
  absent('Absent');

  const StudentAttendanceStatus(this.label);
  final String label;
}

/// Represents one child linked to the parent's account and their active bus card.
class ChildStudent {
  const ChildStudent({
    required this.id,
    required this.name,
    required this.gradeSection,
    required this.avatarInitials,
    required this.busNumber,
    required this.vehicleNumber,
    required this.driverName,
    required this.conductorName,
    required this.driverPhone,
    required this.conductorPhone,
    required this.tripType,
    required this.busStatus,
    required this.etaMinutes,
    required this.selectedStopId,
    required this.studentStatus,
    this.statusTime,
    this.isTrackingAvailable = true,
  });

  final String id;
  final String name;
  final String gradeSection;
  final String avatarInitials;
  final String busNumber;
  final String vehicleNumber;
  final String driverName;
  final String conductorName;
  final String driverPhone;
  final String conductorPhone;
  final TripType tripType;
  final BusRunningStatus busStatus;

  /// Null when the bus is not running.
  final int? etaMinutes;

  /// Child-specific selected stop ID. Null represents the "No selected stop" state.
  final String? selectedStopId;

  final StudentAttendanceStatus studentStatus;
  final String? statusTime;
  final bool isTrackingAvailable;

  bool get isApproaching =>
      busStatus.isRunning && etaMinutes != null && etaMinutes! <= 5;

  ChildStudent copyWith({
    String? id,
    String? name,
    String? gradeSection,
    String? avatarInitials,
    String? busNumber,
    String? vehicleNumber,
    String? driverName,
    String? conductorName,
    String? driverPhone,
    String? conductorPhone,
    TripType? tripType,
    BusRunningStatus? busStatus,
    int? etaMinutes,
    bool clearEta = false,
    String? selectedStopId,
    bool clearSelectedStop = false,
    StudentAttendanceStatus? studentStatus,
    String? statusTime,
    bool? isTrackingAvailable,
  }) {
    return ChildStudent(
      id: id ?? this.id,
      name: name ?? this.name,
      gradeSection: gradeSection ?? this.gradeSection,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      busNumber: busNumber ?? this.busNumber,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      conductorName: conductorName ?? this.conductorName,
      driverPhone: driverPhone ?? this.driverPhone,
      conductorPhone: conductorPhone ?? this.conductorPhone,
      tripType: tripType ?? this.tripType,
      busStatus: busStatus ?? this.busStatus,
      etaMinutes: clearEta ? null : (etaMinutes ?? this.etaMinutes),
      selectedStopId:
          clearSelectedStop ? null : (selectedStopId ?? this.selectedStopId),
      studentStatus: studentStatus ?? this.studentStatus,
      statusTime: statusTime ?? this.statusTime,
      isTrackingAvailable: isTrackingAvailable ?? this.isTrackingAvailable,
    );
  }
}
