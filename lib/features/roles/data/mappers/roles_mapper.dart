import '../../domain/entities/roles.dart';
import '../models/roles_model.dart';

extension StaffRolesMapping on StaffRolesModel {
  StaffRolesItem domain() => StaffRolesItem(
    row['id'] as int,
    row['name'] as String,
    row['total'] as int,
  );
}
