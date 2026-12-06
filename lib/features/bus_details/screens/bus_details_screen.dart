import 'package:flutter/material.dart';
import '../../../app/app_routes.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/greeting_helper.dart';
import '../../../data/models/child_student.dart';
import '../../../shared/widgets/app_state_widgets.dart';
import '../../../shared/widgets/status_badge.dart';
import '../widgets/demo_tracking_map.dart';

/// Displays live simulated tracking, selected stop container, ETA refresh,
/// bus running state (with driver & conductor call buttons), and student status.
class BusDetailsScreen extends StatefulWidget {
  const BusDetailsScreen({super.key, this.childId});

  final String? childId;

  @override
  State<BusDetailsScreen> createState() => _BusDetailsScreenState();
}

class _BusDetailsScreenState extends State<BusDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _refreshSpinController;

  @override
  void initState() {
    super.initState();
    _refreshSpinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void dispose() {
    _refreshSpinController.dispose();
    super.dispose();
  }

  Future<void> _handleRefreshEta(String childId) async {
    final controller = AppScope.read(context);
    if (controller.isRefreshingEta) return;
    _refreshSpinController.repeat();
    await controller.refreshEtaForChild(childId);
    if (mounted) {
      _refreshSpinController.stop();
      _refreshSpinController.reset();
    }
  }

  void _openFullScreenMap(BuildContext context, ChildStudent child) {
    Navigator.of(context).push(
      AppRoutes.buildSmoothRoute<void>(
        page: _FullScreenTrackingMapPage(childId: child.id),
      ),
    );
  }

  void _showCallDialog(
    BuildContext context, {
    required String role,
    required String name,
    required String phone,
  }) {
    final colors = AppColors.of(context);
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss call dialog',
      barrierColor: Colors.black.withValues(alpha: 0.48),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogContext, _, __) => AlertDialog(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: colors.secondarySoft,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(Icons.phone_rounded, color: colors.secondary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Call $role',
                style: AppTextStyles.headingMedium.copyWith(
                  color: colors.heading,
                  fontSize: 17,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: AppTextStyles.cardTitle.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              phone,
              style: AppTextStyles.tabularMeta.copyWith(
                color: colors.secondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Demo call preview — direct phone dialing connects when Phase 2 transport APIs are enabled.',
              style: AppTextStyles.caption.copyWith(color: colors.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling $name ($phone) — Demo mode'),
                ),
              );
            },
            icon: const Icon(Icons.call_rounded, size: 18),
            label: const Text('Call (Demo)'),
          ),
        ],
      ),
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

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final child = controller.childById(
      widget.childId ?? controller.activeDetailChildId,
    );

    if (child == null) {
      return Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(title: const Text('Bus Details')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: AppStateCard.noChildren(),
        ),
      );
    }

    final selectedStop = controller.stopById(child.selectedStopId);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.textOnDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back to Home',
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              child.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.cardTitle.copyWith(
                color: colors.textOnDark,
                fontSize: 16.5,
              ),
            ),
            Text(
              child.busNumber,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption.copyWith(
                color: colors.textOnDarkMuted,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Selected Stop Container
            _SelectedStopContainer(
              stopName: selectedStop?.name,
              landmark: selectedStop?.landmark,
              onTap: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.stopSelection,
                  arguments: child.id,
                );
              },
            ),
            const SizedBox(height: 16),

            // Large Tracking Map Panel (opens Full-Screen Map when clicked)
            if (!controller.isMapAvailable)
              AppStateCard.mapUnavailable(
                onRetry: () => controller.setMapAvailable(true),
              )
            else if (!child.isTrackingAvailable)
              AppStateCard.trackingUnavailable()
            else
              DemoTrackingMap(
                busNumber: child.busNumber,
                busStatus: child.busStatus,
                stops: controller.nearbyStops,
                selectedStopId: child.selectedStopId,
                onMapTap: () => _openFullScreenMap(context, child),
                height: 268,
              ),
            const SizedBox(height: 16),

            // Estimated Arrival Section
            _EtaSectionCard(
              child: child,
              isRefreshing: controller.isRefreshingEta,
              spinController: _refreshSpinController,
              onRefresh: () => _handleRefreshEta(child.id),
            ),
            const SizedBox(height: 14),

            // Trip Status (with Driver & Conductor + small calling buttons)
            _TripStatusCard(
              child: child,
              onCallDriver: () => _showCallDialog(
                context,
                role: 'Driver',
                name: child.driverName,
                phone: child.driverPhone,
              ),
              onCallConductor: () => _showCallDialog(
                context,
                role: 'Conductor',
                name: child.conductorName,
                phone: child.conductorPhone,
              ),
            ),
            const SizedBox(height: 14),

            // Dedicated Student Status Card
            _StudentStatusCard(child: child),
          ],
        ),
      ),
    );
  }
}

class _FullScreenTrackingMapPage extends StatelessWidget {
  const _FullScreenTrackingMapPage({required this.childId});

  final String childId;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final child = controller.childById(childId);
    if (child == null) {
      return Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(title: const Text('Live Map')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: AppStateCard.noChildren(),
        ),
      );
    }

    final stop = controller.stopById(child.selectedStopId);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.textOnDark,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          tooltip: 'Exit full-screen map',
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${child.name} · ${child.busNumber}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.cardTitle.copyWith(
                color: colors.textOnDark,
                fontSize: 16,
              ),
            ),
            Text(
              stop != null ? 'Stop: ${stop.name}' : 'No stop selected',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption.copyWith(
                color: colors.textOnDarkMuted,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: DemoTrackingMap(
            busNumber: child.busNumber,
            busStatus: child.busStatus,
            stops: controller.nearbyStops,
            selectedStopId: child.selectedStopId,
            height: null,
          ),
        ),
      ),
    );
  }
}

