import '../dummy_data/parent_dummy_data.dart';
import '../models/child_student.dart';

/// Contract for fetching linked children and their bus assignment summaries.
abstract class ChildrenRepository {
  Future<List<ChildStudent>> fetchChildren();
}

/// Phase 1 local dummy implementation.
class DummyChildrenRepository implements ChildrenRepository {
  @override
  Future<List<ChildStudent>> fetchChildren() async {
    return List<ChildStudent>.from(ParentDummyData.initialChildren);
  }
}
