import 'package:injectable/injectable.dart';
import '../../domain/entities/auth.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_source.dart';
import '../mappers/auth_mapper.dart';

@Injectable(as: StaffAuthRepository)
class StaffAuthRepositoryImpl implements StaffAuthRepository {
  final StaffAuthSource source;
  StaffAuthRepositoryImpl(this.source);
  @override
  Future<List<StaffAuthItem>> execute(StaffAuthRequest c) async =>
      (await source.execute(c)).map((m) => m.domain()).toList();
}
