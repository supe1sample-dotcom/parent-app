import '../models/app_notification.dart';
import '../models/attendance_record.dart';
import '../models/bus_stop.dart';
import '../models/child_student.dart';
import '../models/notification_preferences.dart';
import '../models/parent_profile.dart';

/// Realistic Phase 1 dummy dataset for the School Bus Tracking System Parent App.
///
/// Kept isolated from UI widgets so Phase 2 API repositories can replace it
/// without touching screen components.
class ParentDummyData {
  const ParentDummyData._();

  static const ParentProfile initialParent = ParentProfile(
    id: 'parent_01',
    name: 'Priya Sharma',
    email: 'priya.sharma@example.com',
    phone: '+91 98260 44120',
    initials: 'PS',
  );

  static const List<BusStop> nearbyStops = [
    BusStop(
      id: 'stop_city_garden',
      name: 'City Garden',
      landmark: 'Opposite North Gate',
      distanceLabel: '240 m away',
      mapX: 0.72,
      mapY: 0.34,
    ),
    BusStop(
      id: 'stop_main_market',
      name: 'Main Market',
      landmark: 'Clock Tower Square',
      distanceLabel: '420 m away',
      mapX: 0.30,
      mapY: 0.28,
    ),
    BusStop(
      id: 'stop_railway_station',
      name: 'Railway Station',
      landmark: 'East Exit Plaza',
      distanceLabel: '680 m away',
      mapX: 0.22,
      mapY: 0.68,
    ),
    BusStop(
      id: 'stop_central_park',
      name: 'Central Park',
      landmark: 'Fountain Circle',
      distanceLabel: '310 m away',
      mapX: 0.64,
      mapY: 0.64,
    ),
    BusStop(
      id: 'stop_bus_stand',
      name: 'Bus Stand',
      landmark: 'Platform 2 Bay',
      distanceLabel: '550 m away',
      mapX: 0.48,
      mapY: 0.48,
    ),
    BusStop(
      id: 'stop_green_avenue',
      name: 'Green Avenue',
      landmark: 'Sector 4 Crossing',
      distanceLabel: '190 m away',
      mapX: 0.80,
      mapY: 0.76,
    ),
  ];

  /// Three preloaded children covering Picked, Dropped, and Absent states,
  /// each with an independent selected stop.
  static const List<ChildStudent> initialChildren = [
    ChildStudent(
      id: 'child_rahul',
      name: 'Rahul Sharma',
      gradeSection: 'Grade 6 · Section B',
      avatarInitials: 'RS',
      busNumber: 'BUS-04',
      vehicleNumber: 'CG07 AB 1234',
      driverName: 'Rajesh Verma',
      conductorName: 'Suresh Kumar',
      driverPhone: '+91 98261 11004',
      conductorPhone: '+91 98261 11044',
      tripType: TripType.pickup,
      busStatus: BusRunningStatus.running,
      etaMinutes: 8,
      selectedStopId: 'stop_city_garden',
      studentStatus: StudentAttendanceStatus.picked,
      statusTime: '06:45 AM',
    ),
    ChildStudent(
      id: 'child_ananya',
      name: 'Ananya Sharma',
      gradeSection: 'Grade 3 · Section A',
      avatarInitials: 'AS',
      busNumber: 'BUS-02',
      vehicleNumber: 'CG07 CD 5678',
      driverName: 'Suresh Patel',
      conductorName: 'Ramesh Nair',
      driverPhone: '+91 98261 22002',
      conductorPhone: '+91 98261 22022',
      tripType: TripType.drop,
      busStatus: BusRunningStatus.running,
      etaMinutes: 4,
      selectedStopId: 'stop_central_park',
      studentStatus: StudentAttendanceStatus.dropped,
      statusTime: '02:10 PM',
    ),
    ChildStudent(
      id: 'child_kabir',
      name: 'Kabir Sharma',
      gradeSection: 'Grade 1 · Section C',
      avatarInitials: 'KS',
      busNumber: 'BUS-07',
      vehicleNumber: 'CG07 EF 9012',
      driverName: 'Mahesh Yadav',
      conductorName: 'Vikram Singh',
      driverPhone: '+91 98261 77007',
      conductorPhone: '+91 98261 77077',
      tripType: TripType.pickup,
      busStatus: BusRunningStatus.notRunning,
      etaMinutes: null,
      selectedStopId: 'stop_green_avenue',
      studentStatus: StudentAttendanceStatus.absent,
      statusTime: null,
    ),
  ];

