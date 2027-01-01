import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/users/presentation/pages/users_page.dart';
import '../../features/roles/presentation/pages/roles_page.dart';
import '../../features/permissions/presentation/pages/permissions_page.dart';
import '../../features/activity_logs/presentation/pages/activity_logs_page.dart';

List<GoRoute> staffRoutes() => [
  GoRoute(path: '/staff-login', builder: (_, _) => const StaffAuthPage()),
  GoRoute(path: '/staff', builder: (_, _) => const StaffAuthPage()),
  GoRoute(path: '/staff/users', builder: (_, _) => const StaffUsersPage()),
  GoRoute(path: '/staff/roles', builder: (_, _) => const StaffRolesPage()),
  GoRoute(
    path: '/staff/permissions',
    builder: (_, _) => const StaffPermissionsPage(),
  ),
  GoRoute(
    path: '/staff/logs',
    builder: (_, _) => const StaffActivityLogsPage(),
  ),
];
