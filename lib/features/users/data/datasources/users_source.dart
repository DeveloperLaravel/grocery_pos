import 'package:injectable/injectable.dart';
import '../../../../core/staff/staff_store.dart';
import '../../domain/entities/users.dart';
import '../models/users_model.dart';
import '../../../auth/data/datasources/passwords.dart';
import '../../../../core/staff/access.dart';

@injectable
class StaffUsersSource {
  final StaffStore s;
  StaffUsersSource(this.s);
  Future<List<StaffUsersModel>> execute(StaffUsersRequest c) async {
    final hash = c.op == StaffUsersAction.add
        ? await protect(c.password)
        : null;
    return s.managed(() async {
      if (c.op == StaffUsersAction.add || c.op == StaffUsersAction.edit) {
        if (c.id == s.session.id) {
          throw const StaffError('لا تعدّل دور حسابك الحالي');
        }
        if ((await s.rows('SELECT id FROM staff_roles WHERE id=?', [
          c.role,
        ])).isEmpty) {
          throw const StaffError('اختر الدور');
        }
        if ((await s.rows('SELECT id FROM staff_users WHERE name=? AND id<>?', [
          c.name.trim(),
          c.id,
        ])).isNotEmpty) {
          throw const StaffError('اسم الدخول مستخدم');
        }
        if (c.op == StaffUsersAction.add) {
          await s.sql(
            'INSERT INTO staff_users(name,secret,role) VALUES(?,?,?)',
            [c.name.trim(), hash!, c.role],
          );
        } else {
          await s.sql(
            'UPDATE staff_users SET name=?,role=?,active=?,rev=rev+1 WHERE id=?',
            [c.name.trim(), c.role, c.active ? 1 : 0, c.id],
          );
        }
        await s.log(
          'user_${c.op.name}',
          'المستخدم ${c.name.trim()} • الدور ${c.role} • نشط ${c.active}',
        );
      }
      return (await s.rows(
        'SELECT id,name,role,active,0 AS choice FROM staff_users UNION ALL SELECT id,name,id,1,1 FROM staff_roles ORDER BY choice,name',
      )).map(StaffUsersModel.new).toList();
    });
  }
}
