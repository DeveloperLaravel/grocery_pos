import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/manage_device_options.dart';
import '../../domain/repositories/device_preferences.dart';

typedef OptionChange = ({DisplayOption option, bool value});

enum SaveOptionStatus { idle, writing, failed }

class DeviceOptionsBloc extends Bloc<OptionChange, SaveOptionStatus> {
  final Future<DeviceInfo> info;
  DeviceOptionsBloc(ManageDeviceOptions options)
    : info = options.info(),
      super(SaveOptionStatus.idle) {
    on<OptionChange>((event, emit) async {
      if (state == SaveOptionStatus.writing) {
        return;
      }
      emit(SaveOptionStatus.writing);
      try {
        await options.change(event.option, event.value);
        emit(SaveOptionStatus.idle);
      } catch (_) {
        emit(SaveOptionStatus.failed);
      }
    });
  }
}
