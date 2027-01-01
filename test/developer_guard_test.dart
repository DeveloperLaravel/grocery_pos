import 'package:grocery_pos/core/widgets/store_sidebar.dart';
import 'package:grocery_pos/features/store_launch/domain/entities/workspace.dart';
import 'package:grocery_pos/features/store_launch/presentation/bloc/launch_bloc.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/core/staff/staff_store.dart';
import 'package:grocery_pos/core/staff/staff_gate.dart';
import 'package:grocery_pos/features/store_launch/domain/repositories/workspace_repository.dart';
import 'package:grocery_pos/features/store_launch/domain/usecases/store_actions.dart';
import 'package:grocery_pos/features/backup/presentation/bloc/restore_session.dart';
import 'package:grocery_pos/features/home/presentation/bloc/history_cubit.dart';
import 'package:grocery_pos/features/home/domain/usecases/get_sales_history.dart';
import 'package:grocery_pos/app/app.dart';
import 'package:grocery_pos/core/settings/app_settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_pos/features/home/presentation/pages/home_page.dart';
import 'package:grocery_pos/features/home/presentation/bloc/home_bloc.dart';
import 'package:grocery_pos/features/home/domain/usecases/get_home_dashboard_usecase.dart';
import 'package:grocery_pos/features/home/domain/entities/home_dashboard.dart';
import 'package:grocery_pos/core/constants/app_constants.dart';
import 'package:grocery_pos/features/backup/data/datasources/local_backup_datasource.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show TaskEither;
import 'package:grocery_pos/core/error/failure.dart';
import 'package:grocery_pos/core/licensing/license_guard.dart';
import 'package:grocery_pos/features/licensing/domain/repositories/license_repository.dart';
import 'package:grocery_pos/features/developer/presentation/bloc/developer_cubit.dart';
import 'package:grocery_pos/features/developer/presentation/pages/developer_dashboard_page.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/app/router/app_route.dart';
import 'package:grocery_pos/core/widgets/main_shell_page.dart';
import 'dart:convert';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/developer/data/repositories/local_developer_repository.dart';
import 'package:grocery_pos/features/developer/domain/repositories/developer.dart';
import 'package:grocery_pos/features/developer/domain/usecases/load_developer_panel.dart';

class _Source implements DeveloperRepository {
  @override
  Future<PanelInfo> details(DeveloperLicense license) async => (
    license: license,
    version: '1',
    database: 'ok',
    sales: license.permissions.contains(Permission.saleOverride),
  );
  late Future<DeveloperLicense?> Function() check;
  @override
  Future<DeveloperLicense?> activate(String? document) => check();
  @override
  Future<DeveloperLicense?> verify() => check();
  @override
  Future<String> read(Permission permission) async => 'ok';
}

class _Customer extends Fake implements LicenseRepository {
  bool active = false;
  @override
  TaskEither<Failure, bool> validate() => TaskEither.right(active);
}

class _History extends Fake implements GetSalesHistory {
  @override
  Future<List<double>> call(DateTime now) async => List.filled(60, 0.0);
}

class _Dashboard extends Fake implements GetHomeDashboardUseCase {
  @override
  Future<HomeDashboard> call() async => const HomeDashboard();
}

void _expectHomeNavigation(WidgetTester tester) {
  expect(find.byType(MainShellPage), findsOneWidget);
  expect(find.byType(HomePage), findsOneWidget);
  expect(
    tester.widget<MainShellPage>(find.byType(MainShellPage)).path,
    '/home',
  );
  final sidebar = tester.widget<StoreSidebar>(find.byType(StoreSidebar));
  expect(sidebar.current.items.map((item) => item.path), contains('/home'));
}

class _Workspace extends Fake implements WorkspaceRepository {
  @override
  bool get isManager => true;
  @override
  Future<bool> isEmpty() async => false;
  @override
  Future<Workspace> inspect() async => const Workspace(
    admin: true,
    staff: 1,
    empty: false,
    canSell: true,
    hasProducts: true,
    hasStock: true,
    hasSales: true,
    terminals: [],
    desks: [],
  );
}

class _Staff extends Fake implements StaffStore {
  @override
  final session = StaffSession();
  @override
  Future<bool> refresh() async => session.id != null;
}

