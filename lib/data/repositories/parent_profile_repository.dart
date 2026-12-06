import '../dummy_data/parent_dummy_data.dart';
import '../models/parent_profile.dart';

/// Contract for fetching and updating the parent's profile.
abstract class ParentProfileRepository {
  Future<ParentProfile> fetchProfile();
  Future<ParentProfile> updateProfile(ParentProfile updated);
}

/// Phase 1 local dummy implementation.
class DummyParentProfileRepository implements ParentProfileRepository {
  ParentProfile _cached = ParentDummyData.initialParent;

  @override
  Future<ParentProfile> fetchProfile() async {
    return _cached;
  }

  @override
  Future<ParentProfile> updateProfile(ParentProfile updated) async {
    _cached = updated;
    return _cached;
  }
}
