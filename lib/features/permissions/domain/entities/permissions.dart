class StaffPermissionsItem {
  final int id;
  final String name;
  final Set<String> codes;
  bool get protected => id == 1;
  bool allows(String code) => protected || codes.contains(code);
  const StaffPermissionsItem(this.id, this.name, this.codes);
}

enum StaffPermissionsAction { load, grant }

class StaffPermissionsRequest {
  final StaffPermissionsAction op;
  final String name;
  final int id;
  final bool active;
  const StaffPermissionsRequest(
    this.op, {
    this.name = '',
    this.id = 0,

    this.active = true,
  });
  @override
  String toString() => 'StaffPermissionsRequest($op)';
}