  static const List<AttendanceMonthOption> attendanceMonths = [
    AttendanceMonthOption(key: '2026-04', label: 'April 2026'),
    AttendanceMonthOption(key: '2026-03', label: 'March 2026'),
    AttendanceMonthOption(key: '2026-02', label: 'February 2026'),
    AttendanceMonthOption(key: '2026-01', label: 'January 2026'),
  ];

  /// Full-month separate Pickup and Drop attendance entries per date.
  static final List<AttendanceRecord> initialAttendance =
      _buildFullMonthAttendance();

  static List<AttendanceRecord> _buildFullMonthAttendance() {
    const monthConfigs = [
      (key: '2026-04', year: 2026, month: 4, shortName: 'Apr', days: 30),
      (key: '2026-03', year: 2026, month: 3, shortName: 'Mar', days: 31),
      (key: '2026-02', year: 2026, month: 2, shortName: 'Feb', days: 28),
      (key: '2026-01', year: 2026, month: 1, shortName: 'Jan', days: 31),
    ];

    const absentDaysByChildAndMonth = <String, Map<String, List<int>>>{
      'child_rahul': {
        '2026-04': [10, 22],
        '2026-03': [6, 19, 27],
        '2026-02': [14],
        '2026-01': [9, 23],
      },
      'child_ananya': {
        '2026-04': [18],
        '2026-03': [11, 24],
        '2026-02': [5, 20],
        '2026-01': [16],
      },
      'child_kabir': {
        '2026-04': [6, 16, 30],
        '2026-03': [4, 17, 28],
        '2026-02': [10, 25],
        '2026-01': [12, 29],
      },
    };

    final records = <AttendanceRecord>[];
    for (final childId in ['child_rahul', 'child_ananya', 'child_kabir']) {
      for (final month in monthConfigs) {
        final absentDays =
            absentDaysByChildAndMonth[childId]?[month.key] ?? const <int>[];

        for (var day = month.days; day >= 1; day--) {
          final date = DateTime(month.year, month.month, day);
          if (date.weekday == DateTime.sunday) continue;

          final dd = day.toString().padLeft(2, '0');
          final dateLabel = '$dd ${month.shortName}';
          final isLatestAprilDay = month.key == '2026-04' && day == 30;
          final isAbsentFullDay = absentDays.contains(day);
          final isAnanyaPartialDropAbsent =
              childId == 'child_ananya' && month.key == '2026-04' && day == 10;

          final pickupStatus = isAbsentFullDay
              ? StudentAttendanceStatus.absent
              : StudentAttendanceStatus.picked;
          var pickupTime = '--';

          if (pickupStatus == StudentAttendanceStatus.picked) {
            if (childId == 'child_rahul') {
              if (isLatestAprilDay) {
                pickupTime = '06:45 AM';
              } else {
                const minuteOptions = [44, 46, 47, 48, 49];
                final min = minuteOptions[
                    (day + month.month - 1) % minuteOptions.length];
                pickupTime = '06:${min.toString().padLeft(2, '0')} AM';
              }
            } else if (childId == 'child_ananya') {
              final min = 50 + ((day + month.month - 1) % 6);
              pickupTime = '06:${min.toString().padLeft(2, '0')} AM';
            } else {
              final min = (day + month.month - 1) % 6;
              pickupTime = '07:${min.toString().padLeft(2, '0')} AM';
            }
          }

          records.add(
            AttendanceRecord(
              id: 'att_${childId}_${month.key}_${dd}_p',
              childId: childId,
              monthKey: month.key,
              dateLabel: dateLabel,
              tripType: TripType.pickup,
              status: pickupStatus,
              timeLabel: pickupTime,
            ),
          );

          if ((childId == 'child_rahul' || childId == 'child_kabir') &&
              isLatestAprilDay) {
            continue;
          }

          final dropStatus = (isAbsentFullDay || isAnanyaPartialDropAbsent)
              ? StudentAttendanceStatus.absent
              : StudentAttendanceStatus.dropped;
          var dropTime = '--';

          if (dropStatus == StudentAttendanceStatus.dropped) {
            if (childId == 'child_rahul') {
              final min = 8 + ((day + month.month - 1) % 9);
              dropTime = '02:${min.toString().padLeft(2, '0')} PM';
            } else if (childId == 'child_ananya') {
              final min = isLatestAprilDay
                  ? 10
                  : 11 + ((day + month.month - 1) % 7);
              dropTime = '02:${min.toString().padLeft(2, '0')} PM';
            } else {
              final min = 17 + ((day + month.month - 1) % 7);
              dropTime = '02:${min.toString().padLeft(2, '0')} PM';
            }
          }

          records.add(
            AttendanceRecord(
              id: 'att_${childId}_${month.key}_${dd}_d',
              childId: childId,
              monthKey: month.key,
              dateLabel: dateLabel,
              tripType: TripType.drop,
              status: dropStatus,
              timeLabel: dropTime,
            ),
          );
        }
      }
    }
    return records;
  }

