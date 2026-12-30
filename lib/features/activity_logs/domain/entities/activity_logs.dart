class StaffActivityLogsItem {
  final int id;
  final String name;
  final String action;
  final String info;
  final int stamp;
  const StaffActivityLogsItem(
    this.id,
    this.name,
    this.action,
    this.info,
    this.stamp,
  );
}

class StaffActivityLogsRequest {
  final String op, name;
  final int id, role;
  final bool active;
  const StaffActivityLogsRequest(
    this.op, {
    this.name = '',
    this.id = 0,
    this.role = 0,
    this.active = true,
  });
  @override
  String toString() => 'StaffActivityLogsRequest($op)';
}
