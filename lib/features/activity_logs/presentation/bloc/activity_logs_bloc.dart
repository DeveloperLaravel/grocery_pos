import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/activity_logs.dart';
import '../../domain/usecases/manage_activity_logs.dart';
import '../../../../core/staff/access.dart';
part 'activity_logs_bloc.freezed.dart';

@freezed
abstract class StaffActivityLogsEvent with _$StaffActivityLogsEvent {
  const factory StaffActivityLogsEvent.run(StaffActivityLogsRequest request) =
      _Run;
}

@freezed
abstract class StaffActivityLogsState with _$StaffActivityLogsState {
  const factory StaffActivityLogsState({
    @Default(false) bool busy,
    @Default(<StaffActivityLogsItem>[]) List<StaffActivityLogsItem> items,
    String? error,
    String? done,
  }) = _Ready;
}

@injectable
class StaffActivityLogsBloc
    extends Bloc<StaffActivityLogsEvent, StaffActivityLogsState> {
  StaffActivityLogsBloc(ManageStaffActivityLogs run)
    : super(const StaffActivityLogsState()) {
    on<StaffActivityLogsEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, done: null));
      try {
        final result = await run(event.request);
        emit(StaffActivityLogsState(items: result, done: event.request.op));
      } on StaffError catch (e) {
        emit(state.copyWith(busy: false, error: e.message));
      } catch (_) {
        emit(
          state.copyWith(
            busy: false,
            error:
                'تعذر إتمام العملية. تحقق من الترخيص والبيانات ثم أعد المحاولة',
          ),
        );
      }
    });
  }
}
