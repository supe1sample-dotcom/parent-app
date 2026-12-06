import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../../app/app_config.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/bus_stop.dart';
import '../../../data/models/child_student.dart';

/// Replaceable map widget for Phase 1 Demo Tracking.
///
/// In Phase 2, this widget's internal implementation can be swapped with
/// `GoogleMap` using `AppConfig.googleMapsApiKey` without changing callers.
class DemoTrackingMap extends StatefulWidget {
  const DemoTrackingMap({
    super.key,
    required this.busNumber,
    required this.busStatus,
    required this.stops,
    required this.selectedStopId,
    this.interactiveStopSelection = false,
    this.onStopSelected,
    this.onMapTap,
    this.height = 250,
  });

  final String busNumber;
  final BusRunningStatus busStatus;
  final List<BusStop> stops;
  final String? selectedStopId;
  final bool interactiveStopSelection;
  final ValueChanged<BusStop>? onStopSelected;
  final VoidCallback? onMapTap;
  final double? height;

  @override
  State<DemoTrackingMap> createState() => _DemoTrackingMapState();
}

class _DemoTrackingMapState extends State<DemoTrackingMap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _busController;
  final TransformationController _transformController =
      TransformationController();

  double _zoomLevel = 1.0;

  @override
  void initState() {
    super.initState();
    _busController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    _syncBusAnimation();
  }

  @override
  void didUpdateWidget(covariant DemoTrackingMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.busStatus != widget.busStatus) {
      _syncBusAnimation();
    }
  }

  void _syncBusAnimation() {
    if (widget.busStatus.isRunning) {
      _busController.repeat();
    } else {
      _busController.stop();
      // Rest cleanly at a visible parked checkpoint when Bus Not Running.
      _busController.value = 0.14;
    }
  }

  @override
  void dispose() {
    _busController.dispose();
    _transformController.dispose();
    super.dispose();
  }

  void _applyZoom(double delta) {
    final next = (_zoomLevel + delta).clamp(1.0, 2.2);
    setState(() {
      _zoomLevel = next;
      _transformController.value = Matrix4.diagonal3Values(next, next, 1.0);
    });
  }

  void _resetZoom() {
    setState(() {
      _zoomLevel = 1.0;
      _transformController.value = Matrix4.identity();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final selectedStop = _findSelectedStop();

    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return Stack(
            children: [
              // Interactive pannable/zoomable vector map canvas
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onMapTap,
                child: InteractiveViewer(
                  transformationController: _transformController,
                  minScale: 1.0,
                  maxScale: 2.2,
                  panEnabled: true,
                  scaleEnabled: true,
                  child: SizedBox(
                    width: width,
                    height: height,
                    child: AnimatedBuilder(
                      animation: _busController,
                      builder: (context, _) {
                        return Stack(
                          children: [
                            CustomPaint(
                              size: Size(width, height),
                              painter: _SimulatedMapPainter(
                                colors: colors,
                                selectedStop: selectedStop,
                                busProgress: _busController.value,
                                showBusMarker: !widget.interactiveStopSelection,
                              ),
                            ),
                            // Stop markers
                            for (final stop in widget.stops)
                              _buildStopPin(
                                colors: colors,
                                stop: stop,
                                canvasSize: Size(width, height),
                              ),
                            // Animated or stationary bus marker
                            if (!widget.interactiveStopSelection)
                              _buildBusMarker(
                                colors: colors,
                                canvasSize: Size(width, height),
                                progress: _busController.value,
                                selectedStop: selectedStop,
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Explicit Phase 1 Demo Tracking badge
              Positioned(
                top: 12,
                left: 12,
                child: Semantics(
                  label: '${AppConfig.trackingModeLabel} mode active',
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colors.card.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: colors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.busStatus.isRunning
                              ? Icons.route_rounded
                              : Icons.pause_circle_filled_rounded,
                          size: 14,
                          color: widget.busStatus.isRunning
                              ? colors.secondary
                              : colors.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          AppConfig.trackingModeLabel,
                          style: AppTextStyles.labelBadge.copyWith(
                            color: colors.heading,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              if (widget.onMapTap != null)
                Positioned(
                  top: 12,
                  right: 12,
                  child: _MapControlButton(
                    icon: Icons.fullscreen_rounded,
                    semanticLabel: 'Open full-screen map',
                    onTap: widget.onMapTap!,
                  ),
                ),

              // Zoom & Recenter Controls (>= 48dp touch targets)
              Positioned(
                right: 12,
                bottom: 12,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _MapControlButton(
                      icon: Icons.add_rounded,
                      semanticLabel: 'Zoom in map',
                      onTap: () => _applyZoom(0.3),
                    ),
                    const SizedBox(height: 6),
                    _MapControlButton(
                      icon: Icons.remove_rounded,
                      semanticLabel: 'Zoom out map',
                      onTap: () => _applyZoom(-0.3),
                    ),
                    const SizedBox(height: 6),
                    _MapControlButton(
                      icon: Icons.my_location_rounded,
                      semanticLabel: 'Recenter map',
                      onTap: _resetZoom,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  BusStop? _findSelectedStop() {
    if (widget.selectedStopId == null) return null;
    for (final stop in widget.stops) {
      if (stop.id == widget.selectedStopId) return stop;
    }
    return null;
  }

  Widget _buildStopPin({
    required AppColorPalette colors,
    required BusStop stop,
    required Size canvasSize,
  }) {
    final isSelected = stop.id == widget.selectedStopId;
    if (!widget.interactiveStopSelection && !isSelected) {
      final left = stop.mapX * canvasSize.width - 10;
      final top = stop.mapY * canvasSize.height - 10;
      return Positioned(
        left: left,
        top: top,
        child: Container(
          width: 20,
          height: 20,
          alignment: Alignment.center,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: colors.textSecondary.withValues(alpha: 0.45),
              shape: BoxShape.circle,
              border: Border.all(color: colors.card, width: 1.5),
            ),
          ),
        ),
      );
    }

    const pinBoxSize = 48.0;
    final left = (stop.mapX * canvasSize.width - pinBoxSize / 2)
        .clamp(4.0, math.max(4.0, canvasSize.width - pinBoxSize - 4));
    final top = (stop.mapY * canvasSize.height - pinBoxSize / 2)
        .clamp(4.0, math.max(4.0, canvasSize.height - pinBoxSize - 4));

    return Positioned(
      left: left,
      top: top,
      child: Semantics(
        button: widget.interactiveStopSelection,
        selected: isSelected,
        label: '${stop.name} bus stop',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.interactiveStopSelection
              ? () => widget.onStopSelected?.call(stop)
              : null,
          child: SizedBox(
            width: pinBoxSize,
            height: pinBoxSize,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1.15 : 0.94,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  child: Container(
                    width: isSelected ? 36 : 30,
                    height: isSelected ? 36 : 30,
                    decoration: BoxDecoration(
                      color: isSelected ? colors.secondary : colors.card,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? colors.card : colors.secondary,
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (isSelected ? colors.secondary : colors.primary)
                              .withValues(alpha: 0.25),
                          blurRadius: isSelected ? 10 : 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.place_rounded,
                      size: isSelected ? 20 : 16,
                      color: isSelected ? Colors.white : colors.secondary,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colors.primary
                          : colors.card.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isSelected ? colors.primary : colors.border,
                      ),
                    ),
                    child: Text(
                      stop.name,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? colors.textOnDark
                            : colors.textPrimary,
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

  Widget _buildBusMarker({
    required AppColorPalette colors,
    required Size canvasSize,
    required double progress,
    required BusStop? selectedStop,
  }) {
    final pos = _SimulatedMapPainter.computeBusPosition(
      size: canvasSize,
      progress: progress,
      selectedStop: selectedStop,
    );

    return Positioned(
      left: pos.dx - 20,
      top: pos.dy - 20,
      child: Semantics(
        label:
            '${widget.busNumber} location marker, ${widget.busStatus.label}',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: widget.busStatus.isRunning
                    ? colors.secondary
                    : colors.textSecondary,
                shape: BoxShape.circle,
                border: Border.all(color: colors.card, width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33173B57),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                Icons.directions_bus_rounded,
                color: colors.textOnDark,
                size: 20,
              ),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                widget.busNumber,
                style: TextStyle(
                  color: colors.textOnDark,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapControlButton extends StatelessWidget {
  const _MapControlButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: colors.card.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        shadowColor: colors.shadow,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.border),
            ),
            child: Icon(icon, size: 22, color: colors.heading),
          ),
        ),
      ),
    );
  }
}

class _SimulatedMapPainter extends CustomPainter {
  const _SimulatedMapPainter({
    required this.colors,
    required this.selectedStop,
    required this.busProgress,
    required this.showBusMarker,
  });

  final AppColorPalette colors;
  final BusStop? selectedStop;
  final double busProgress;
  final bool showBusMarker;

  static Path buildRoutePath(Size size, BusStop? stop) {
    final targetX = (stop?.mapX ?? 0.72) * size.width;
    final targetY = (stop?.mapY ?? 0.34) * size.height;

    final start = Offset(size.width * 0.14, size.height * 0.80);
    final mid1 = Offset(size.width * 0.32, size.height * 0.56);
    final mid2 = Offset(size.width * 0.50, size.height * 0.48);
    final end = Offset(targetX, targetY);

    return Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(mid1.dx, start.dy, mid1.dx, mid1.dy)
      ..lineTo(mid2.dx, mid2.dy)
      ..quadraticBezierTo(mid2.dx, end.dy, end.dx, end.dy);
  }

  static Offset computeBusPosition({
    required Size size,
    required double progress,
    required BusStop? selectedStop,
  }) {
    final path = buildRoutePath(size, selectedStop);
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) {
      return Offset(size.width * 0.25, size.height * 0.7);
    }
    final metric = metrics.first;
    final tangent = metric.getTangentForOffset(metric.length * progress);
    return tangent?.position ?? Offset(size.width * 0.25, size.height * 0.7);
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = colors.mapLand,
    );

    final blockPaint = Paint()..color = colors.mapBlock;
    final parkPaint = Paint()..color = colors.mapPark;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.06,
          size.height * 0.12,
          size.width * 0.22,
          size.height * 0.18,
        ),
        const Radius.circular(10),
      ),
      blockPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.56,
          size.height * 0.16,
          size.width * 0.26,
          size.height * 0.24,
        ),
        const Radius.circular(14),
      ),
      parkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.40,
          size.height * 0.62,
          size.width * 0.24,
          size.height * 0.22,
        ),
        const Radius.circular(12),
      ),
      parkPaint,
    );

    final roadOutlinePaint = Paint()
      ..color = colors.mapRoadOutline
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final roadFillPaint = Paint()
      ..color = colors.mapRoad
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final roads = <Path>[
      Path()
        ..moveTo(0, size.height * 0.30)
        ..lineTo(size.width, size.height * 0.30),
      Path()
        ..moveTo(0, size.height * 0.56)
        ..lineTo(size.width, size.height * 0.56),
      Path()
        ..moveTo(0, size.height * 0.78)
        ..lineTo(size.width, size.height * 0.78),
      Path()
        ..moveTo(size.width * 0.30, 0)
        ..lineTo(size.width * 0.30, size.height),
      Path()
        ..moveTo(size.width * 0.50, 0)
        ..lineTo(size.width * 0.50, size.height),
      Path()
        ..moveTo(size.width * 0.74, 0)
        ..lineTo(size.width * 0.74, size.height),
    ];

    for (final road in roads) {
      canvas.drawPath(road, roadOutlinePaint);
      canvas.drawPath(road, roadFillPaint);
    }

    if (showBusMarker) {
      final routePath = buildRoutePath(size, selectedStop);

      canvas.drawPath(
        routePath,
        Paint()
          ..color = colors.mapRouteLine.withValues(alpha: 0.22)
          ..strokeWidth = 9
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );

      final dashPath = ui.Path();
      for (final metric in routePath.computeMetrics()) {
        double distance = 0;
        while (distance < metric.length) {
          final next = math.min(distance + 10, metric.length);
          dashPath.addPath(metric.extractPath(distance, next), Offset.zero);
          distance += 16;
        }
      }
      canvas.drawPath(
        dashPath,
        Paint()
          ..color = colors.mapRouteLine
          ..strokeWidth = 3.5
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SimulatedMapPainter oldDelegate) {
    return oldDelegate.colors.isDark != colors.isDark ||
        oldDelegate.selectedStop?.id != selectedStop?.id ||
        oldDelegate.busProgress != busProgress ||
        oldDelegate.showBusMarker != showBusMarker;
  }
}