  static Map<String, ChildNotificationPreferences> initialPreferences() {
    return {
      'child_rahul': const ChildNotificationPreferences(
        childId: 'child_rahul',
        busStarted: true,
        busNearStop: true,
        nearStopMinutes: 10,
        studentPicked: true,
        studentDropped: true,
        studentAbsent: true,
      ),
      'child_ananya': const ChildNotificationPreferences(
        childId: 'child_ananya',
        busStarted: true,
        busNearStop: true,
        nearStopMinutes: 5,
        studentPicked: true,
        studentDropped: true,
        studentAbsent: false,
      ),
      'child_kabir': const ChildNotificationPreferences(
        childId: 'child_kabir',
        busStarted: true,
        busNearStop: false,
        nearStopMinutes: 15,
        studentPicked: true,
        studentDropped: true,
        studentAbsent: true,
      ),
    };
  }

  static const List<AppNotification> initialNotifications = [
    AppNotification(
      id: 'notif_1',
      childId: 'child_ananya',
      category: NotificationCategory.busNearStop,
      title: 'BUS-02 is 4 minutes away',
      description:
          'Ananya Sharma\'s drop bus is approaching Central Park stop.',
      timeAgo: '2 mins ago',
      isRead: false,
    ),
    AppNotification(
      id: 'notif_2',
      childId: 'child_rahul',
      category: NotificationCategory.studentPicked,
      title: 'Rahul Sharma picked up',
      description:
          'Boarded BUS-04 at City Garden stop at 06:45 AM.',
      timeAgo: '18 mins ago',
      isRead: false,
    ),
    AppNotification(
      id: 'notif_3',
      childId: 'child_ananya',
      category: NotificationCategory.studentDropped,
      title: 'Ananya Sharma dropped off',
      description:
          'Safely deboarded BUS-02 at Central Park stop at 02:10 PM.',
      timeAgo: '1 hr ago',
      isRead: true,
    ),
    AppNotification(
      id: 'notif_4',
      childId: 'child_rahul',
      category: NotificationCategory.busStarted,
      title: 'BUS-04 started Pickup trip',
      description:
          'Driver Rajesh Verma began the morning route from School Depot.',
      timeAgo: '2 hrs ago',
      isRead: true,
    ),
    AppNotification(
      id: 'notif_5',
      childId: 'child_kabir',
      category: NotificationCategory.studentAbsent,
      title: 'Kabir Sharma marked Absent',
      description:
          'Kabir was marked absent for today\'s morning Pickup on BUS-07.',
      timeAgo: '3 hrs ago',
      isRead: true,
    ),
  ];
}
