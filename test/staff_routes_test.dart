import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:grocery_pos/app/router/app_route.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Staff entry and account routes registered outside the store shell', () {
    final router = AppRouter.router;
    addTearDown(router.dispose);
    final routes = router.configuration.routes.whereType<GoRoute>();
    for (final path in const [
      '/staff-login',
      '/staff',
      '/staff/users',
      '/staff/roles',
      '/staff/permissions',
      '/staff/logs',
    ]) {
      final found = routes.where((route) => route.path == path);
      expect(found, hasLength(1), reason: path);
      expect(found.single.builder, isNotNull, reason: path);
    }
  });
}
