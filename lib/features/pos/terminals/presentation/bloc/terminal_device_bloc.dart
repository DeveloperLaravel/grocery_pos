import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/terminal_device.dart';
import '../../domain/usecases/get_terminal_by_device_id.dart';
import 'terminal_device_state.dart';

class DetectTerminalDevice {
  final int? editingId;
  final String? savedId;
  const DetectTerminalDevice({this.editingId, this.savedId});
}

@injectable
class TerminalDeviceBloc
    extends Bloc<DetectTerminalDevice, TerminalDeviceState> {
  TerminalDeviceBloc(TerminalDeviceSource source, GetTerminalByDeviceId find)
    : super(const TerminalDeviceState()) {
    on<DetectTerminalDevice>((event, emit) async {
      if (state.loading) return;
      emit(const TerminalDeviceState(loading: true));
      try {
        final d = await source.read().timeout(const Duration(seconds: 9));
        if (event.editingId != null &&
            (d.id.isEmpty || event.savedId != d.id)) {
          emit(
            const TerminalDeviceState(
              message: 'تم الاحتفاظ ببيانات الجهاز المسجّل لأن معرّفه لا يطابق هذا التثبيت.',
            ),
          );
          return;
        }
        if (d.id.isEmpty) {
          emit(
            TerminalDeviceState(
              device: d,
              blocked: true,
              message:
                  'تعذر حفظ معرّف الجهاز. أعد المحاولة أو اختر الإدخال اليدوي.',
            ),
          );
          return;
        }
        final result = await find(d.id).timeout(const Duration(seconds: 5));
        result.fold(
          (_) => emit(
            TerminalDeviceState(
              device: d,
              blocked: true,
              message: 'تعذر التحقق من تسجيل الجهاز. أعد المحاولة.',
            ),
          ),
          (existing) {
            if (existing != null && existing.id != event.editingId) {
              emit(
                TerminalDeviceState(
                  device: d,
                  blocked: true,
                  message:
                      'هذا الجهاز مسجّل بالفعل باسم ${existing.name} (${existing.terminalCode}). افتح نقطة البيع المسجّلة.',
                ),
              );
              return;
            }
            emit(
              TerminalDeviceState(
                device: d,
                message: d.name.isEmpty || d.version.isEmpty
                    ? 'بعض البيانات غير متاحة. أكمل الحقول الناقصة يدويًا.'
                    : null,
              ),
            );
          },
        );
      } catch (_) {
        emit(
          const TerminalDeviceState(
            message: 'تعذر قراءة بيانات الجهاز. أعد المحاولة أو أدخلها يدويًا.',
            blocked: true,
          ),
        );
      }
    });
  }
}
