class StaffPermissionsModel {
  final int id;
  final String name;
  final String codes;
  StaffPermissionsModel(Map<String, Object?> row)
    : id = row['id'] as int,
      name = row['name'] as String,
      codes = row['codes'] as String;
}
