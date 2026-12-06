import 'package:flutter/material.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/attendance_record.dart';
import '../../../data/models/child_student.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../../../shared/widgets/child_selector_dropdown.dart';

/// Grouped daily attendance combining pickup and drop icons side-by-side.
class _DailyAttendanceGroup {
  const _DailyAttendanceGroup({
    required this.dateLabel,
    this.pickupRecord,
    this.dropRecord,
  });

  final String dateLabel;
  final AttendanceRecord? pickupRecord;
  final AttendanceRecord? dropRecord;
}

/// Dedicated Attendance History page with independent child selector,
/// no Trip column, and Picked + Drop icons side-by-side with times below.
class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  List<_DailyAttendanceGroup> _groupByDate(List<AttendanceRecord> records) {
    final map = <String, List<AttendanceRecord>>{};
    for (final rec in records) {
      map.putIfAbsent(rec.dateLabel, () => []).add(rec);
    }
    return map.entries.map((entry) {
      AttendanceRecord? pickup;
      AttendanceRecord? drop;
      for (final item in entry.value) {
        if (item.tripType == TripType.pickup) {
          pickup = item;
        } else {
          drop = item;
        }
      }
      return _DailyAttendanceGroup(
        dateLabel: entry.key,
        pickupRecord: pickup,
        dropRecord: drop,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final children = controller.children;
    final selectedChild = controller.attendanceSelectedChild;
    final records = controller.attendanceForSelectedChild();
    final grouped = _groupByDate(records);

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
                    Text(
                      'Attendance History',
                      style: AppTextStyles.headerTitle,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Daily pickup and drop logs by student',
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
                    child: AppLoadingView(message: 'Loading attendance...'),
                  )
                : children.isEmpty
                    ? SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: AppStateCard.noChildren(),
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                        children: [
                          ChildSelectorDropdown(
                            label: 'Select student for attendance',
                            children: children,
                            selectedChildId:
                                controller.attendanceSelectedChildId,
                            onChanged: controller.selectChildForAttendance,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${grouped.length} school days',
                                style: AppTextStyles.caption.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colors.textSecondary,
                                ),
                              ),
                              _MonthSelectorBox(
                                months: controller.attendanceMonths,
                                selectedMonthKey:
                                    controller.attendanceSelectedMonthKey,
                                onChanged: controller.selectMonthForAttendance,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 240),
                            child: grouped.isEmpty
                                ? AppStateCard.noAttendance(
                                    key: ValueKey(
                                      'empty-${selectedChild?.id ?? 'none'}-${controller.attendanceSelectedMonthKey}',
                                    ),
                                    studentName: selectedChild?.name,
                                  )
                                : _AttendanceTableCard(
                                    key: ValueKey(
                                      'table-${selectedChild?.id ?? 'none'}-${controller.attendanceSelectedMonthKey}',
                                    ),
                                    groups: grouped,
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

class _MonthSelectorBox extends StatelessWidget {
  const _MonthSelectorBox({
    required this.months,
    required this.selectedMonthKey,
    required this.onChanged,
  });

  final List<AttendanceMonthOption> months;
  final String selectedMonthKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final currentKey = months.any((m) => m.key == selectedMonthKey)
        ? selectedMonthKey
        : months.first.key;

    return Semantics(
      label: 'Select attendance month',
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors.border),
          boxShadow: [
            BoxShadow(
              color: colors.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: currentKey,
            isDense: true,
            borderRadius: BorderRadius.circular(12),
            dropdownColor: colors.card,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: colors.textSecondary,
            ),
            onChanged: (value) {
              if (value != null) {
                onChanged(value);
              }
            },
            items: months.map((month) {
              return DropdownMenuItem<String>(
                value: month.key,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 15,
                      color: colors.secondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      month.label,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colors.heading,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _AttendanceTableCard extends StatelessWidget {
  const _AttendanceTableCard({super.key, required this.groups});

  final List<_DailyAttendanceGroup> groups;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: colors.surfaceSubtle,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Date',
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.heading,
                    ),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: Text(
                    'Status & Time',
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.heading,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: colors.border),
          for (var i = 0; i < groups.length; i++) ...[
            _AttendanceGroupRow(group: groups[i]),
            if (i < groups.length - 1) Divider(height: 1, color: colors.divider),
          ],
        ],
      ),
    );
  }
}

class _AttendanceGroupRow extends StatelessWidget {
  const _AttendanceGroupRow({required this.group});

  final _DailyAttendanceGroup group;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final pickup = group.pickupRecord;
    final drop = group.dropRecord;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              group.dateLabel,
              style: AppTextStyles.tabularMeta.copyWith(
                fontSize: 14,
                color: colors.textPrimary,
              ),
            ),
          ),
          Expanded(
            flex: 7,
            child: Wrap(
              spacing: 16,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.start,
              children: [
                if (pickup != null)
                  _AttendanceEventWithTime(
                    icon: pickup.status == StudentAttendanceStatus.absent
                        ? Icons.cancel_rounded
                        : Icons.check_circle_rounded,
                    label: pickup.status == StudentAttendanceStatus.absent
                        ? 'Absent'
                        : 'Picked',
                    timeLabel: pickup.timeLabel,
                    foregroundColor:
                        pickup.status == StudentAttendanceStatus.absent
                            ? colors.error
                            : colors.success,
                    backgroundColor:
                        pickup.status == StudentAttendanceStatus.absent
                            ? colors.errorSoft
                            : colors.successSoft,
                  ),
                if (drop != null)
                  _AttendanceEventWithTime(
                    icon: drop.status == StudentAttendanceStatus.absent
                        ? Icons.cancel_rounded
                        : Icons.home_rounded,
                    label: drop.status == StudentAttendanceStatus.absent
                        ? 'Absent'
                        : 'Dropped',
                    timeLabel: drop.timeLabel,
                    foregroundColor:
                        drop.status == StudentAttendanceStatus.absent
                            ? colors.error
                            : colors.dropped,
                    backgroundColor:
                        drop.status == StudentAttendanceStatus.absent
                            ? colors.errorSoft
                            : colors.droppedSoft,
                  )
                else if (pickup != null &&
                    pickup.status == StudentAttendanceStatus.picked)
                  _AttendanceEventWithTime(
                    icon: Icons.home_outlined,
                    label: 'Drop',
                    timeLabel: '--',
                    foregroundColor: colors.textSecondary,
                    backgroundColor: colors.surfaceSubtle,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttendanceEventWithTime extends StatelessWidget {
  const _AttendanceEventWithTime({
    required this.icon,
    required this.label,
    required this.timeLabel,
    required this.foregroundColor,
    required this.backgroundColor,
  });

  final IconData icon;
  final String label;
  final String timeLabel;
  final Color foregroundColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      label: '$label at $timeLabel',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: foregroundColor),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: AppTextStyles.labelBadge.copyWith(
                    color: foregroundColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Text(
            timeLabel,
            style: AppTextStyles.tabularMeta.copyWith(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: timeLabel == '--'
                  ? colors.textSecondary
                  : colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
