import 'package:flutter/material.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/notification_preferences.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../../../shared/widgets/child_selector_dropdown.dart';

/// Dedicated Notification Settings screen opened from the Notifications tab in Settings.
///
/// Preserves per-child notification toggles and Bus Near Stop interval selection
/// (5, 10, 15, 20, 30 minutes) independently for each child.
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final children = controller.children;
    final selectedChild = controller.settingsSelectedChild;
    final prefs = selectedChild != null
        ? controller.preferencesForChild(selectedChild.id)
        : null;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.textOnDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back to Settings',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Notification Settings'),
      ),
      body: SafeArea(
        top: false,
        child: controller.isLoading
            ? const SingleChildScrollView(
                child: AppLoadingView(message: 'Loading notification rules...'),
              )
            : children.isEmpty
                ? SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: AppStateCard.noChildren(),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                    children: [
                      ChildSelectorDropdown(
                        label: 'Select student for notification preferences',
                        children: children,
                        selectedChildId: controller.settingsSelectedChildId,
                        onChanged: controller.selectChildForSettings,
                      ),
                      const SizedBox(height: 14),
                      if (prefs != null)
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
                                icon: Icons.play_circle_outline_rounded,
                                title: 'Bus Started',
                                subtitle:
                                    'Alert when the morning or afternoon trip begins',
                                value: prefs.busStarted,
                                onChanged: (val) =>
                                    controller.updateNotificationPreferences(
                                  prefs.copyWith(busStarted: val),
                                ),
                              ),
                              Divider(height: 1, color: colors.divider),
                              AnimatedPreferenceSwitchRow(
                                icon: Icons.near_me_outlined,
                                title: 'Bus Near Stop',
                                subtitle:
                                    'Notify when bus is ${prefs.nearStopMinutes} minutes away',
                                value: prefs.busNearStop,
                                onChanged: (val) =>
                                    controller.updateNotificationPreferences(
                                  prefs.copyWith(busNearStop: val),
                                ),
                              ),
                              AnimatedCrossFade(
                                duration: const Duration(milliseconds: 220),
                                crossFadeState: prefs.busNearStop
                                    ? CrossFadeState.showFirst
                                    : CrossFadeState.showSecond,
                                firstChild: _NearStopIntervalSelector(
                                  selectedMinutes: prefs.nearStopMinutes,
                                  onSelectMinutes: (minutes) {
                                    controller.updateNotificationPreferences(
                                      prefs.copyWith(
                                        nearStopMinutes: minutes,
                                      ),
                                    );
                                  },
                                ),
                                secondChild: const SizedBox.shrink(),
                              ),
                              Divider(height: 1, color: colors.divider),
                              AnimatedPreferenceSwitchRow(
                                icon: Icons.check_circle_outline_rounded,
                                title: 'Student Picked',
                                subtitle:
                                    'Notify when child boards the school bus',
                                value: prefs.studentPicked,
                                onChanged: (val) =>
                                    controller.updateNotificationPreferences(
                                  prefs.copyWith(studentPicked: val),
                                ),
                              ),
                              Divider(height: 1, color: colors.divider),
                              AnimatedPreferenceSwitchRow(
                                icon: Icons.home_outlined,
                                title: 'Student Dropped',
                                subtitle:
                                    'Notify when child is dropped at stop or school',
                                value: prefs.studentDropped,
                                onChanged: (val) =>
                                    controller.updateNotificationPreferences(
                                  prefs.copyWith(studentDropped: val),
                                ),
                              ),
                              Divider(height: 1, color: colors.divider),
                              AnimatedPreferenceSwitchRow(
                                icon: Icons.person_off_outlined,
                                title: 'Student Absent',
                                subtitle:
                                    'Alert if child is marked absent for a trip',
                                value: prefs.studentAbsent,
                                onChanged: (val) =>
                                    controller.updateNotificationPreferences(
                                  prefs.copyWith(studentAbsent: val),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
      ),
    );
  }
}

class _NearStopIntervalSelector extends StatelessWidget {
  const _NearStopIntervalSelector({
    required this.selectedMinutes,
    required this.onSelectMinutes,
  });

  final int selectedMinutes;
  final ValueChanged<int> onSelectMinutes;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      width: double.infinity,
      color: colors.surfaceSubtle,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Alert me when bus is within:',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.heading,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kNearStopIntervalOptions.map((minutes) {
              final isSelected = selectedMinutes == minutes;
              return Semantics(
                button: true,
                selected: isSelected,
                label: 'Notify $minutes minutes before arrival',
                child: ChoiceChip(
                  selected: isSelected,
                  onSelected: (_) => onSelectMinutes(minutes),
                  selectedColor: colors.secondary,
                  backgroundColor: colors.card,
                  side: BorderSide(
                    color: isSelected ? colors.secondary : colors.border,
                  ),
                  label: Text(
                    '$minutes min',
                    style: AppTextStyles.labelBadge.copyWith(
                      color: isSelected
                          ? colors.textOnDark
                          : colors.textPrimary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
