import '../entities/workspace.dart';

abstract interface class WorkspaceRepository {
  bool get isManager;
  Future<bool> isEmpty();
  Future<Workspace> inspect();
  Future<void> create(Setup setup, int actor);
  Future<int> enter(int actor, int register, int? expectedShift, int? openingMillis);
}

abstract interface class ResetRepository {
  Future<ResetReport> inspectReset();
  Future<String> reset(String password, ResetKind kind, String path, bool english);
}
