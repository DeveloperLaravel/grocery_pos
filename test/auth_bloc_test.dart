import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/auth/domain/entities/auth_user.dart';
import 'package:grocery_pos/features/auth/domain/entities/auth_status.dart';
import 'package:grocery_pos/features/auth/domain/repositories/auth_repository.dart';
import 'package:grocery_pos/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:grocery_pos/features/auth/domain/usecases/login.dart';
import 'package:grocery_pos/features/auth/domain/usecases/logout.dart';
import 'package:grocery_pos/features/auth/domain/usecases/create_manager.dart';
import 'package:grocery_pos/features/auth/domain/usecases/change_password.dart';
import 'package:grocery_pos/features/auth/domain/usecases/get_auth_status.dart';

class _Repository extends Fake implements AuthRepository {
  int calls = 0;
  final pending = Completer<AuthStatus>();
  @override
  Future<AuthStatus> login(String name, String password) {
    calls++;
    return pending.future;
  }

  @override
  Future<AuthStatus> logout() async =>
      const AuthStatus.signedOut(auditFailed: true);
}

void main() {
  test(
    'duplicate login is dropped and audit failure never retains the user',
    () async {
      final repo = _Repository();
      final bloc = StaffAuthBloc(
        GetAuthStatus(repo),
        Login(repo),
        Logout(repo),
        CreateManager(repo),
        ChangePassword(repo),
      );
      addTearDown(bloc.close);
      const event = StaffAuthEvent.login('owner', 'temporary-password');
      expect(event.toString(), isNot(contains('temporary-password')));
      bloc
        ..add(event)
        ..add(event);
      await Future<void>.delayed(Duration.zero);
      expect(repo.calls, 1);
      final signedIn = bloc.stream.firstWhere((s) => !s.busy);
      repo.pending.complete(const AuthStatus.signedIn(AuthUser('owner', true)));
      expect((await signedIn).status!.user!.admin, isTrue);
      final signedOut = bloc.stream.firstWhere((s) => !s.busy);
      bloc.add(const StaffAuthEvent.logout());
      final result = await signedOut;
      expect(result.status!.user, isNull);
      expect(result.error, isNotNull);
      expect(result.destination, '/staff-login');
    },
  );
}
