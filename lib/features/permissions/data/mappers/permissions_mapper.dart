import '../../domain/entities/permissions.dart';
import '../models/permissions_model.dart';

extension StaffPermissionsMapping on StaffPermissionsModel {
  StaffPermissionsItem domain() => StaffPermissionsItem(
    id,
    name,
    codes.split(',').where((code) => code.isNotEmpty).toSet(),
  );
}
