import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/roles.dart';
import '../../domain/usecases/manage_roles.dart';
import '../../../../core/staff/access.dart';
part 'roles_bloc.freezed.dart';

@freezed
abstract class StaffRolesEvent with _$StaffRolesEvent {
  const factory StaffRolesEvent.run(StaffRolesRequest request) = _Run;
}

@freezed
abstract class StaffRolesState with _$StaffRolesState {
  const factory StaffRolesState({
    @Default(false) bool busy,
    @Default(<StaffRolesItem>[]) List<StaffRolesItem> items,
    String? error,
    String? done,
  }) = _Ready;
}

@injectable
class StaffRolesBloc extends Bloc<StaffRolesEvent, StaffRolesState> {
  StaffRolesBloc(ManageStaffRoles run) : super(const StaffRolesState()) {
    on<StaffRolesEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, done: null));
      try {
        final result = await run(event.request);
        emit(StaffRolesState(items: result, done: event.request.op));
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
