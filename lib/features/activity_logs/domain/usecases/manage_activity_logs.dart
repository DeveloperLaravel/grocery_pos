import 'package:injectable/injectable.dart';
import '../entities/activity_logs.dart';
import '../repositories/activity_logs_repository.dart';

@lazySingleton
class ManageStaffActivityLogs {
  final StaffActivityLogsRepository repo;
  ManageStaffActivityLogs(this.repo);
  Future<List<StaffActivityLogsItem>> call(StaffActivityLogsRequest c) {
    return repo.execute(c);
  }
}
