import '../entities/roles.dart';

abstract interface class StaffRolesRepository {
  Future<List<StaffRolesItem>> execute(StaffRolesRequest c);
}
