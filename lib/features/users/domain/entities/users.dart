class StaffUsersItem {
  final int id;
  final String name;
  final int role;
  final bool active;
  final bool choice;
  const StaffUsersItem(this.id, this.name, this.role, this.active, this.choice);
}

enum StaffUsersAction { load, add, edit }

class StaffUsersRequest {
  final StaffUsersAction op;
  final String name;
  final int id, role;
  final bool active;
  final String password;
  const StaffUsersRequest(
    this.op, {
    this.name = '',
    this.id = 0,
    this.role = 0,
    this.active = true,
    this.password = '',
  });
  @override
  String toString() => 'StaffUsersRequest($op)';
}
