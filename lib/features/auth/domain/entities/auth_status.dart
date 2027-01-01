import 'auth_user.dart';

class AuthStatus {
  final AuthUser? user;
  final bool first, auditFailed;
  const AuthStatus.signedOut({this.first = false, this.auditFailed = false})
    : user = null;
  const AuthStatus.signedIn(AuthUser account)
    : user = account,
      first = false,
      auditFailed = false;
}
