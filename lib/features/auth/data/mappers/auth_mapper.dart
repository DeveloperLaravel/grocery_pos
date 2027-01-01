import '../models/auth_model.dart';
import '../../domain/entities/auth_status.dart';
import '../../domain/entities/auth_user.dart';

extension AuthMapper on AuthModel {
  AuthStatus domain() => name == null
      ? AuthStatus.signedOut(first: first, auditFailed: auditFailed)
      : AuthStatus.signedIn(AuthUser(name!, admin));
}
