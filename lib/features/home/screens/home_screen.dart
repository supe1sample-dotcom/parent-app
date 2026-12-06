import 'package:flutter/material.dart';
import '../../../app/app_routes.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/greeting_helper.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../widgets/child_bus_card.dart';

/// Main Parent Dashboard displaying greeting header, notifications trigger,
/// and scrollable child bus cards.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final parent = controller.parentProfile;
    final unreadCount = controller.unreadNotificationCount;

    return ColoredBox(
      color: colors.background,
      child: Column(
        children: [
          _HomeNavyHeader(
            greeting: GreetingHelper.timeOfDayGreeting(),
            parentName: parent?.name ?? 'Parent',
            parentInitials: parent?.initials ?? 'P',
            unreadCount: unreadCount,
            onProfileTap: () => controller.setCurrentTabIndex(2),
            onNotificationTap: () {
              Navigator.of(context).pushNamed(AppRoutes.notifications);
            },
          ),
          Expanded(
            child: _buildBody(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);

    if (controller.isLoading) {
      return const SingleChildScrollView(
        child: AppLoadingView(message: 'Loading your children\'s buses...'),
      );
    }

    if (controller.errorMessage != null) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: AppStateCard.apiFailure(
          message: controller.errorMessage,
          onRetry: controller.loadInitialData,
        ),
      );
    }

    if (controller.children.isEmpty) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: AppStateCard.noChildren(onRetry: controller.loadInitialData),
      );
    }

    return RefreshIndicator(
      color: colors.heading,
      onRefresh: controller.loadInitialData,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'My Children (${controller.children.length})',
                  style: AppTextStyles.headingMedium.copyWith(
                    color: colors.heading,
                  ),
                ),
              ),
              Text(
                'Tap card for live map',
                style: AppTextStyles.caption.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < controller.children.length; i++) ...[
            ChildBusCard(
              child: controller.children[i],
              onTap: () {
                final selected = controller.children[i];
                controller.selectChildForDetails(selected.id);
                Navigator.of(context).pushNamed(
                  AppRoutes.busDetails,
                  arguments: selected.id,
                );
              },
            ),
            if (i < controller.children.length - 1) const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _HomeNavyHeader extends StatelessWidget {
  const _HomeNavyHeader({
    required this.greeting,
    required this.parentName,
    required this.parentInitials,
    required this.unreadCount,
    required this.onProfileTap,
    required this.onNotificationTap,
  });

  final String greeting;
  final String parentName;
  final String parentInitials;
  final int unreadCount;
  final VoidCallback onProfileTap;
  final VoidCallback onNotificationTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 14, 20),
          child: Row(
            children: [
              Semantics(
                button: true,
                label: 'Open parent profile settings',
                child: InkResponse(
                  onTap: onProfileTap,
                  radius: 26,
                  child: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primaryLight,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.textOnDarkMuted.withValues(alpha: 0.4),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      parentInitials,
                      style: AppTextStyles.cardTitle.copyWith(
                        color: colors.textOnDark,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      greeting,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headerGreeting.copyWith(
                        color: colors.textOnDarkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      parentName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headerTitle.copyWith(
                        color: colors.textOnDark,
                      ),
                    ),
                  ],
                ),
              ),
              _NotificationBellButton(
                unreadCount: unreadCount,
                onTap: onNotificationTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationBellButton extends StatefulWidget {
  const _NotificationBellButton({
    required this.unreadCount,
    required this.onTap,
  });

  final int unreadCount;
  final VoidCallback onTap;

  @override
  State<_NotificationBellButton> createState() =>
      _NotificationBellButtonState();
}

class _NotificationBellButtonState extends State<_NotificationBellButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.unreadCount > 0) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant _NotificationBellButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.unreadCount > 0 && !_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    } else if (widget.unreadCount == 0 && _pulseController.isAnimating) {
      _pulseController.stop();
      _pulseController.value = 0;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      button: true,
      label: widget.unreadCount > 0
          ? 'Notifications, ${widget.unreadCount} unread'
          : 'Notifications',
      child: Material(
        color: colors.primaryLight,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.notifications_outlined,
                  color: colors.textOnDark,
                  size: 24,
                ),
                if (widget.unreadCount > 0)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.92, end: 1.12).animate(
                        CurvedAnimation(
                          parent: _pulseController,
                          curve: Curves.easeInOut,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1.5,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warning,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: colors.primary,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          '${widget.unreadCount}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.textOnDark,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
