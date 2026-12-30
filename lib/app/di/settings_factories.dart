import '../../core/settings/app_settings_controller.dart';
import '../../features/pos/terminals/domain/repositories/terminal_device.dart';
import '../../features/pos/terminals/domain/usecases/get_all_terminals.dart';
import '../../features/pos/settings/domain/usecases/resolve_print_target.dart';
import '../../features/pos/settings/presentation/bloc/print_target_bloc.dart';
import '../../features/system/synchronization/data/repositories/local_device_preferences.dart';
import '../../features/system/synchronization/domain/usecases/manage_device_options.dart';
import '../../features/system/synchronization/presentation/bloc/device_options_bloc.dart';
import 'injection.dart';

// Injectable already registers the shared dependencies. Each route owns its BLoC.
PrintTargetBloc createPrintTargetBloc() => PrintTargetBloc(
  ResolvePrintTarget(getIt<TerminalDeviceSource>(), getIt<GetAllTerminals>()),
);
DeviceOptionsBloc createDeviceOptionsBloc() => DeviceOptionsBloc(
  ManageDeviceOptions(LocalDevicePreferences(getIt<AppSettingsController>())),
);
