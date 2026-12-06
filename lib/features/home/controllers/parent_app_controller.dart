import 'package:flutter/foundation.dart';
import '../../../data/dummy_data/parent_dummy_data.dart';
import '../../../data/models/app_notification.dart';
import '../../../data/models/attendance_record.dart';
import '../../../data/models/bus_stop.dart';
import '../../../data/models/child_student.dart';
import '../../../data/models/notification_preferences.dart';
import '../../../data/models/parent_profile.dart';
import '../../../data/repositories/attendance_repository.dart';
import '../../../data/repositories/bus_tracking_repository.dart';
import '../../../data/repositories/children_repository.dart';
import '../../../data/repositories/eta_repository.dart';
import '../../../data/repositories/notifications_repository.dart';
import '../../../data/repositories/parent_profile_repository.dart';
import '../../../data/repositories/stop_selection_repository.dart';

/// Persistent root state controller for the Parent App.
///
/// Kept alive above all bottom-navigation tabs and pushed routes so
/// navigating between Home, Attendance, Settings, Bus Details, Stop Selection,
/// and Notifications never resets child selections, stops, or preferences.
class ParentAppController extends ChangeNotifier {
  ParentAppController({
    ParentProfileRepository? profileRepository,
    ChildrenRepository? childrenRepository,
    BusTrackingRepository? trackingRepository,
    EtaRepository? etaRepository,
    AttendanceRepository? attendanceRepository,
    StopSelectionRepository? stopSelectionRepository,
    NotificationsRepository? notificationsRepository,
    bool autoLoad = true,
  })  : _profileRepository =
            profileRepository ?? DummyParentProfileRepository(),
        _childrenRepository = childrenRepository ?? DummyChildrenRepository(),
        _trackingRepository =
            trackingRepository ?? DummyBusTrackingRepository(),
        _etaRepository = etaRepository ?? DummyEtaRepository(),
        _attendanceRepository =
            attendanceRepository ?? DummyAttendanceRepository(),
        _stopSelectionRepository =
            stopSelectionRepository ?? DummyStopSelectionRepository(),
        _notificationsRepository =
            notificationsRepository ?? DummyNotificationsRepository() {
    if (autoLoad) {
      loadInitialData();
    }
  }

  final ParentProfileRepository _profileRepository;
  final ChildrenRepository _childrenRepository;
  final BusTrackingRepository _trackingRepository;
  final EtaRepository _etaRepository;
  final AttendanceRepository _attendanceRepository;
  final StopSelectionRepository _stopSelectionRepository;
  final NotificationsRepository _notificationsRepository;

  int _currentTabIndex = 0;
  bool _isDarkMode = false;
  bool _isLoading = false;
  bool _isRefreshingEta = false;
  bool _isMapAvailable = true;
  String? _errorMessage;

  ParentProfile? _parentProfile;
  List<ChildStudent> _children = [];
  List<BusStop> _nearbyStops = [];
  List<AttendanceRecord> _attendanceRecords = [];
  List<AppNotification> _notifications = [];
  Map<String, ChildNotificationPreferences> _preferencesByChild = {};
  final Map<String, BusTrackingSnapshot> _trackingSnapshots = {};

  /// Independent child & month selection pointers preserved across screens.
  String? _activeDetailChildId;
  String? _attendanceSelectedChildId;
  String _attendanceSelectedMonthKey =
      ParentDummyData.attendanceMonths.first.key;
  String? _settingsSelectedChildId;

  // Getters
  int get currentTabIndex => _currentTabIndex;
  bool get isDarkMode => _isDarkMode;
  bool get isLoading => _isLoading;
  bool get isRefreshingEta => _isRefreshingEta;
  bool get isMapAvailable => _isMapAvailable;
  String? get errorMessage => _errorMessage;

  ParentProfile? get parentProfile => _parentProfile;
  List<ChildStudent> get children => List.unmodifiable(_children);
  List<BusStop> get nearbyStops => List.unmodifiable(_nearbyStops);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  List<AttendanceMonthOption> get attendanceMonths =>
      ParentDummyData.attendanceMonths;

  int get unreadNotificationCount =>
      _notifications.where((item) => !item.isRead).length;

  String? get activeDetailChildId => _activeDetailChildId;
  String? get attendanceSelectedChildId => _attendanceSelectedChildId;
  String get attendanceSelectedMonthKey => _attendanceSelectedMonthKey;
  String? get settingsSelectedChildId => _settingsSelectedChildId;

  ChildStudent? get activeDetailChild => childById(_activeDetailChildId);
  ChildStudent? get attendanceSelectedChild =>
      childById(_attendanceSelectedChildId);
  ChildStudent? get settingsSelectedChild =>
      childById(_settingsSelectedChildId);

  ChildStudent? childById(String? id) {
    if (id == null) return null;
    for (final child in _children) {
      if (child.id == id) return child;
    }
    return _children.isNotEmpty ? _children.first : null;
  }

  BusStop? stopById(String? stopId) {
    if (stopId == null) return null;
    for (final stop in _nearbyStops) {
      if (stop.id == stopId) return stop;
    }
    return null;
  }

  BusTrackingSnapshot? trackingForChild(String childId) =>
      _trackingSnapshots[childId];

  List<AttendanceRecord> attendanceForSelectedChild() {
    final targetId = _attendanceSelectedChildId;
    if (targetId == null) return const [];
    return _attendanceRecords
        .where(
          (record) =>
              record.childId == targetId &&
              record.monthKey == _attendanceSelectedMonthKey,
        )
        .toList();
  }

