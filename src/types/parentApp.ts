export type TripType = 'Pickup' | 'Drop';
export type BusRunningStatus = 'Bus Running' | 'Bus Not Running';
export type StudentAttendanceStatus = 'Picked' | 'Dropped' | 'Absent';

export interface ParentProfile {
  id: string;
  name: string;
  email: string;
  phone: string;
  initials: string;
}

export interface BusStop {
  id: string;
  name: string;
  landmark: string;
  distanceLabel: string;
  mapX: number;
  mapY: number;
}

export interface ChildStudent {
  id: string;
  name: string;
  gradeSection: string;
  avatarInitials: string;
  busNumber: string;
  vehicleNumber: string;
  driverName: string;
  conductorName: string;
  driverPhone: string;
  conductorPhone: string;
  tripType: TripType;
  busStatus: BusRunningStatus;
  etaMinutes: number | null;
  selectedStopId: string | null;
  studentStatus: StudentAttendanceStatus;
  statusTime: string | null;
  isTrackingAvailable: boolean;
}

export interface AttendanceMonthOption {
  key: string;
  label: string;
}

export interface AttendanceRecord {
  id: string;
  childId: string;
  monthKey: string;
  dateLabel: string;
  tripType: TripType;
  status: StudentAttendanceStatus;
  timeLabel: string;
}

export const NEAR_STOP_INTERVAL_OPTIONS = [5, 10, 15, 20, 30] as const;

export interface ChildNotificationPreferences {
  childId: string;
  busStarted: boolean;
  busNearStop: boolean;
  nearStopMinutes: number;
  studentPicked: boolean;
  studentDropped: boolean;
  studentAbsent: boolean;
}

export type NotificationCategory =
  | 'busStarted'
  | 'busNearStop'
  | 'studentPicked'
  | 'studentDropped'
  | 'studentAbsent';

export interface AppNotification {
  id: string;
  childId: string;
  category: NotificationCategory;
  title: string;
  description: string;
  timeAgo: string;
  isRead: boolean;
}

export type MainTab = 'home' | 'attendance' | 'settings';
export type ActiveRoute =
  | { name: 'shell' }
  | { name: 'busDetails'; childId: string }
  | { name: 'stopSelection'; childId: string }
  | { name: 'notifications' }
  | { name: 'notificationSettings' };
