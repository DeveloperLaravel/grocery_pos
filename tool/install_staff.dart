import 'dart:io';

String once(String s, String a, String b) {
  if (a.allMatches(s).length != 1) {
    throw StateError('Expected exactly one match for $a. No files changed.');
  }
  return s.replaceFirst(a, b);
}

void main() {
  final base = File.fromUri(Platform.script).parent.parent;
  if (!File('pubspec.yaml').existsSync()) {
    throw StateError('Run from Flutter project root');
  }
  final files = <String, String>{};
  for (final f in Directory(
    '${base.path}/lib',
  ).listSync(recursive: true).whereType<File>()) {
    if (!f.path.endsWith('.dart')) continue;
    files[f.path.substring(base.path.length + 1).replaceAll('\\', '/')] = f
        .readAsStringSync();
  }
  String read(String p) => File(p).readAsStringSync().replaceAll('\r\n', '\n');
  const r = 'lib/app/router/app_route.dart',
      s = 'lib/app/settings_page.dart',
      m = 'lib/core/widgets/main_shell_page.dart';
  var router = read(r);
  if (!router.contains('getIt<StaffGate>')) {
    router =
        """import '../../core/staff/staff_gate.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/users/presentation/pages/users_page.dart';
import '../../features/roles/presentation/pages/roles_page.dart';
import '../../features/permissions/presentation/pages/permissions_page.dart';
import '../../features/activity_logs/presentation/pages/activity_logs_page.dart';
${once(
          router,
          """redirect: (_, state) => getIt<LicenseGuard>().redirect(
      state.fullPath == '/developer' ? '/developer' : state.uri.path,
    ),""",
          """redirect: (_, state) async {
      final path = state.fullPath == '/developer' ? '/developer' : state.uri.path;
      final license = await getIt<LicenseGuard>().redirect(path);
      if (license != null) return license;
      return getIt<StaffGate>().redirect(path);
    },""",
        )}""";
    files[r] = once(
      router,
      "    routes: [\n      GoRoute(path: '/license',",
      """    routes: [
      GoRoute(path: '/staff-login', builder: (_, _) => const StaffAuthPage()),
      GoRoute(path: '/staff', builder: (_, _) => const StaffAuthPage()),
      GoRoute(path: '/staff/users', builder: (_, _) => const StaffUsersPage()),
      GoRoute(path: '/staff/roles', builder: (_, _) => const StaffRolesPage()),
      GoRoute(path: '/staff/permissions', builder: (_, _) => const StaffPermissionsPage()),
      GoRoute(path: '/staff/logs', builder: (_, _) => const StaffActivityLogsPage()),
      GoRoute(path: '/license',""",
    );
    files[s] = once(
      once(
        read(s),
        "Text(t('غير متاح حاليًا', 'Currently unavailable'))",
        "Text(t('الحساب والأدوار والصلاحيات', 'Account and roles'))",
      ),
      """onTap: path == 'users'
                ? null""",
      """onTap: path == 'users'
                ? () {
                    final router = GoRouter.of(context);
                    if (sheet) Navigator.of(context).pop();
                    router.go('/staff');
                  }""",
    );
    files[m] = once(
      read(m),
      """IconButton(
                                  tooltip: 'ابحث عن أمر أو قسم',""",
      """IconButton(
                                  tooltip: 'حسابي وتسجيل الخروج',
                                  icon: const Icon(Icons.account_circle_outlined),
                                  onPressed: () => context.go('/staff'),
                                ),
                                IconButton(
                                  tooltip: 'ابحث عن أمر أو قسم',""",
    );
  }
  final backup = '.staff-backup/${DateTime.now().millisecondsSinceEpoch}';
  for (final e in files.entries) {
    final target = File(e.key);
    if (!target.existsSync()) continue;
    if (read(e.key) == e.value) continue;
    if (![r, s, m].contains(e.key)) {
      throw StateError('Existing file differs: ${e.key}');
    }
    final old = File('$backup/${e.key}.bak');
    old.parent.createSync(recursive: true);
    target.copySync(old.path);
  }
  for (final e in files.entries) {
    final target = File(e.key);
    target.parent.createSync(recursive: true);
    target.writeAsStringSync(e.value);
  }
  // ignore: avoid_print
  print('Staff files installed. Changed originals in $backup');
}
