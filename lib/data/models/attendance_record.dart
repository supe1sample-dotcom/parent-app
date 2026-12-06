import 'child_student.dart';

/// Selectable calendar month option for the Attendance History filter.
class AttendanceMonthOption {
  const AttendanceMonthOption({
    required this.key,
    required this.label,
  });

  final String key;
  final String label;
}

/// Represents a single trip-level attendance log entry.
///
/// Morning Pickup and afternoon Drop trips on the same date are stored as
/// separate records so parents see exact trip status and timestamp.
class AttendanceRecord {
  const AttendanceRecord({
    required this.id,
    required this.childId,
    required this.monthKey,
    required this.dateLabel,
    required this.tripType,
    required this.status,
    required this.timeLabel,
  });

  final String id;
  final String childId;
  final String monthKey;
  final String dateLabel;
  final TripType tripType;
  final StudentAttendanceStatus status;
  final String timeLabel;
}
