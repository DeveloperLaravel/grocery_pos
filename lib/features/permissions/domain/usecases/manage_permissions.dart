import 'package:injectable/injectable.dart';
import '../entities/permissions.dart';
import '../repositories/permissions_repository.dart';

@lazySingleton
class ManageStaffPermissions {
  final StaffPermissionsRepository repo;
  ManageStaffPermissions(this.repo);
  Future<List<StaffPermissionsItem>> call(StaffPermissionsRequest c) {
    return repo.execute(c);
  }
}
