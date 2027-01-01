import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../../domain/entities/roles.dart';
import '../models/roles_model.dart';
import '../../../../core/staff/access.dart';

@injectable
class StaffRolesSource {
  final StaffStore s;
  StaffRolesSource(this.s);
  Future<List<StaffRolesModel>> execute(StaffRolesRequest c) async {
    return s.managed(() async {
      if (c.op == StaffRolesAction.add || c.op == StaffRolesAction.edit) {
        if (c.id == 1) throw const StaffError('دور المدير محمي');
        if ((await s.rows('SELECT id FROM staff_roles WHERE name=?', [
          c.name.trim(),
        ])).isNotEmpty) {
          throw const StaffError('الدور موجود');
        }
        if (c.op == StaffRolesAction.add) {
          await s.sql('INSERT INTO staff_roles(name) VALUES(?)', [
            c.name.trim(),
          ]);
        } else {
          await s.sql('UPDATE staff_roles SET name=? WHERE id=?', [
            c.name.trim(),
            c.id,
          ]);
        }
        await s.log('role_${c.op.name}', 'دور ${c.name.trim()} • ${c.id}');
      }
      return (await s.rows(
        'SELECT r.id,r.name,count(u.id) AS total FROM staff_roles r LEFT JOIN staff_users u ON u.role=r.id GROUP BY r.id ORDER BY r.id',
      )).map(StaffRolesModel.new).toList();
    });
  }
}
