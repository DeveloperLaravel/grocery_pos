import 'package:injectable/injectable.dart';
import '../database/daos/system/audit_logs_dao.dart';

@lazySingleton
class AuditService {
  final AuditLogsDao logs;
  AuditService(this.logs);
  Future<int> record(String action, String entity, int id,
      {String? description}) {
    if (action.trim().isEmpty || entity.trim().isEmpty || id <= 0) {
      throw ArgumentError('راجع مرجع سجل التدقيق');
    }
    return logs.logAction(
        action: action.trim(),
        entityType: entity.trim(),
        entityId: id.toString(),
        description: description);
  }
}