  ChildNotificationPreferences preferencesForChild(String childId) {
    return _preferencesByChild[childId] ??
        ChildNotificationPreferences(childId: childId);
  }

  Future<void> loadInitialData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final profileFuture = _profileRepository.fetchProfile();
      final childrenFuture = _childrenRepository.fetchChildren();
      final stopsFuture = _stopSelectionRepository.fetchNearbyStops();
      final attendanceFuture = _attendanceRepository.fetchAllAttendance();
      final notificationsFuture =
          _notificationsRepository.fetchNotifications();
      final prefsFuture = _notificationsRepository.fetchPreferences();

      _parentProfile = await profileFuture;
      _children = await childrenFuture;
      _nearbyStops = await stopsFuture;
      _attendanceRecords = await attendanceFuture;
      _notifications = await notificationsFuture;
      _preferencesByChild = await prefsFuture;

      for (final child in _children) {
        _trackingSnapshots[child.id] =
            await _trackingRepository.fetchTrackingSnapshot(child);
      }

      if (_children.isNotEmpty) {
        _activeDetailChildId ??= _children.first.id;
        _attendanceSelectedChildId ??= _children.first.id;
        _settingsSelectedChildId ??= _children.first.id;
      }
      _isLoading = false;
      notifyListeners();
    } catch (error) {
      _isLoading = false;
      _errorMessage =
          'Unable to load bus tracking data. Please check your connection and try again.';
      notifyListeners();
    }
  }

  void setCurrentTabIndex(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void selectChildForDetails(String childId) {
    _activeDetailChildId = childId;
    notifyListeners();
  }

  void selectChildForAttendance(String childId) {
    if (_attendanceSelectedChildId == childId) return;
    _attendanceSelectedChildId = childId;
    notifyListeners();
  }

  void selectMonthForAttendance(String monthKey) {
    if (_attendanceSelectedMonthKey == monthKey) return;
    _attendanceSelectedMonthKey = monthKey;
    notifyListeners();
  }

  void selectChildForSettings(String childId) {
    if (_settingsSelectedChildId == childId) return;
    _settingsSelectedChildId = childId;
    notifyListeners();
  }

  /// Updates the boarding/drop-off stop for [childId] only, preserving other children's stops.
  Future<void> updateStopForChild({
    required String childId,
    required String stopId,
  }) async {
    await _stopSelectionRepository.saveSelectedStop(
      childId: childId,
      stopId: stopId,
    );
    _children = _children
        .map((child) =>
            child.id == childId ? child.copyWith(selectedStopId: stopId) : child)
        .toList();
    notifyListeners();
  }

  /// Refreshes simulated ETA for [childId] with loading state feedback.
  Future<void> refreshEtaForChild(String childId) async {
    final child = childById(childId);
    if (child == null || _isRefreshingEta) return;

    _isRefreshingEta = true;
    notifyListeners();

    try {
      final result = await _etaRepository.refreshEta(child);
      _children = _children.map((item) {
        if (item.id != childId) return item;
        if (result.etaMinutes == null) {
          return item.copyWith(clearEta: true);
        }
        return item.copyWith(etaMinutes: result.etaMinutes);
      }).toList();
    } finally {
      _isRefreshingEta = false;
      notifyListeners();
    }
  }

  Future<void> updateParentProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    final current = _parentProfile;
    if (current == null) return;
    final parts = name.trim().split(RegExp(r'\s+'));
    final initials = parts.length >= 2
        ? '${parts.first[0]}${parts.last[0]}'.toUpperCase()
        : (name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'P');

    final updated = await _profileRepository.updateProfile(
      current.copyWith(
        name: name.trim(),
        email: email.trim(),
        phone: phone.trim(),
        initials: initials,
      ),
    );
    _parentProfile = updated;
    notifyListeners();
  }

  Future<void> updateNotificationPreferences(
    ChildNotificationPreferences updated,
  ) async {
    _preferencesByChild[updated.childId] = updated;
    notifyListeners();
    await _notificationsRepository.savePreferences(updated);
  }

  Future<void> markNotificationRead(String notificationId) async {
    _notifications = _notifications
        .map((item) =>
            item.id == notificationId ? item.copyWith(isRead: true) : item)
        .toList();
    notifyListeners();
    await _notificationsRepository.markAsRead(notificationId);
  }

  Future<void> toggleNotificationRead(String notificationId) async {
    var becameRead = true;
    _notifications = _notifications.map((item) {
      if (item.id != notificationId) return item;
      becameRead = !item.isRead;
      return item.copyWith(isRead: becameRead);
    }).toList();
    notifyListeners();
    if (becameRead) {
      await _notificationsRepository.markAsRead(notificationId);
    }
  }

  void markNotificationsReadByIds(Set<String> ids) {
    if (ids.isEmpty) return;
    _notifications = _notifications
        .map((item) =>
            ids.contains(item.id) ? item.copyWith(isRead: true) : item)
        .toList();
    notifyListeners();
  }

  void markAllNotificationsRead() {
    _notifications = _notifications
        .map((item) => item.copyWith(isRead: true))
        .toList();
    notifyListeners();
  }

  /// Allows testing map availability fallback states cleanly.
  void setMapAvailable(bool available) {
    _isMapAvailable = available;
    notifyListeners();
  }

  /// Toggles application-wide light/dark theme mode.
  void setDarkMode(bool enabled) {
    if (_isDarkMode == enabled) return;
    _isDarkMode = enabled;
    notifyListeners();
  }

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
