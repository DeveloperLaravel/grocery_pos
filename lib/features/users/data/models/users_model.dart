class StaffUsersModel {
  final int id;
  final String name;
  final int role;
  final bool active;
  final bool choice;
  StaffUsersModel(Map<String, Object?> row)
    : id = row['id'] as int,
      name = row['name'] as String,
      role = row['role'] as int,
      active = row['active'] == 1,
      choice = row['choice'] == 1;
}
