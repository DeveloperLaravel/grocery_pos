import '../../domain/usecases/list_terminal_stores.dart';
import '../../domain/repositories/terminal_stores.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/resolve_terminal_device.dart';
import 'terminal_device_state.dart';

export 'terminal_device_state.dart' show DetectTerminalDevice;

@injectable
class TerminalDeviceBloc
    extends Bloc<DetectTerminalDevice, TerminalDeviceState> {
  TerminalDeviceBloc(ResolveTerminalDevice resolve, ListTerminalStores stores)
    : super(const TerminalDeviceState()) {
    on<DetectTerminalDevice>((event, emit) async {
      if (state.loading) return;
      emit(const TerminalDeviceState(loading: true));
      List<TerminalStore> options = const [];
      try {
        options = await stores().timeout(const Duration(seconds: 5));
      } catch (_) {
        emit(
          const TerminalDeviceState(
            blocked: true,
            message: 'تعذر تحميل المخازن النشطة. أعد المحاولة.',
          ),
        );
        return;
      }
      try {
        final result = await resolve(
          editingId: event.editingId,
          savedId: event.savedId,
        );
        final message = switch (result.status) {
          DeviceStatus.foreign => 'تم الاحتفاظ ببيانات الجهاز المسجّل لأن معرّفه لا يطابق هذا التثبيت.',
          DeviceStatus.missingId =>
            'تعذر حفظ معرّف الجهاز. أعد المحاولة أو اختر الإدخال اليدوي.',
          DeviceStatus.lookupFailed =>
            'تعذر التحقق من تسجيل الجهاز. أعد المحاولة.',
          DeviceStatus.duplicate =>
            'هذا الجهاز مسجّل بالفعل باسم ${result.existing!.name} (${result.existing!.terminalCode}). افتح نقطة البيع المسجّلة.',
          DeviceStatus.incomplete =>
            'بعض البيانات غير متاحة. أكمل الحقول الناقصة يدويًا.',
          DeviceStatus.ready => null,
        };
        emit(
          TerminalDeviceState(
            stores: options,
            device: result.device,
            message: message,
            blocked: const {
              DeviceStatus.missingId,
              DeviceStatus.lookupFailed,
              DeviceStatus.duplicate,
            }.contains(result.status),
          ),
        );
      } catch (_) {
        emit(
          TerminalDeviceState(
            stores: options,
            message: 'تعذر قراءة بيانات الجهاز. أعد المحاولة أو أدخلها يدويًا.',
            blocked: true,
          ),
        );
      }
    });
  }
}
