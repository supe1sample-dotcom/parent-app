import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models/child_student.dart';

enum _BadgeVariant {
  picked,
  dropped,
  absent,
  busRunning,
  busApproaching,
  busNotRunning,
}

/// Semantic status badge pairing color, icon, and explicit label across Light/Dark themes.
class StatusBadge extends StatelessWidget {
  const StatusBadge._({
    required this.label,
    required this.icon,
    required _BadgeVariant variant,
    this.compact = false,
  }) : _variant = variant;

  factory StatusBadge.fromStudentStatus(
    StudentAttendanceStatus status, {
    bool compact = false,
  }) {
    switch (status) {
      case StudentAttendanceStatus.picked:
        return StatusBadge._(
          label: status.label,
          icon: Icons.check_circle_rounded,
          variant: _BadgeVariant.picked,
          compact: compact,
        );
      case StudentAttendanceStatus.dropped:
        return StatusBadge._(
          label: status.label,
          icon: Icons.home_rounded,
          variant: _BadgeVariant.dropped,
          compact: compact,
        );
      case StudentAttendanceStatus.absent:
        return StatusBadge._(
          label: status.label,
          icon: Icons.cancel_rounded,
          variant: _BadgeVariant.absent,
          compact: compact,
        );
    }
  }

  factory StatusBadge.fromBusStatus(
    BusRunningStatus status, {
    bool isApproaching = false,
    bool compact = false,
  }) {
    if (status == BusRunningStatus.notRunning) {
      return StatusBadge._(
        label: status.label,
        icon: Icons.pause_circle_outline_rounded,
        variant: _BadgeVariant.busNotRunning,
        compact: compact,
      );
    }
    if (isApproaching) {
      return StatusBadge._(
        label: 'Approaching',
        icon: Icons.near_me_rounded,
        variant: _BadgeVariant.busApproaching,
        compact: compact,
      );
    }
    return StatusBadge._(
      label: status.label,
      icon: Icons.directions_bus_rounded,
      variant: _BadgeVariant.busRunning,
      compact: compact,
    );
  }

  final String label;
  final IconData icon;
  final _BadgeVariant _variant;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final Color foregroundColor;
    final Color backgroundColor;
    final Color borderColor;

    switch (_variant) {
      case _BadgeVariant.picked:
      case _BadgeVariant.busRunning:
        foregroundColor = colors.success;
        backgroundColor = colors.successSoft;
        borderColor = colors.successBorder;
      case _BadgeVariant.dropped:
        foregroundColor = colors.dropped;
        backgroundColor = colors.droppedSoft;
        borderColor = colors.droppedBorder;
      case _BadgeVariant.absent:
        foregroundColor = colors.error;
        backgroundColor = colors.errorSoft;
        borderColor = colors.errorBorder;
      case _BadgeVariant.busApproaching:
        foregroundColor = colors.warning;
        backgroundColor = colors.warningSoft;
        borderColor = colors.warningBorder;
      case _BadgeVariant.busNotRunning:
        foregroundColor = colors.textSecondary;
        backgroundColor = colors.surfaceSubtle;
        borderColor = colors.border;
    }

    return Semantics(
      label: 'Status: $label',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 4 : 6,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: compact ? 13 : 15, color: foregroundColor),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelBadge.copyWith(
                  color: foregroundColor,
                  fontSize: compact ? 11.5 : 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
