import 'package:injectable/injectable.dart';
import '../entities/auth.dart';
import '../repositories/auth_repository.dart';
import '../../../../core/staff/access.dart';

@injectable
class ManageStaffAuth {
  final StaffAuthRepository repo;
  ManageStaffAuth(this.repo);
  Future<List<StaffAuthItem>> call(StaffAuthRequest c) {
    if (const {'login', 'setup', 'edit', 'add'}.contains(c.op) &&
        (c.name.trim().isEmpty || c.name.length > 64)) {
      throw const StaffError('أدخل اسمًا من 1 إلى 64 حرفًا');
    }
    if (c.op == 'edit' && c.id <= 0) throw const StaffError('رقم غير صحيح');
    return repo.execute(c);
  }
}
