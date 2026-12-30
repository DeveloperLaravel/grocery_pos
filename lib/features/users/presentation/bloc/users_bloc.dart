import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/users.dart';
import '../../domain/usecases/manage_users.dart';
import '../../../../core/staff/access.dart';
part 'users_bloc.freezed.dart';

@freezed
abstract class StaffUsersEvent with _$StaffUsersEvent {
  const factory StaffUsersEvent.run(StaffUsersRequest request) = _Run;
}

@freezed
abstract class StaffUsersState with _$StaffUsersState {
  const factory StaffUsersState({
    @Default(false) bool busy,
    @Default(<StaffUsersItem>[]) List<StaffUsersItem> items,
    String? error,
    String? done,
  }) = _Ready;
}

@injectable
class StaffUsersBloc extends Bloc<StaffUsersEvent, StaffUsersState> {
  StaffUsersBloc(ManageStaffUsers run) : super(const StaffUsersState()) {
    on<StaffUsersEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, done: null));
      try {
        final result = await run(event.request);
        emit(StaffUsersState(items: result, done: event.request.op));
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
