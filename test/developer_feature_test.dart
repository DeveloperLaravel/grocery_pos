import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/developer/presentation/bloc/developer_bloc.dart';
import 'package:grocery_pos/features/developer/domain/repositories/developer.dart';
import 'package:grocery_pos/features/developer/domain/usecases/load_developer_panel.dart';
import 'package:grocery_pos/features/developer/domain/usecases/activate_developer.dart';
import 'package:grocery_pos/features/developer/presentation/bloc/developer_activation_bloc.dart';
import 'package:grocery_pos/features/developer/presentation/bloc/developer_cubit.dart'
    show DeveloperCubit;

class _DeveloperRepositoryStub
    implements DeveloperRepository, DeveloperImportRepository {
  final Set<Permission> rights = {Permission.dashboard};
  int reads = 0;
  bool verificationFails = false;
  @override
  Future<String> fingerprint() async => 'test-device';
  @override
  Future<DeveloperLicense?> selectAndActivate() async => null;
  @override
  Future<DeveloperLicense?> activate(String? imported) => verify();
  @override
  Future<DeveloperLicense?> verify() async {
    if (verificationFails) throw const ActivationFailure('failed');
    return (
      fingerprint: 'test-device',
      issued: DateTime.now(),
      expires: DateTime.now().add(const Duration(hours: 1)),
      permissions: Set<Permission>.unmodifiable(rights),
    );
  }

  @override
  Future<PanelInfo> details(DeveloperLicense license) async => (
    license: license,
    version: '1',
    database: 'ok',
    sales: license.permissions.contains(Permission.saleOverride),
  );
  @override
  Future<String> read(Permission permission) async {
    reads++;
    return permission.name;
  }
}

Future<T> _next<T>(
  Stream<T> stream,
  bool Function(T) matchesState,
  String step,
) {
  return stream
      .firstWhere(matchesState)
      .timeout(
        const Duration(seconds: 5),
        onTimeout: () =>
            throw TimeoutException('No matching state during $step'),
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _DeveloperRepositoryStub repo;
  late LoadDeveloperPanel load;
  setUp(() {
    repo = _DeveloperRepositoryStub();
    load = LoadDeveloperPanel(DeveloperGuard(repo));
  });
  test('No access when validation fails', () async {
    repo.verificationFails = true;
    expect(await load(null, false), isNull);
    expect(await load.mayOpen(DeveloperDestination.sales), isFalse);
  });
  test('Unavailable sections never read the database', () async {
    final state = await load(Permission.database, true);
    if (state == null) {
      throw StateError('Dashboard access should remain available.');
    }
    expect(state.selected, isNull);
    expect(state.sections, isEmpty);
    expect(state.compact, isFalse);
    expect(repo.reads, 0);
  });
  test('Only permitted tools appear and read', () async {
    repo.rights.add(Permission.database);
    final state = await load(Permission.database, false);
    if (state == null) {
      throw StateError('Expected the authorized database section.');
    }
    expect(state.sections, [Permission.database]);
    expect(state.selected, Permission.database);
    expect(state.result, 'database');
    expect(repo.reads, 1);
  });
  test('Recheck sales permission before opening', () async {
    repo.rights.add(Permission.saleOverride);
    expect(await load.mayOpen(DeveloperDestination.sales), isTrue);
    repo.rights.remove(Permission.saleOverride);
    expect(await load.mayOpen(DeveloperDestination.sales), isFalse);
  });
  test('Cancelled import leaves activation available', () async {
    final bloc = DeveloperActivationBloc(ActivateDeveloper(repo, repo));
    addTearDown(bloc.close);

    final ready = _next<DeveloperActivationState>(
      bloc.stream,
      (s) => !s.busy,
      'cancelled file selection',
    );
    bloc.add(DeveloperActivationEvent.importFile);
    final s = await ready;
    expect(s.activated, isFalse);
    expect(s.error, isNull);
    expect(s.fingerprint, 'test-device');
    final retry = _next<DeveloperActivationState>(
      bloc.stream,
      (s) => !s.busy,
      'retry after cancellation',
    );
    bloc.add(DeveloperActivationEvent.check);
    expect((await retry).activated, isTrue);
  });
  test('Router compatibility and sales event', () async {
    repo.rights.add(Permission.saleOverride);
    final DeveloperCubit bloc = DeveloperBloc(load);
    addTearDown(bloc.close);
    final ready = _next<DeveloperState>(
      bloc.stream,
      (s) => !s.loading,
      'loading developer panel',
    );
    bloc.refresh();
    final initial = await ready;
    expect(initial.denied, isFalse);
    expect(initial.info?.sales, isTrue);
    final navigation = _next<DeveloperState>(
      bloc.stream,
      (s) => !s.loading,
      'requesting sales entry',
    );
    bloc.open(DeveloperDestination.sales);
    expect((await navigation).destination, DeveloperDestination.sales);
  });

  test(
    'Revoked sales permission prevents navigation on an open panel',
    () async {
      repo.rights.add(Permission.saleOverride);
      final bloc = DeveloperBloc(load);
      addTearDown(bloc.close);
      final ready = _next<DeveloperState>(
        bloc.stream,
        (s) => !s.loading,
        'opening panel before revocation',
      );
      bloc.refresh();
      expect((await ready).info?.sales, isTrue);
      repo.rights.remove(Permission.saleOverride);
      final checked = _next<DeveloperState>(
        bloc.stream,
        (s) => !s.loading,
        'checking revoked permission',
      );
      bloc.open(DeveloperDestination.sales);
      final result = await checked;
      expect(result.destination, isNull);
      expect(result.denied, isFalse);
      expect(result.info?.sales, isFalse);
    },
  );
}
