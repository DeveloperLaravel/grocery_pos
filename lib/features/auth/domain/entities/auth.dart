class StaffAuthItem {
  final bool first;
  final String name;
  final bool admin;
  const StaffAuthItem(this.first, this.name, this.admin);
}

class StaffAuthRequest {
  final String op, name;
  final int id, role;
  final bool active;
  final String password, next;
  const StaffAuthRequest(
    this.op, {
    this.name = '',
    this.id = 0,
    this.role = 0,
    this.active = true,
    this.password = '',
    this.next = '',
  });
  @override
  String toString() => 'StaffAuthRequest($op)';
}
