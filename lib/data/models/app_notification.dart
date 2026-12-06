/// Category of a parent-facing bus or student alert.
enum NotificationCategory {
  busStarted,
  busNearStop,
  studentPicked,
  studentDropped,
  studentAbsent,
}

/// Represents a notification entry in the Notifications page.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.childId,
    required this.category,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.isRead,
  });

  final String id;
  final String childId;
  final NotificationCategory category;
  final String title;
  final String description;
  final String timeAgo;
  final bool isRead;

  AppNotification copyWith({
    String? id,
    String? childId,
    NotificationCategory? category,
    String? title,
    String? description,
    String? timeAgo,
    bool? isRead,
  }) {
    return AppNotification(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      timeAgo: timeAgo ?? this.timeAgo,
      isRead: isRead ?? this.isRead,
    );
  }
}
