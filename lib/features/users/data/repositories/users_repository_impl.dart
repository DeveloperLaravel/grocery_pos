import 'package:injectable/injectable.dart';
import '../../domain/entities/users.dart';
import '../../domain/repositories/users_repository.dart';
import '../datasources/users_source.dart';
import '../mappers/users_mapper.dart';

@LazySingleton(as: StaffUsersRepository)
class StaffUsersRepositoryImpl implements StaffUsersRepository {
  final StaffUsersSource source;
  StaffUsersRepositoryImpl(this.source);
  @override
  Future<List<StaffUsersItem>> execute(StaffUsersRequest c) async =>
      (await source.execute(c)).map((m) => m.domain()).toList();
}
