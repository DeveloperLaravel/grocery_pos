import '../entities/activity_logs.dart';

abstract interface class StaffActivityLogsRepository {
  Future<List<StaffActivityLogsItem>> execute(StaffActivityLogsRequest c);
}
