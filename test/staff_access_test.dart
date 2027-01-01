import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/core/staff/staff_store.dart';
import 'package:grocery_pos/core/staff/staff_gate.dart';
import 'package:grocery_pos/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:grocery_pos/features/users/data/datasources/users_source.dart';
import 'package:grocery_pos/features/users/domain/entities/users.dart';
import 'package:grocery_pos/features/roles/data/datasources/roles_source.dart';
import 'package:grocery_pos/features/roles/domain/entities/roles.dart';
import 'package:grocery_pos/features/permissions/data/datasources/permissions_source.dart';
import 'package:grocery_pos/features/permissions/domain/entities/permissions.dart';

class _BrokenAudit extends StaffStore {
  _BrokenAudit(super.db, super.session);
  @override
  Future<void> log(String action, String info, {int? actor}) async =>
      throw StateError('audit unavailable');
}

void main() {
  test(
    'first manager, lock, password rotation, lost audit and disabled account',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final store = StaffStore(db, StaffSession());
      final auth = AuthLocalDataSource(store);
      const secret = 'testing-one-1234', next = 'testing-two-4567';
      final denied = throwsA(isA<StaffError>());
      expect((await auth.status()).first, isTrue);
      final setup = auth.createManager('Owner', secret);
      await expectLater(auth.createManager('Other', secret), denied);
      await setup;
      await auth.logout();
      await expectLater(auth.createManager('Other', secret), denied);
      for (var i = 0; i < 5; i++) {
        await expectLater(auth.login('Owner', 'bad'), denied);
      }
      await expectLater(auth.login('Owner', secret), denied);
      await store.sql('UPDATE staff_users SET until_ms=0');
      expect((await auth.login('Owner', secret)).admin, isTrue);
      await auth.changePassword(secret, next);
      expect(store.session.id, isNull);
      await expectLater(auth.login('Owner', secret), denied);
      await auth.login('Owner', next);
      final broken = AuthLocalDataSource(_BrokenAudit(db, store.session));
      expect((await broken.logout()).auditFailed, isTrue);
      expect(store.session.id, isNull);
      await auth.login('Owner', next);
      await store.sql('UPDATE staff_users SET rev=rev+1');
      expect((await auth.status()).name, isNull);
      await store.sql('UPDATE staff_users SET active=0');
      await expectLater(auth.login('Owner', next), denied);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
  test(
    'setup, protected manager, role, sign out, employee access and revocation',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final s = StaffStore(db, StaffSession());
      final gate = StaffGate(s);
      final auth = AuthLocalDataSource(s);
      expect(await gate.redirect('/home'), '/staff-login');
      await auth.createManager('owner', 'test-only-owner-987');
      expect(s.session.admin, isTrue);
      final users = StaffUsersSource(s);
      await expectLater(
        users.execute(
          const StaffUsersRequest(
            StaffUsersAction.edit,
            id: 1,
            name: 'owner',
            role: 1,
            active: false,
          ),
        ),
        throwsA(isA<StaffError>()),
      );
      await StaffRolesSource(
        s,
      ).execute(const StaffRolesRequest(StaffRolesAction.add, name: 'cashier'));
      await StaffPermissionsSource(s).execute(
        const StaffPermissionsRequest(
          StaffPermissionsAction.grant,
          id: 2,
          name: 'pos',
        ),
      );
      await users.execute(
        const StaffUsersRequest(
          StaffUsersAction.add,
          role: 2,
          name: 'Ali',
          password: 'test-only-staff-654',
        ),
      );
      await auth.logout();
      await auth.login('Ali', 'test-only-staff-654');
      expect(await gate.redirect('/pos'), isNull);
      expect(await gate.redirect('/manage/reports'), '/staff');
      await expectLater(
        users.execute(const StaffUsersRequest(StaffUsersAction.load)),
        throwsA(isA<StaffError>()),
      );
      await s.sql('DELETE FROM staff_grants');
      expect(await gate.redirect('/pos'), '/staff');
      await s.sql('UPDATE staff_users SET active=0 WHERE id=2');
      expect(await gate.redirect('/home'), '/staff-login');
      expect(
        await s.rows("SELECT id FROM audit_logs WHERE entity_type='staff'"),
        isNotEmpty,
      );
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
