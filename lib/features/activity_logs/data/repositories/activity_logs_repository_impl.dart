import 'package:injectable/injectable.dart';
import '../../domain/entities/activity_logs.dart';
import '../../domain/repositories/activity_logs_repository.dart';
import '../datasources/activity_logs_source.dart';
import '../mappers/activity_logs_mapper.dart';

@LazySingleton(as: StaffActivityLogsRepository)
class StaffActivityLogsRepositoryImpl implements StaffActivityLogsRepository {
  final StaffActivityLogsSource source;
  StaffActivityLogsRepositoryImpl(this.source);
  @override
  Future<List<StaffActivityLogsItem>> execute(
    StaffActivityLogsRequest c,
  ) async => (await source.execute(c)).map((m) => m.domain()).toList();
}
