import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/greeting_helper.dart';
import '../../../data/models/child_student.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../../../shared/widgets/status_badge.dart';

/// Card representing one child's active bus assignment on the Home Dashboard.
class ChildBusCard extends StatelessWidget {
  const ChildBusCard({
    super.key,
    required this.child,
    required this.onTap,
  });

  final ChildStudent child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final etaText = child.busStatus.isRunning
        ? GreetingHelper.formatEtaCompact(child.etaMinutes)
        : '--';

    return PressScaleCard(
      onTap: onTap,
      semanticLabel:
          '${child.name}, ${child.busNumber}, ${child.tripType.label}, ${child.busStatus.label}',
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Avatar, Name, Bus & Vehicle, Student Status Badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: colors.primarySoft,
                child: Text(
                  child.avatarInitials,
                  style: AppTextStyles.cardTitle.copyWith(
                    color: colors.heading,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      child.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.cardTitle.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${child.busNumber} · ${child.vehicleNumber}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.tabularMeta.copyWith(
                        color: colors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge.fromStudentStatus(
                child.studentStatus,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: 14),

          // Bottom row: Blue Pickup/Drop Trip Tag + Bus Status + ETA + Chevron
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _TripTypeBlueBadge(tripType: child.tripType),
                    StatusBadge.fromBusStatus(
                      child.busStatus,
                      isApproaching: child.isApproaching,
                      compact: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'ETA',
                    style: AppTextStyles.caption.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  Text(
                    etaText,
                    style: AppTextStyles.tabularMeta.copyWith(
                      fontSize: 16,
                      color: child.isApproaching
                          ? colors.warning
                          : colors.heading,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: colors.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TripTypeBlueBadge extends StatelessWidget {
  const _TripTypeBlueBadge({required this.tripType});

  final TripType tripType;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isPickup = tripType == TripType.pickup;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPickup ? Icons.wb_sunny_rounded : Icons.nights_stay_rounded,
            size: 13,
            color: colors.textOnDark,
          ),
          const SizedBox(width: 5),
          Text(
            tripType.label,
            style: AppTextStyles.labelBadge.copyWith(
              color: colors.textOnDark,
              fontSize: 11.5,
            ),
          ),
        ],
      ),
    );
  }
}
