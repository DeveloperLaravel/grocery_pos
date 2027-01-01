import 'package:injectable/injectable.dart';
import '../../domain/entities/roles.dart';
import '../../domain/repositories/roles_repository.dart';
import '../datasources/roles_source.dart';
import '../mappers/roles_mapper.dart';

@LazySingleton(as: StaffRolesRepository)
class StaffRolesRepositoryImpl implements StaffRolesRepository {
  final StaffRolesSource source;
  StaffRolesRepositoryImpl(this.source);
  @override
  Future<List<StaffRolesItem>> execute(StaffRolesRequest c) async =>
      (await source.execute(c)).map((m) => m.domain()).toList();
}
