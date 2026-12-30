import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/auth.dart';
import '../../domain/usecases/manage_auth.dart';
import '../../../../core/staff/access.dart';
part 'auth_bloc.freezed.dart';

@freezed
abstract class StaffAuthEvent with _$StaffAuthEvent {
  const factory StaffAuthEvent.run(StaffAuthRequest request) = _Run;
}

@freezed
abstract class StaffAuthState with _$StaffAuthState {
  const factory StaffAuthState({
    @Default(false) bool busy,
    @Default(<StaffAuthItem>[]) List<StaffAuthItem> items,
    String? error,
    String? done,
  }) = _Ready;
}

@injectable
class StaffAuthBloc extends Bloc<StaffAuthEvent, StaffAuthState> {
  StaffAuthBloc(ManageStaffAuth run) : super(const StaffAuthState()) {
    on<StaffAuthEvent>((event, emit) async {
      if (state.busy) return;
      emit(state.copyWith(busy: true, error: null, done: null));
      try {
        final result = await run(event.request);
        emit(StaffAuthState(items: result, done: event.request.op));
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
