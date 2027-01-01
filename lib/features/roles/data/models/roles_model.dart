class StaffRolesModel {
  final int id;
  final String name;
  final int total;
  StaffRolesModel(Map<String, Object?> row)
    : id = row['id'] as int,
      name = row['name'] as String,
      total = row['total'] as int;
}
