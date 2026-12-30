import '../../domain/entities/activity_logs.dart';
import '../models/activity_logs_model.dart';

extension StaffActivityLogsMapping on StaffActivityLogsModel {
  StaffActivityLogsItem domain() => StaffActivityLogsItem(
    row['id'] as int,
    row['name'] as String,
    row['action'] as String,
    row['info'] as String,
    row['stamp'] as int,
  );
}
