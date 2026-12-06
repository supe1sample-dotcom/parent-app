import '../dummy_data/parent_dummy_data.dart';
import '../models/bus_stop.dart';

/// Contract for fetching nearby stops and saving a child's stop selection.
abstract class StopSelectionRepository {
  Future<List<BusStop>> fetchNearbyStops();
  Future<void> saveSelectedStop({
    required String childId,
    required String stopId,
  });
}

/// Phase 1 local dummy implementation.
class DummyStopSelectionRepository implements StopSelectionRepository {
  @override
  Future<List<BusStop>> fetchNearbyStops() async {
    return List<BusStop>.from(ParentDummyData.nearbyStops);
  }

  @override
  Future<void> saveSelectedStop({
    required String childId,
    required String stopId,
  }) async {
    // Phase 1 keeps stop assignments in root ParentAppController state.
  }
}
