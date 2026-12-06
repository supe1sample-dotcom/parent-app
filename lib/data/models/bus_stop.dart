/// Represents a bus boarding/drop-off stop with normalized map coordinates.
class BusStop {
  const BusStop({
    required this.id,
    required this.name,
    required this.landmark,
    required this.distanceLabel,
    required this.mapX,
    required this.mapY,
  });

  final String id;
  final String name;
  final String landmark;
  final String distanceLabel;

  /// Normalized horizontal coordinate (0.0 to 1.0) on the Demo Tracking map.
  final double mapX;

  /// Normalized vertical coordinate (0.0 to 1.0) on the Demo Tracking map.
  final double mapY;
}
