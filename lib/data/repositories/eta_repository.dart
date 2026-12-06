import '../models/child_student.dart';

/// Result returned when refreshing simulated or live ETA.
class EtaUpdateResult {
  const EtaUpdateResult({
    required this.etaMinutes,
    required this.isSimulated,
  });

  final int? etaMinutes;
  final bool isSimulated;
}

/// Contract for querying ETA to a child's selected stop.
abstract class EtaRepository {
  Future<EtaUpdateResult> refreshEta(ChildStudent child);
}

/// Phase 1 local dummy implementation.
///
/// Simulates a brief network-like delay and cycles realistic demo ETAs without
/// implying live GPS data was received.
class DummyEtaRepository implements EtaRepository {
  int _refreshCounter = 0;

  @override
  Future<EtaUpdateResult> refreshEta(ChildStudent child) async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!child.busStatus.isRunning || child.selectedStopId == null) {
      return const EtaUpdateResult(etaMinutes: null, isSimulated: true);
    }
    _refreshCounter++;
    final base = child.etaMinutes ?? 8;
    final nextEta = ((base + (_refreshCounter.isEven ? 1 : -1)).clamp(2, 18));
    return EtaUpdateResult(etaMinutes: nextEta, isSimulated: true);
  }
}
