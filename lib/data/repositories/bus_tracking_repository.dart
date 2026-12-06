import '../models/child_student.dart';

/// Snapshot representing simulated or live bus coordinates along a route.
class BusTrackingSnapshot {
  const BusTrackingSnapshot({
    required this.childId,
    required this.busNumber,
    required this.busStatus,
    required this.routeProgress,
    required this.isDemoMode,
    required this.isTrackingAvailable,
  });

  final String childId;
  final String busNumber;
  final BusRunningStatus busStatus;

  /// Normalized route progress between 0.0 and 1.0.
  final double routeProgress;

  /// True in Phase 1 to drive the explicit "Demo Tracking" badge.
  final bool isDemoMode;

  final bool isTrackingAvailable;
}

/// Contract for live or simulated bus tracking snapshots.
abstract class BusTrackingRepository {
  Future<BusTrackingSnapshot> fetchTrackingSnapshot(ChildStudent child);
}

/// Phase 1 local dummy implementation.
class DummyBusTrackingRepository implements BusTrackingRepository {
  @override
  Future<BusTrackingSnapshot> fetchTrackingSnapshot(ChildStudent child) async {
    return BusTrackingSnapshot(
      childId: child.id,
      busNumber: child.busNumber,
      busStatus: child.busStatus,
      routeProgress: child.busStatus.isRunning ? 0.38 : 0.15,
      isDemoMode: true,
      isTrackingAvailable: child.isTrackingAvailable,
    );
  }
}
