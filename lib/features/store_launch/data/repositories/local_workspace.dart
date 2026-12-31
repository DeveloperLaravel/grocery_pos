import '../datasources/reset_source.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/workspace.dart';
import '../../domain/repositories/workspace_repository.dart';
import '../datasources/workspace_source.dart';
import '../mappers/workspace_mapper.dart';

@LazySingleton(as: WorkspaceRepository)
class LocalWorkspace implements WorkspaceRepository {
  final WorkspaceSource source;
  LocalWorkspace(this.source);
  @override
  bool get isManager => source.manager;
  @override
  Future<bool> isEmpty() => source.isEmpty();
  @override
  Future<Workspace> inspect() async => mapWorkspace(await source.read());
  @override
  Future<void> create(Setup setup,int actor) => source.create(setup,actor);
  @override
  Future<int> enter(int actor,int register,int? expectedShift,int? openingMillis) =>
      source.enter(actor,register,expectedShift,openingMillis);
}

@LazySingleton(as: ResetRepository)
class LocalReset implements ResetRepository {
  final ResetSource source;
  LocalReset(this.source);
  @override
  Future<ResetReport> inspectReset() => source.inspectReset();
  @override
  Future<String> reset(String password, ResetKind kind, String path, bool english) =>
      source.reset(password,kind,path,english);
}
