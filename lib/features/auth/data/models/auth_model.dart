class AuthModel {
  final String? name;
  final bool first, admin, auditFailed;
  const AuthModel({
    this.name,
    this.first = false,
    this.admin = false,
    this.auditFailed = false,
  });
}
