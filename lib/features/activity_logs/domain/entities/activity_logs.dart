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

enum StaffActivityLogsAction { load }

class StaffActivityLogsRequest {
  final StaffActivityLogsAction op;
  final String name;
  const StaffActivityLogsRequest(this.op, {this.name = ''});
  @override
  String toString() => 'StaffActivityLogsRequest($op)';
}
