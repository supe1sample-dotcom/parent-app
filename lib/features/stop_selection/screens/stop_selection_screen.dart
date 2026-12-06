import 'package:flutter/material.dart';
import '../../../app/app_scope.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/bus_stop.dart';
import '../../../data/models/child_student.dart';
import '../../bus_details/widgets/demo_tracking_map.dart';

/// Full-screen stop selection page allowing the parent to assign one stop
/// specifically for the active child without affecting sibling stops.
class StopSelectionScreen extends StatefulWidget {
  const StopSelectionScreen({super.key, required this.childId});

  final String childId;

  @override
  State<StopSelectionScreen> createState() => _StopSelectionScreenState();
}

class _StopSelectionScreenState extends State<StopSelectionScreen> {
  String? _pendingStopId;

  void _selectStop(BusStop stop) {
    setState(() {
      _pendingStopId = stop.id;
    });
  }

  Future<void> _saveStop() async {
    final stopId = _pendingStopId;
    if (stopId == null) return;

    final controller = AppScope.read(context);
    await controller.updateStopForChild(
      childId: widget.childId,
      stopId: stopId,
    );
    if (!mounted) return;
    final stopName = controller.stopById(stopId)?.name ?? 'Selected stop';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Updated stop to $stopName')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final colors = AppColors.of(context);
    final child = controller.childById(widget.childId);
    final stops = controller.nearbyStops;
    final currentAssignedStop = controller.stopById(child?.selectedStopId);
    final pendingStop = controller.stopById(_pendingStopId);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.textOnDark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Select Your Stop'),
        bottom: child != null
            ? PreferredSize(
                preferredSize: const Size.fromHeight(30),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'For ${child.name} · Current: ${currentAssignedStop?.name ?? 'None'}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.caption.copyWith(
                            color: colors.textOnDarkMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // Full-screen interactive stop selection map
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: DemoTrackingMap(
                  busNumber: child?.busNumber ?? 'BUS',
                  busStatus: BusRunningStatus.notRunning,
                  stops: stops,
                  selectedStopId: _pendingStopId,
                  interactiveStopSelection: true,
                  onStopSelected: _selectStop,
                  height: null,
                ),
              ),
            ),

            // Bottom selection panel
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              decoration: BoxDecoration(
                color: colors.card,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(top: BorderSide(color: colors.border)),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow,
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nearby Stops (${stops.length})',
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 48,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: stops.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final stop = stops[index];
                        final isSelected = stop.id == _pendingStopId;
                        return Semantics(
                          button: true,
                          selected: isSelected,
                          label: '${stop.name}, ${stop.distanceLabel}',
                          child: ChoiceChip(
                            selected: isSelected,
                            onSelected: (_) => _selectStop(stop),
                            selectedColor: colors.secondary,
                            backgroundColor: colors.surfaceSubtle,
                            side: BorderSide(
                              color:
                                  isSelected ? colors.secondary : colors.border,
                            ),
                            label: Text(
                              stop.name,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? colors.textOnDark
                                    : colors.textPrimary,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          pendingStop != null
                              ? Icons.place_rounded
                              : Icons.touch_app_rounded,
                          color: pendingStop != null
                              ? colors.secondary
                              : colors.textSecondary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pendingStop != null
                                    ? pendingStop.name
                                    : 'Tap a stop marker on the map',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.cardTitle.copyWith(
                                  fontSize: 15,
                                  color: pendingStop != null
                                      ? colors.heading
                                      : colors.textSecondary,
                                ),
                              ),
                              if (pendingStop != null)
                                Text(
                                  '${pendingStop.landmark} · ${pendingStop.distanceLabel}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _pendingStopId != null ? _saveStop : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            colors.isDark ? colors.secondary : colors.primary,
                        foregroundColor: colors.textOnDark,
                      ),
                      child: const Text('Save Stop'),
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
