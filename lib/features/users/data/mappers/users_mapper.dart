import '../../domain/entities/users.dart';
import '../models/users_model.dart';

extension StaffUsersMapping on StaffUsersModel {
  StaffUsersItem domain() => StaffUsersItem(
    row['id'] as int,
    row['name'] as String,
    row['role'] as int,
    row['active'] == 1,
    row['choice'] == 1,
  );
}
