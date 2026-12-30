import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../../domain/entities/activity_logs.dart';
import '../models/activity_logs_model.dart';

@injectable
class StaffActivityLogsSource {
  final StaffStore s;
  StaffActivityLogsSource(this.s);
  Future<List<StaffActivityLogsModel>> execute(
    StaffActivityLogsRequest c,
  ) async {
    return s.managed(
      () async => (await s.rows(
        "SELECT id,user_name AS name,action,description AS info,created_at AS stamp FROM audit_logs WHERE entity_type='staff' AND (instr(user_name,?)>0 OR instr(description,?)>0 OR instr(action,?)>0) ORDER BY id DESC LIMIT 200",
        [c.name, c.name, c.name],
      )).map(StaffActivityLogsModel.new).toList(),
    );
  }
}
