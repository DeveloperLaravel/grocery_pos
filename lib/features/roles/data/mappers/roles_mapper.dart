import '../../domain/entities/roles.dart';
import '../models/roles_model.dart';

extension StaffRolesMapping on StaffRolesModel {
  StaffRolesItem domain() => StaffRolesItem(id, name, total);
}