class _SelectedStopContainer extends StatelessWidget {
  const _SelectedStopContainer({
    required this.stopName,
    required this.landmark,
    required this.onTap,
  });

  final String? stopName;
  final String? landmark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final hasStop = stopName != null;

    return PressScaleCard(
      onTap: onTap,
      semanticLabel: hasStop
          ? 'Selected Stop: $stopName. Tap to change stop.'
          : 'No selected stop. Tap to select your stop.',
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: hasStop ? colors.secondarySoft : colors.warningSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              hasStop ? Icons.place_rounded : Icons.location_off_rounded,
              color: hasStop ? colors.secondary : colors.warning,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasStop ? 'Selected Stop: $stopName' : 'No selected stop',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.cardTitle.copyWith(
                    color: colors.heading,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  hasStop
                      ? (landmark ?? 'Tap to change boarding stop')
                      : 'Tap to choose your pickup or drop stop',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.edit_location_alt_outlined,
              size: 20,
              color: colors.heading,
            ),
          ),
        ],
      ),
    );
  }
}

class _EtaSectionCard extends StatelessWidget {
  const _EtaSectionCard({
    required this.child,
    required this.isRefreshing,
    required this.spinController,
    required this.onRefresh,
  });

  final ChildStudent child;
  final bool isRefreshing;
  final AnimationController spinController;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isRunning = child.busStatus.isRunning;
    final etaText = isRunning
        ? GreetingHelper.formatEta(child.etaMinutes)
        : 'Not Running';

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
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.secondarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.schedule_rounded,
              color: colors.secondary,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Estimated Arrival',
                  style: AppTextStyles.bodyMuted.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: isRefreshing
                      ? Row(
                          key: const ValueKey('eta-loading'),
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: colors.secondary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Updating demo ETA...',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: colors.secondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        )
                      : Text(
                          etaText,
                          key: ValueKey('eta-$etaText'),
                          style: AppTextStyles.metricValue.copyWith(
                            fontSize: 22,
                            color: child.isApproaching
                                ? colors.warning
                                : colors.heading,
                          ),
                        ),
                ),
                const SizedBox(height: 2),
                Text(
                  isRunning
                      ? 'Simulated demo ETA · Not live GPS'
                      : 'ETA resumes when bus starts trip',
                  style: AppTextStyles.caption.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            button: true,
            label: 'Refresh estimated arrival time',
            child: Material(
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: isRefreshing ? null : onRefresh,
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: RotationTransition(
                    turns: spinController,
                    child: Icon(
                      Icons.refresh_rounded,
                      color: colors.heading,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripStatusCard extends StatelessWidget {
  const _TripStatusCard({
    required this.child,
    required this.onCallDriver,
    required this.onCallConductor,
  });

  final ChildStudent child;
  final VoidCallback onCallDriver;
  final VoidCallback onCallConductor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Trip Status',
                  style: AppTextStyles.headingMedium.copyWith(
                    fontSize: 16,
                    color: colors.heading,
                  ),
                ),
              ),
              StatusBadge.fromBusStatus(
                child.busStatus,
                isApproaching: child.isApproaching,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _InfoMetaItem(label: 'Bus Number', value: child.busNumber),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoMetaItem(label: 'Vehicle', value: child.vehicleNumber),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: 10),
          _StaffContactRow(
            roleLabel: 'Driver',
            name: child.driverName,
            onCall: onCallDriver,
          ),
          const SizedBox(height: 8),
          _StaffContactRow(
            roleLabel: 'Conductor',
            name: child.conductorName,
            onCall: onCallConductor,
          ),
        ],
      ),
    );
  }
}

class _StaffContactRow extends StatelessWidget {
  const _StaffContactRow({
    required this.roleLabel,
    required this.name,
    required this.onCall,
  });

  final String roleLabel;
  final String name;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                roleLabel,
                style: AppTextStyles.caption.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.tabularMeta.copyWith(
                        color: colors.textPrimary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Semantics(
                    button: true,
                    label: 'Call $roleLabel $name',
                    child: Material(
                      color: colors.secondarySoft,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        onTap: onCall,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: colors.secondary.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Icon(
                            Icons.call_rounded,
                            size: 16,
                            color: colors.secondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StudentStatusCard extends StatelessWidget {
  const _StudentStatusCard({required this.child});

  final ChildStudent child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final status = child.studentStatus;
    String subtitle;
    switch (status) {
      case StudentAttendanceStatus.picked:
        subtitle = child.statusTime != null
            ? 'Boarded bus safely at ${child.statusTime}'
            : 'Boarded bus safely';
      case StudentAttendanceStatus.dropped:
        subtitle = child.statusTime != null
            ? 'Dropped off safely at ${child.statusTime}'
            : 'Dropped off safely';
      case StudentAttendanceStatus.absent:
        subtitle = 'Student marked absent for today\'s ${child.tripType.label} trip';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Student Status',
                  style: AppTextStyles.headingMedium.copyWith(
                    fontSize: 16,
                    color: colors.heading,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: AppTextStyles.bodyMuted.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StatusBadge.fromStudentStatus(status),
        ],
      ),
    );
  }
}

class _InfoMetaItem extends StatelessWidget {
  const _InfoMetaItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.tabularMeta.copyWith(color: colors.textPrimary),
        ),
      ],
    );
  }
}
