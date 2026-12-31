import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:grocery_pos/core/staff/access.dart';
import 'package:grocery_pos/features/master_data/products/domain/usecases/manage_catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/usecases/manage_groups.dart';
import 'package:grocery_pos/features/master_data/products/domain/usecases/prepare_entry.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/entry_cubit.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/entry_factory.dart';

class _Catalog extends Fake implements ManageCatalog {}
class _Groups extends Fake implements ManageGroups {}

void main() {
  for (final generated in [false, true]) {
    test('Editor owns a fresh cubit, generated registrations = $generated', () async {
      final services = GetIt.asNewInstance();
      final catalog = _Catalog();
      final groups = _Groups();
      final session = StaffSession();
      services.registerSingleton<ManageCatalog>(catalog);
      services.registerSingleton<ManageGroups>(groups);
      services.registerSingleton<StaffSession>(session);
      var calls = 0;
      if (generated) {
        services.registerLazySingleton<PrepareEntry>(() => const PrepareEntry());
        services.registerFactory<EntryCubit>(() {
          calls++;
          return EntryCubit(services<PrepareEntry>(),catalog,groups,session);
        });
      }
      final first = createEditorCubit(services);
      await first.close();
      final next = createEditorCubit(services);
      expect(next, isNot(same(first)));
      expect(next.isClosed, isFalse);
      expect(next.session, same(session));
      expect(services.isRegistered<EntryCubit>(), generated);
      expect(calls, generated ? 2 : 0);
      await next.close();
      await services.reset();
    });
  }
}
