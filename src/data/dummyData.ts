import {
  AppNotification,
  AttendanceMonthOption,
  AttendanceRecord,
  BusStop,
  ChildNotificationPreferences,
  ChildStudent,
  ParentProfile,
  StudentAttendanceStatus,
} from '../types/parentApp';

export const INITIAL_PARENT: ParentProfile = {
  id: 'parent_01',
  name: 'Priya Sharma',
  email: 'priya.sharma@example.com',
  phone: '+91 98260 44120',
  initials: 'PS',
};

export const NEARBY_STOPS: BusStop[] = [
  {
    id: 'stop_city_garden',
    name: 'City Garden',
    landmark: 'Opposite North Gate',
    distanceLabel: '240 m away',
    mapX: 0.72,
    mapY: 0.34,
  },
  {
    id: 'stop_main_market',
    name: 'Main Market',
    landmark: 'Clock Tower Square',
    distanceLabel: '420 m away',
    mapX: 0.30,
    mapY: 0.28,
  },
  {
    id: 'stop_railway_station',
    name: 'Railway Station',
    landmark: 'East Exit Plaza',
    distanceLabel: '680 m away',
    mapX: 0.22,
    mapY: 0.68,
  },
  {
    id: 'stop_central_park',
    name: 'Central Park',
    landmark: 'Fountain Circle',
    distanceLabel: '310 m away',
    mapX: 0.64,
    mapY: 0.64,
  },
  {
    id: 'stop_bus_stand',
    name: 'Bus Stand',
    landmark: 'Platform 2 Bay',
    distanceLabel: '550 m away',
    mapX: 0.48,
    mapY: 0.48,
  },
  {
    id: 'stop_green_avenue',
    name: 'Green Avenue',
    landmark: 'Sector 4 Crossing',
    distanceLabel: '190 m away',
    mapX: 0.80,
    mapY: 0.76,
  },
];

export const INITIAL_CHILDREN: ChildStudent[] = [
  {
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
    tripType: 'Pickup',
    busStatus: 'Bus Running',
    etaMinutes: 8,
    selectedStopId: 'stop_city_garden',
    studentStatus: 'Picked',
    statusTime: '06:45 AM',
    isTrackingAvailable: true,
  },
  {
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
    tripType: 'Drop',
    busStatus: 'Bus Running',
    etaMinutes: 4,
    selectedStopId: 'stop_central_park',
    studentStatus: 'Dropped',
    statusTime: '02:10 PM',
    isTrackingAvailable: true,
  },
  {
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
    tripType: 'Pickup',
    busStatus: 'Bus Not Running',
    etaMinutes: null,
    selectedStopId: 'stop_green_avenue',
    studentStatus: 'Absent',
    statusTime: null,
    isTrackingAvailable: true,
  },
];

export const ATTENDANCE_MONTHS: AttendanceMonthOption[] = [
  { key: '2026-04', label: 'April 2026' },
  { key: '2026-03', label: 'March 2026' },
  { key: '2026-02', label: 'February 2026' },
  { key: '2026-01', label: 'January 2026' },
];

interface MonthSeedConfig {
  key: string;
  year: number;
  monthIndex: number; // 0-based
  shortName: string;
  daysInMonth: number;
}

const MONTH_CONFIGS: MonthSeedConfig[] = [
  { key: '2026-04', year: 2026, monthIndex: 3, shortName: 'Apr', daysInMonth: 30 },
  { key: '2026-03', year: 2026, monthIndex: 2, shortName: 'Mar', daysInMonth: 31 },
  { key: '2026-02', year: 2026, monthIndex: 1, shortName: 'Feb', daysInMonth: 28 },
  { key: '2026-01', year: 2026, monthIndex: 0, shortName: 'Jan', daysInMonth: 31 },
];

