class StaffActivityLogsModel {
  final int id;
  final String name;
  final String action;
  final String info;
  final int stamp;
  StaffActivityLogsModel(Map<String, Object?> row)
    : id = row['id'] as int,
      name = row['name'] as String,
      action = row['action'] as String,
      info = row['info'] as String,
      stamp = row['stamp'] as int;
}
