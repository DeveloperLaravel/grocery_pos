import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../../domain/entities/permissions.dart';
import '../models/permissions_model.dart';
import '../../../../core/staff/access.dart';

@injectable
class StaffPermissionsSource {
  final StaffStore s;
  StaffPermissionsSource(this.s);
  Future<List<StaffPermissionsModel>> execute(StaffPermissionsRequest c) async {
    return s.managed(() async {
      if (c.op == StaffPermissionsAction.grant) {
        if (c.id <= 1 ||
            !sections.containsKey(c.name) ||
            (await s.rows('SELECT id FROM staff_roles WHERE id=?', [
              c.id,
            ])).isEmpty) {
          throw const StaffError('صلاحية غير متاحة');
        }
        await s.sql(
          c.active
              ? 'INSERT OR IGNORE INTO staff_grants(role,code) VALUES(?,?)'
              : 'DELETE FROM staff_grants WHERE role=? AND code=?',
          [c.id, c.name],
        );
        await s.log(
          c.active ? 'allow' : 'revoke',
          'الدور ${c.id} • ${sections[c.name]}',
        );
      }
      return (await s.rows(
        "SELECT r.id,r.name,COALESCE(group_concat(g.code),'') AS codes FROM staff_roles r LEFT JOIN staff_grants g ON r.id=g.role GROUP BY r.id ORDER BY r.id",
      )).map(StaffPermissionsModel.new).toList();
    });
  }
}
