import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/core/staff/staff_store.dart';
import 'package:grocery_pos/core/staff/staff_gate.dart';

class _Store implements StaffStore {
  @override
  final session = StaffSession();
  @override
  Future<bool> refresh() async => session.id != null;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Store store;
  late StaffGate gate;
  setUp(() {
    store = _Store();
    gate = StaffGate(store);
  });
  test('Store startup and direct links require sign in', () async {
    expect(await gate.afterLicense('/splash', '/home'), '/staff-login');
    for (final path in ['/home', '/pos', '/staff/users', '/manage/settings']) {
      expect(await gate.afterLicense(path, null), '/staff-login');
    }
    expect(await gate.afterLicense('/staff-login', null), isNull);
  });
  test('License takes priority', () async {
    expect(
      await gate.afterLicense('/home', '/license/activate'),
      '/license/activate',
    );
    expect(
      await gate.afterLicense('/staff-login', '/license/expired'),
      '/license/expired',
    );
    expect(await gate.afterLicense('/staff-login', '/developer'), '/developer');
  });
  test('Developer panel clears previous staff session', () async {
    expect(await gate.afterLicense('/splash', '/developer'), '/developer');
    store.session.set(1, 1, true, []);
    expect(await gate.afterLicense('/home', null), isNull);
    expect(await gate.afterLicense('/staff-login', null), '/home');
    expect(await gate.afterLicense('/developer', null), isNull);
    expect(store.session.id, isNull);
    expect(await gate.afterLicense('/staff-login', null), isNull);
    expect(await gate.afterLicense('/home', null), '/staff-login');
  });
  test('Employee cannot enter account management', () async {
    store.session.set(2, 1, false, ['pos']);
    expect(await gate.afterLicense('/pos', null), isNull);
    expect(await gate.afterLicense('/staff/permissions', null), '/staff');
    expect(await gate.afterLicense('/staff', null), isNull);
  });
}
