class StaffPermissionsItem {
  final int id;
  final String name;
  final String codes;
  const StaffPermissionsItem(this.id, this.name, this.codes);
}

class StaffPermissionsRequest {
  final String op, name;
  final int id, role;
  final bool active;
  const StaffPermissionsRequest(
    this.op, {
    this.name = '',
    this.id = 0,
    this.role = 0,
    this.active = true,
  });
  @override
  String toString() => 'StaffPermissionsRequest($op)';
}
