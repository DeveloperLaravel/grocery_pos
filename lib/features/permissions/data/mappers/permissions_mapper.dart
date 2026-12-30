import '../../domain/entities/permissions.dart';
import '../models/permissions_model.dart';

extension StaffPermissionsMapping on StaffPermissionsModel {
  StaffPermissionsItem domain() => StaffPermissionsItem(
    row['id'] as int,
    row['name'] as String,
    row['codes'] as String,
  );
}
