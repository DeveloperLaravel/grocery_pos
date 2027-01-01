import '../../domain/entities/activity_logs.dart';
import '../models/activity_logs_model.dart';

extension StaffActivityLogsMapping on StaffActivityLogsModel {
  StaffActivityLogsItem domain() =>
      StaffActivityLogsItem(id, name, action, info, stamp);
}
