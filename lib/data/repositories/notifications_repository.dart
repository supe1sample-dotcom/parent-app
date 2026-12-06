import '../dummy_data/parent_dummy_data.dart';
import '../models/app_notification.dart';
import '../models/notification_preferences.dart';

/// Contract for notifications feed and per-child notification settings.
abstract class NotificationsRepository {
  Future<List<AppNotification>> fetchNotifications();
  Future<Map<String, ChildNotificationPreferences>> fetchPreferences();
  Future<void> savePreferences(ChildNotificationPreferences preferences);
  Future<void> markAsRead(String notificationId);
}

/// Phase 1 local dummy implementation.
class DummyNotificationsRepository implements NotificationsRepository {
  @override
  Future<List<AppNotification>> fetchNotifications() async {
    return List<AppNotification>.from(ParentDummyData.initialNotifications);
  }

  @override
  Future<Map<String, ChildNotificationPreferences>> fetchPreferences() async {
    return ParentDummyData.initialPreferences();
  }

  @override
  Future<void> savePreferences(ChildNotificationPreferences preferences) async {
    // Phase 1 updates preferences directly inside ParentAppController.
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    // Phase 1 updates read state directly inside ParentAppController.
  }
}