function buildFullMonthAttendance(): AttendanceRecord[] {
  const records: AttendanceRecord[] = [];
  const childIds = ['child_rahul', 'child_ananya', 'child_kabir'] as const;

  const absentDaysByChildAndMonth: Record<string, Record<string, number[]>> = {
    child_rahul: {
      '2026-04': [10, 22],
      '2026-03': [6, 19, 27],
      '2026-02': [14],
      '2026-01': [9, 23],
    },
    child_ananya: {
      '2026-04': [18],
      '2026-03': [11, 24],
      '2026-02': [5, 20],
      '2026-01': [16],
    },
    child_kabir: {
      '2026-04': [6, 16, 30],
      '2026-03': [4, 17, 28],
      '2026-02': [10, 25],
      '2026-01': [12, 29],
    },
  };

  for (const childId of childIds) {
    for (const month of MONTH_CONFIGS) {
      const absentDays = absentDaysByChildAndMonth[childId][month.key] ?? [];

      for (let day = month.daysInMonth; day >= 1; day--) {
        const weekday = new Date(month.year, month.monthIndex, day).getDay();
        if (weekday === 0) continue; // Skip Sundays (school closed)

        const dd = String(day).padStart(2, '0');
        const dateLabel = `${dd} ${month.shortName}`;
        const isLatestAprilDay = month.key === '2026-04' && day === 30;
        const isAbsentFullDay = absentDays.includes(day);
        const isAnanyaPartialDropAbsent =
          childId === 'child_ananya' && month.key === '2026-04' && day === 10;

        // Morning Pickup record
        let pickupStatus: StudentAttendanceStatus = isAbsentFullDay
          ? 'Absent'
          : 'Picked';
        let pickupTime = '--';

        if (pickupStatus === 'Picked') {
          if (childId === 'child_rahul') {
            if (isLatestAprilDay) {
              pickupTime = '06:45 AM';
            } else {
              const minuteOptions = [44, 46, 47, 48, 49];
              const min = minuteOptions[(day + month.monthIndex) % minuteOptions.length];
              pickupTime = `06:${String(min).padStart(2, '0')} AM`;
            }
          } else if (childId === 'child_ananya') {
            const min = 50 + ((day + month.monthIndex) % 6);
            pickupTime = `06:${String(min).padStart(2, '0')} AM`;
          } else {
            const min = 0 + ((day + month.monthIndex) % 6);
            pickupTime = `07:${String(min).padStart(2, '0')} AM`;
          }
        }

        records.push({
          id: `att_${childId}_${month.key}_${dd}_p`,
          childId,
          monthKey: month.key,
          dateLabel,
          tripType: 'Pickup',
          status: pickupStatus,
          timeLabel: pickupTime,
        });

        // Afternoon Drop record (omit today's active pickup drop for Rahul on 30 Apr)
        if (childId === 'child_rahul' && isLatestAprilDay) {
          continue;
        }
        if (childId === 'child_kabir' && isLatestAprilDay) {
          continue;
        }

        const dropStatus: StudentAttendanceStatus =
          isAbsentFullDay || isAnanyaPartialDropAbsent ? 'Absent' : 'Dropped';
        let dropTime = '--';

        if (dropStatus === 'Dropped') {
          if (childId === 'child_rahul') {
            const min = 8 + ((day + month.monthIndex) % 9);
            dropTime = `02:${String(min).padStart(2, '0')} PM`;
          } else if (childId === 'child_ananya') {
            const min = isLatestAprilDay ? 10 : 11 + ((day + month.monthIndex) % 7);
            dropTime = `02:${String(min).padStart(2, '0')} PM`;
          } else {
            const min = 17 + ((day + month.monthIndex) % 7);
            dropTime = `02:${String(min).padStart(2, '0')} PM`;
          }
        }

        records.push({
          id: `att_${childId}_${month.key}_${dd}_d`,
          childId,
          monthKey: month.key,
          dateLabel,
          tripType: 'Drop',
          status: dropStatus,
          timeLabel: dropTime,
        });
      }
    }
  }

  return records;
}

export const INITIAL_ATTENDANCE: AttendanceRecord[] = buildFullMonthAttendance();

export const INITIAL_PREFERENCES: Record<string, ChildNotificationPreferences> = {
  child_rahul: {
    childId: 'child_rahul',
    busStarted: true,
    busNearStop: true,
    nearStopMinutes: 10,
    studentPicked: true,
    studentDropped: true,
    studentAbsent: true,
  },
  child_ananya: {
    childId: 'child_ananya',
    busStarted: true,
    busNearStop: true,
    nearStopMinutes: 5,
    studentPicked: true,
    studentDropped: true,
    studentAbsent: false,
  },
  child_kabir: {
    childId: 'child_kabir',
    busStarted: true,
    busNearStop: false,
    nearStopMinutes: 15,
    studentPicked: true,
    studentDropped: true,
    studentAbsent: true,
  },
};

export const INITIAL_NOTIFICATIONS: AppNotification[] = [
  {
    id: 'notif_1',
    childId: 'child_ananya',
    category: 'busNearStop',
    title: 'BUS-02 is 4 minutes away',
    description: "Ananya Sharma's drop bus is approaching Central Park stop.",
    timeAgo: '2 mins ago',
    isRead: false,
  },
  {
    id: 'notif_2',
    childId: 'child_rahul',
    category: 'studentPicked',
    title: 'Rahul Sharma picked up',
    description: 'Boarded BUS-04 at City Garden stop at 06:45 AM.',
    timeAgo: '18 mins ago',
    isRead: false,
  },
  {
    id: 'notif_3',
    childId: 'child_ananya',
    category: 'studentDropped',
    title: 'Ananya Sharma dropped off',
    description: 'Safely deboarded BUS-02 at Central Park stop at 02:10 PM.',
    timeAgo: '1 hr ago',
    isRead: true,
  },
  {
    id: 'notif_4',
    childId: 'child_rahul',
    category: 'busStarted',
    title: 'BUS-04 started Pickup trip',
    description: 'Driver Rajesh Verma began the morning route from School Depot.',
    timeAgo: '2 hrs ago',
    isRead: true,
  },
  {
    id: 'notif_5',
    childId: 'child_kabir',
    category: 'studentAbsent',
    title: 'Kabir Sharma marked Absent',
    description: "Kabir was marked absent for today's morning Pickup on BUS-07.",
    timeAgo: '3 hrs ago',
    isRead: true,
  },
];
