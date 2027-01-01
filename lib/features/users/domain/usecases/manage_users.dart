import '../../../auth/domain/usecases/credentials.dart';
import 'package:injectable/injectable.dart';
import '../entities/users.dart';
import '../repositories/users_repository.dart';
import '../../../../core/staff/access.dart';

@lazySingleton
class ManageStaffUsers {
  final StaffUsersRepository repo;
  ManageStaffUsers(this.repo);
  Future<List<StaffUsersItem>> call(StaffUsersRequest c) {
    if ((c.op == StaffUsersAction.add || c.op == StaffUsersAction.edit) &&
        (c.name.trim().isEmpty || c.name.length > 64)) {
      throw const StaffError('أدخل اسمًا من 1 إلى 64 حرفًا');
    }
    if (c.op == StaffUsersAction.edit && c.id <= 0) {
      throw const StaffError('رقم غير صحيح');
    }
    if (c.op == StaffUsersAction.add) validatePassword(c.password);
    return repo.execute(c);
  }
}
