import 'package:injectable/injectable.dart';
import '../../domain/entities/permissions.dart';
import '../../domain/repositories/permissions_repository.dart';
import '../datasources/permissions_source.dart';
import '../mappers/permissions_mapper.dart';

@LazySingleton(as: StaffPermissionsRepository)
class StaffPermissionsRepositoryImpl implements StaffPermissionsRepository {
  final StaffPermissionsSource source;
  StaffPermissionsRepositoryImpl(this.source);
  @override
  Future<List<StaffPermissionsItem>> execute(StaffPermissionsRequest c) async =>
      (await source.execute(c)).map((m) => m.domain()).toList();
}