void main() {
  final grant = (
    fingerprint: 'device',
    issued: DateTime(2025),
    expires: DateTime(2030),
    permissions: {Permission.dashboard, Permission.saleOverride},
  );
  test('startup and direct routes enforce separate licenses', () async {
    final customer = _Customer();
    final source = _Source()..check = () async => null;
    final guard = LicenseGuard(customer, DeveloperGuard(source));
    expect(
      await guard.redirect('/splash'),
      const bool.fromEnvironment('DEVELOPER_BUILD')
          ? '/developer/activate'
          : '/license/activate',
    );
    expect(
      await guard.redirect('/developer'),
      const bool.fromEnvironment('DEVELOPER_BUILD')
          ? '/developer/activate'
          : '/license/activate',
    );
    customer.active = true;
    expect(
      await guard.redirect('/splash'),
      const bool.fromEnvironment('DEVELOPER_BUILD')
          ? '/developer/activate'
          : '/home',
    );
    expect(
      await guard.redirect('/developer'),
      const bool.fromEnvironment('DEVELOPER_BUILD')
          ? '/developer/activate'
          : '/license/activate',
    );
    const dev = bool.fromEnvironment('DEVELOPER_BUILD');
    expect(
      AppConstants.databaseName,
      dev ? 'grocery_pos_developer_test' : 'grocery_pos',
    );
    expect(LocalBackupDataSource.databaseName, AppConstants.databaseName);
    source.check = () async => grant;
    expect(await guard.redirect('/splash'), dev ? '/developer' : '/home');
    customer.active = false;
    for (final path in [
      '/home',
      '/pos',
      '/products',
      '/reports',
      '/inventory',
      '/settings',
    ]) {
      expect(await guard.redirect(path), dev ? isNull : '/license/activate');
    }
    expect(await guard.canUseLicensedFeatures(), dev);
    if (dev) {
      customer.active = true;
      source.check = () async => (
        fingerprint: grant.fingerprint,
        issued: grant.issued,
        expires: grant.expires,
        permissions: {Permission.dashboard},
      );
      expect(await guard.redirect('/home'), '/developer');
      expect(await guard.redirect('/pos'), '/developer');
      expect(await guard.canUseLicensedFeatures(), isFalse);
      customer.active = false;
    }
    source.check = () async => null;
    expect(
      await guard.redirect('/pos'),
      const bool.fromEnvironment('DEVELOPER_BUILD')
          ? '/developer/activate'
          : '/license/activate',
    );
  });
  testWidgets(
    'client omits developer route and developer can return from the dashboard',
    (tester) async {
      addTearDown(resetDependencies);
      final dev = DeveloperGuard(_Source()..check = () async => grant);
      getIt.registerSingleton(RestoreSession());
      final staff = _Staff()..session.set(1, 1, true, []);
      getIt.registerSingleton<StaffStore>(staff);
      getIt.registerSingleton(StaffGate(staff));
      getIt.registerSingleton(StoreActions(_Workspace()));
      getIt.registerFactory(() => LaunchBloc(getIt<StoreActions>()));
      getIt.registerSingleton(dev);
      const enabled = bool.fromEnvironment('DEVELOPER_BUILD');
      getIt.registerSingleton(
        LicenseGuard(_Customer()..active = !enabled, dev),
      );
      getIt.registerFactory(() => DeveloperCubit(LoadDeveloperPanel(dev)));
      getIt.registerFactory(() => HomeBloc(_Dashboard()));
      getIt.registerFactory(() => HistoryCubit(_History()));
      final route = AppRouter.router.configuration.findMatch(
        Uri.parse('/developer'),
      );
      expect(route.isError, !enabled);
      if (!enabled) {
        expect(route.matches, isEmpty);
      }
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1500, 1000);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      getIt.registerSingleton(
        AppSettingsController(await SharedPreferences.getInstance()),
      );
      await tester.pumpWidget(const GroceryApp());
      await tester.pumpAndSettle();
      if (!enabled) {
        _expectHomeNavigation(tester);
        expect(find.text('العودة إلى لوحة المطور'), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
        return;
      }
      expect(find.byType(DeveloperPanelPage), findsOneWidget);
      expect(find.byType(MainShellPage), findsNothing);
      expect(staff.session.id, isNull);
      // Simulate a signed-in manager for the return navigation test.
      staff.session.set(1, 1, true, []);
      await tester.tap(find.text('الدخول إلى نظام المبيعات للاختبار'));
      await tester.pumpAndSettle();
      _expectHomeNavigation(tester);
      await tester.tap(find.text('العودة إلى لوحة المطور'));
      await tester.pumpAndSettle();
      expect(find.byType(DeveloperPanelPage), findsOneWidget);
      expect(find.byType(MainShellPage), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  test(
    'signed developer access is device, time and permission limited',
    () async {
      final algorithm = Ed25519();
      final pair = await algorithm.newKeyPair();
      final key = base64Encode((await pair.extractPublicKey()).bytes);
      final claims = {
        'type': 'grocery-pos/developer/v1',
        'issued': 10,
        'expires': 20,
        'fingerprint': 'a',
        'permissions': ['dashboard', 'device'],
      };
      List<int> payload() => utf8.encode(jsonEncode(claims));
      final signature = await algorithm.sign(payload(), keyPair: pair);
      String envelope() => jsonEncode({
        'payload': base64Encode(payload()),
        'signature': base64Encode(signature.bytes),
      });
      var document = envelope();
      var device = 'a';
      var time = 10;
      final source = _Source()
        ..check = () => LocalDeveloperRepository.verifyDocument(
          document,
          key,
          () async => device,
          () async => DateTime.fromMillisecondsSinceEpoch(time),
        );
      final guard = DeveloperGuard(source);
      expect(await guard.allows(Permission.device), isTrue);
      expect(await guard.allows(Permission.saleOverride), isFalse);
      device = 'b';
      expect(await guard.access(), isEmpty);
      device = 'a';
      time = 20;
      expect(await guard.access(), isEmpty);
      time = 9;
      expect(await guard.access(), isEmpty);
      time = 11;
      claims['permissions'] = ['dashboard', 'saleOverride'];
      document = envelope();
      expect(await guard.access(), isEmpty);
      for (document in ['{"role":"developer"}', '{', '']) {
        expect(await guard.access(), isEmpty);
      }
      source.check = () async => throw StateError('clock rollback');
      await expectLater(guard.inspect(Permission.device), throwsStateError);
    },
  );
}
