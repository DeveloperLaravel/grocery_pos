import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/permissions.dart';
import '../../domain/usecases/manage_permissions.dart';
import '../../../../core/staff/access.dart';
part 'permissions_bloc.freezed.dart';

@freezed
abstract class StaffPermissionsEvent with _$StaffPermissionsEvent {
  const factory StaffPermissionsEvent.run(StaffPermissionsRequest request) =
      _Run;
}

@freezed
abstract class StaffPermissionsState with _$StaffPermissionsState {
  const factory StaffPermissionsState({
    @Default(false) bool busy,
    @Default(<StaffPermissionsItem>[]) List<StaffPermissionsItem> items,
    String? error,
    String? done,
  }) = _Ready;
}

@injectable
class StaffPermissionsBloc
    extends Bloc<StaffPermissionsEvent, StaffPermissionsState> {
  StaffPermissionsBloc(ManageStaffPermissions run)
    : super(const StaffPermissionsState()) {
    on<StaffPermissionsEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, done: null));
      try {
        final result = await run(event.request);
        emit(StaffPermissionsState(items: result, done: event.request.op));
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
