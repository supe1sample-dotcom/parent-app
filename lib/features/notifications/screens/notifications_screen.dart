import 'package:flutter/material.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/app_notification.dart';
import '../../../shared/widgets/app_state_widgets.dart';

/// Notifications feed displaying bus started, proximity, picked, dropped,
/// and absent alerts.
///
/// Automatically clears unread state for seen notifications when navigating back,
/// while allowing individual items to be tapped to toggle read/unread.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Set<String> _manuallyKeptUnreadIds = {};
  bool _hasMarkedSeen = false;

  void _markSeenNotificationsOnExit() {
    if (_hasMarkedSeen) return;
    _hasMarkedSeen = true;
    final controller = AppScope.read(context);
    final idsToMarkRead = controller.notifications
        .where((n) => !n.isRead && !_manuallyKeptUnreadIds.contains(n.id))
        .map((n) => n.id)
        .toSet();
    if (idsToMarkRead.isNotEmpty) {
      controller.markNotificationsReadByIds(idsToMarkRead);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final notifications = controller.notifications;
    final unreadCount = controller.unreadNotificationCount;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _markSeenNotificationsOnExit();
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          backgroundColor: colors.primary,
          foregroundColor: colors.textOnDark,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            tooltip: 'Back',
            onPressed: () {
              _markSeenNotificationsOnExit();
              Navigator.of(context).pop();
            },
          ),
          title: const Text('Notifications'),
          actions: [
            if (unreadCount > 0)
              TextButton(
                onPressed: () {
                  _manuallyKeptUnreadIds.clear();
                  controller.markAllNotificationsRead();
                },
                style: TextButton.styleFrom(
                  foregroundColor: colors.textOnDark,
                ),
                child: const Text('Mark all read'),
              ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: notifications.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(20),
                  child: Center(child: AppStateCard.noNotifications()),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  itemCount: notifications.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = notifications[index];
                    return _NotificationItemCard(
                      notification: item,
                      onTap: () {
                        final willBecomeUnread = item.isRead;
                        if (willBecomeUnread) {
                          _manuallyKeptUnreadIds.add(item.id);
                        } else {
                          _manuallyKeptUnreadIds.remove(item.id);
                        }
                        controller.toggleNotificationRead(item.id);
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class _NotificationItemCard extends StatelessWidget {
  const _NotificationItemCard({
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  IconData _iconForCategory(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.busStarted:
        return Icons.directions_bus_rounded;
      case NotificationCategory.busNearStop:
        return Icons.near_me_rounded;
      case NotificationCategory.studentPicked:
        return Icons.check_circle_rounded;
      case NotificationCategory.studentDropped:
        return Icons.home_rounded;
      case NotificationCategory.studentAbsent:
        return Icons.cancel_rounded;
    }
  }

  Color _accentForCategory(
    AppColorPalette colors,
    NotificationCategory category,
  ) {
    switch (category) {
      case NotificationCategory.busStarted:
        return colors.secondary;
      case NotificationCategory.busNearStop:
        return colors.warning;
      case NotificationCategory.studentPicked:
        return colors.success;
      case NotificationCategory.studentDropped:
        return colors.dropped;
      case NotificationCategory.studentAbsent:
        return colors.error;
    }
  }

  Color _tintForCategory(
    AppColorPalette colors,
    NotificationCategory category,
  ) {
    switch (category) {
      case NotificationCategory.busStarted:
        return colors.secondarySoft;
      case NotificationCategory.busNearStop:
        return colors.warningSoft;
      case NotificationCategory.studentPicked:
        return colors.successSoft;
      case NotificationCategory.studentDropped:
        return colors.droppedSoft;
      case NotificationCategory.studentAbsent:
        return colors.errorSoft;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final accent = _accentForCategory(colors, notification.category);
    final tint = _tintForCategory(colors, notification.category);
    final isUnread = !notification.isRead;

    return Semantics(
      button: true,
      label:
          '${notification.title}, ${notification.timeAgo}, ${isUnread ? 'Unread' : 'Read'}',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isUnread
              ? colors.secondarySoft.withValues(alpha: colors.isDark ? 0.65 : 0.45)
              : colors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isUnread
                ? colors.secondary.withValues(alpha: 0.45)
                : colors.border,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: tint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _iconForCategory(notification.category),
                      color: accent,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                notification.title,
                                style: AppTextStyles.cardTitle.copyWith(
                                  fontSize: 15,
                                  color: colors.heading,
                                ),
                              ),
                            ),
                            if (isUnread)
                              Container(
                                margin: const EdgeInsets.only(left: 8, top: 4),
                                width: 9,
                                height: 9,
                                decoration: BoxDecoration(
                                  color: colors.secondary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notification.description,
                          style: AppTextStyles.bodyMuted.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          notification.timeAgo,
                          style: AppTextStyles.caption.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
