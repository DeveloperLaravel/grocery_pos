class StaffRolesItem {
  final int id;
  final String name;
  final int total;
  const StaffRolesItem(this.id, this.name, this.total);
}

class StaffRolesRequest {
  final String op, name;
  final int id, role;
  final bool active;
  const StaffRolesRequest(
    this.op, {
    this.name = '',
    this.id = 0,
    this.role = 0,
    this.active = true,
  });
  @override
  String toString() => 'StaffRolesRequest($op)';
}
