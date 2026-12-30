import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/core/staff/staff_store.dart';
import 'package:grocery_pos/core/staff/staff_gate.dart';
import 'package:grocery_pos/features/auth/data/datasources/auth_source.dart';
import 'package:grocery_pos/features/auth/domain/entities/auth.dart';
import 'package:grocery_pos/features/users/data/datasources/users_source.dart';
import 'package:grocery_pos/features/users/domain/entities/users.dart';
import 'package:grocery_pos/features/roles/data/datasources/roles_source.dart';
import 'package:grocery_pos/features/roles/domain/entities/roles.dart';
import 'package:grocery_pos/features/permissions/data/datasources/permissions_source.dart';
import 'package:grocery_pos/features/permissions/domain/entities/permissions.dart';

void main() {
  test(
    'setup, protected manager, role, sign out, employee access and revocation',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final s = StaffStore(db, StaffSession());
      final gate = StaffGate(s);
      final auth = StaffAuthSource(s);
      expect(await gate.redirect('/home'), '/staff-login');
      await auth.execute(
        const StaffAuthRequest(
          'setup',
          name: 'owner',
          password: 'test-only-owner-987',
        ),
      );
      expect(s.session.admin, isTrue);
      final users = StaffUsersSource(s);
      await expectLater(
        users.execute(
          const StaffUsersRequest(
            'edit',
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
      ).execute(const StaffRolesRequest('add', name: 'cashier'));
      await StaffPermissionsSource(
        s,
      ).execute(const StaffPermissionsRequest('grant', id: 2, name: 'pos'));
      await users.execute(
        const StaffUsersRequest(
          'add',
          role: 2,
          name: 'Ali',
          password: 'test-only-staff-654',
        ),
      );
      await auth.execute(const StaffAuthRequest('logout'));
      await auth.execute(
        const StaffAuthRequest(
          'login',
          name: 'Ali',
          password: 'test-only-staff-654',
        ),
      );
      expect(await gate.redirect('/pos'), isNull);
      expect(await gate.redirect('/manage/reports'), '/staff');
      await expectLater(
        users.execute(const StaffUsersRequest('load')),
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
