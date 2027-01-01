class StaffRolesItem {
  final int id;
  final String name;
  final int total;
  const StaffRolesItem(this.id, this.name, this.total);
}

enum StaffRolesAction { load, add, edit }

class StaffRolesRequest {
  final StaffRolesAction op;
  final String name;
  final int id;

  const StaffRolesRequest(this.op, {this.name = '', this.id = 0});
  @override
  String toString() => 'StaffRolesRequest($op)';
}
