import '../dummy_data/parent_dummy_data.dart';
import '../models/attendance_record.dart';

/// Contract for querying per-child trip attendance logs.
abstract class AttendanceRepository {
  Future<List<AttendanceRecord>> fetchAllAttendance();
  Future<List<AttendanceRecord>> fetchAttendanceForChild(String childId);
}

/// Phase 1 local dummy implementation.
class DummyAttendanceRepository implements AttendanceRepository {
  @override
  Future<List<AttendanceRecord>> fetchAllAttendance() async {
    return List<AttendanceRecord>.from(ParentDummyData.initialAttendance);
  }

  @override
  Future<List<AttendanceRecord>> fetchAttendanceForChild(String childId) async {
    return ParentDummyData.initialAttendance
        .where((record) => record.childId == childId)
        .toList();
  }
}
