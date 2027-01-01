import '../../domain/entities/users.dart';
import '../models/users_model.dart';

extension StaffUsersMapping on StaffUsersModel {
  StaffUsersItem domain() => StaffUsersItem(id, name, role, active, choice);
}
