import 'package:flutter/material.dart';
import '../../../app/app_config.dart';
import '../../../app/app_routes.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/parent_profile.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../../../shared/widgets/child_selector_dropdown.dart';

/// Settings page with Parent Profile display (no edit box), a compact Dark Mode
/// toggle, a Notifications tab opening Notification Settings, informational dialogs,
/// and confirmed Logout.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _showAnimatedDialog(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss dialog',
      barrierColor: Colors.black.withValues(alpha: 0.45),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogContext, _, __) => builder(dialogContext),
      transitionBuilder: (dialogContext, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  void _openInfoDialog(
    BuildContext context, {
    required String title,
    required String body,
  }) {
    final colors = AppColors.of(context);
    _showAnimatedDialog(
      context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(
          body,
          style: AppTextStyles.bodyMedium.copyWith(color: colors.textPrimary),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _openLogoutConfirmation(BuildContext context) {
    final colors = AppColors.of(context);
    _showAnimatedDialog(
      context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text(
          'Are you sure you want to log out of SafeRide Parent? You can sign back in anytime when Phase 2 authentication is connected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.textOnDark,
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Signed out (Phase 1 demo mode)'),
                ),
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final profile = controller.parentProfile;

    return ColoredBox(
      color: colors.background,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Settings', style: AppTextStyles.headerTitle),
                    const SizedBox(height: 4),
                    Text(
                      'Account details & app preferences',
                      style: AppTextStyles.headerGreeting.copyWith(
                        color: colors.textOnDarkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: controller.isLoading
                ? const SingleChildScrollView(
                    child: AppLoadingView(message: 'Loading settings...'),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                    children: [
                      if (profile != null) _ParentProfileCard(profile: profile),
                      const SizedBox(height: 22),

                      // Preferences Section: Small Dark Mode toggle + Notifications Tab
                      Text(
                        'Preferences',
                        style: AppTextStyles.headingMedium.copyWith(
                          color: colors.heading,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: colors.card,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: colors.border),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            AnimatedPreferenceSwitchRow(
                              icon: controller.isDarkMode
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_outlined,
                              title: 'Dark Mode',
                              subtitle: controller.isDarkMode
                                  ? 'Dark theme enabled'
                                  : 'Light theme enabled',
                              value: controller.isDarkMode,
                              onChanged: controller.setDarkMode,
                            ),
                            Divider(height: 1, color: colors.divider),
                            _SettingsMenuRow(
                              icon: Icons.notifications_none_rounded,
                              title: 'Notifications',
                              subtitle: 'Per-child alerts & arrival timing',
                              iconColor: colors.secondary,
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.notificationSettings,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),

                      // More Options (Manage Children removed)
                      Text(
                        'More Options',
                        style: AppTextStyles.headingMedium.copyWith(
                          color: colors.heading,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: colors.card,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: colors.border),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            _SettingsMenuRow(
                              icon: Icons.help_outline_rounded,
                              title: 'Help & Support',
                              onTap: () => _openInfoDialog(
                                context,
                                title: 'Help & Support',
                                body:
                                    'Need help with a route or stop assignment? Contact your school transport coordinator or reach support at transport-help@example.com.',
                              ),
                            ),
                            Divider(height: 1, color: colors.divider),
                            _SettingsMenuRow(
                              icon: Icons.info_outline_rounded,
                              title: 'About Application',
                              onTap: () => _openInfoDialog(
                                context,
                                title: AppConfig.appName,
                                body:
                                    'School Bus Tracking System — Parent App (Phase 1 Interactive UI Prototype).\n\nAPI integration and live GPS tracking will connect in Phase 2.',
                              ),
                            ),
                            Divider(height: 1, color: colors.divider),
                            _SettingsMenuRow(
                              icon: Icons.privacy_tip_outlined,
                              title: 'Privacy Policy',
                              onTap: () => _openInfoDialog(
                                context,
                                title: 'Privacy Policy',
                                body:
                                    'Student route, stop, and attendance data are strictly accessible to authorized parents and school transport staff.',
                              ),
                            ),
                            Divider(height: 1, color: colors.divider),
                            _SettingsMenuRow(
                              icon: Icons.description_outlined,
                              title: 'Terms and Conditions',
                              onTap: () => _openInfoDialog(
                                context,
                                title: 'Terms and Conditions',
                                body:
                                    'Estimated arrival times depend on traffic and route conditions. Please arrive at your assigned bus stop 5 minutes before scheduled pickup.',
                              ),
                            ),
                            Divider(height: 1, color: colors.divider),
                            _SettingsMenuRow(
                              icon: Icons.logout_rounded,
                              title: 'Logout',
                              iconColor: colors.error,
                              titleColor: colors.error,
                              onTap: () => _openLogoutConfirmation(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ParentProfileCard extends StatelessWidget {
  const _ParentProfileCard({required this.profile});

  final ParentProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: colors.primarySoft,
            child: Text(
              profile.initials,
              style: AppTextStyles.headingMedium.copyWith(
                fontSize: 19,
                color: colors.heading,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cardTitle.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  profile.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  profile.phone,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.tabularMeta.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsMenuRow extends StatelessWidget {
  const _SettingsMenuRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.iconColor,
    this.titleColor,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      button: true,
      label: title,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 54),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 22, color: iconColor ?? colors.heading),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: titleColor ?? colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: AppTextStyles.caption.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: colors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
