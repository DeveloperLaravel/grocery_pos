import '../entities/permissions.dart';

abstract interface class StaffPermissionsRepository {
  Future<List<StaffPermissionsItem>> execute(StaffPermissionsRequest c);
}
