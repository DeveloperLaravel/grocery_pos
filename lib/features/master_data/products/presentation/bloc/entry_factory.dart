import 'package:get_it/get_it.dart';
import 'package:grocery_pos/core/staff/access.dart';
import '../../domain/usecases/manage_catalog.dart';
import '../../domain/usecases/manage_groups.dart';
import '../../domain/usecases/prepare_entry.dart';
import 'entry_cubit.dart';

/// Each editor owns its cubit. Older generated DI graphs have the three
/// shared services but lack one or both quick-entry registrations.
EntryCubit createEditorCubit(GetIt services) {
  if (services.isRegistered<EntryCubit>() &&
      services.isRegistered<PrepareEntry>()) {
    return services<EntryCubit>();
  }
  return EntryCubit(
    services.isRegistered<PrepareEntry>()
        ? services<PrepareEntry>()
        : const PrepareEntry(),
    services<ManageCatalog>(),
    services<ManageGroups>(),
    services<StaffSession>(),
  );
}
