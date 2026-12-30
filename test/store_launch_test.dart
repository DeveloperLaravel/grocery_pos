import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/core/staff/staff_store.dart';
import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';
import 'package:grocery_pos/features/store_launch/data/datasources/workspace_source.dart';
import 'package:grocery_pos/features/store_launch/data/repositories/local_workspace.dart';
import 'package:grocery_pos/features/store_launch/domain/entities/workspace.dart';
import 'package:grocery_pos/features/store_launch/domain/usecases/store_actions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Opening cash accepts millimes without rounding', () {
    expect(StoreActions.parseCash('١٢٫٣٤٥'), 12345);
    expect(StoreActions.parseCash('0'), 0);
    expect(StoreActions.parseCash('10.5'), 10500);
    for (final text in ['-1', '1.0005', '', '1e3']) {
      expect(() => StoreActions.parseCash(text), throwsA(LaunchIssue.invalidCash));
    }
  });

  test('Setup once, open one shift, resume, then reject revoked access', () async {
    SharedPreferences.setMockInitialValues({});
    final device = PosInstallation(await SharedPreferences.getInstance());
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final session = StaffSession()..set(1, 1, true, const []);
    final staff = StaffStore(db, session);
    await staff.init();
    await staff.sql("INSERT INTO staff_users(id,name,secret,role) VALUES(1,'manager','test',1)");
    final actions = StoreActions(LocalWorkspace(WorkspaceSource(staff, device)));
    final initial = await actions.load(LaunchScreen.home);
    expect(actions.needsSetup(initial), isTrue);
    const setup = (name:'متجر', phone:'', address:'', terminal:'Front', english:false);
    await actions.create(setup, initial);
    await expectLater(actions.create(setup, initial), throwsA(LaunchIssue.changed));
    final w = await actions.load(LaunchScreen.sale);
    expect(w.empty, isFalse);
    expect(w.hasSales, isFalse);
    final id = await actions.enter(w, w.desks.single, '١٠٠');
    final next = await actions.load(LaunchScreen.sale);
    expect(await actions.enter(next, actions.resume(next)!, ''), id);
    expect(await staff.rows('SELECT id FROM cashier_shifts'), hasLength(1));
    await staff.sql('UPDATE staff_users SET active=0 WHERE id=1');
    await expectLater(actions.enter(next, next.desks.single, ''), throwsA(LaunchIssue.access));
  });
}
