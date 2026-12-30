import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/developer_license.dart';

import '../../domain/usecases/activate_developer.dart';
part 'developer_activation_bloc.freezed.dart';

enum DeveloperActivationEvent { check, importFile }

@freezed
abstract class DeveloperActivationState with _$DeveloperActivationState {
  const factory DeveloperActivationState({
    String? fingerprint,
    String? error,
    @Default(false) bool busy,
    @Default(false) bool activated,
  }) = _DeveloperActivationState;
}

@injectable
class DeveloperActivationBloc
    extends Bloc<DeveloperActivationEvent, DeveloperActivationState> {
  final ActivateDeveloper _activate;
  DeveloperActivationBloc(this._activate)
    : super(const DeveloperActivationState()) {
    on<DeveloperActivationEvent>(_check);
  }
  Future<void> _check(
    DeveloperActivationEvent event,
    Emitter<DeveloperActivationState> emit,
  ) async {
    if (state.busy || state.activated) return;
    emit(state.copyWith(busy: true, error: null));
    String? id = state.fingerprint;
    try {
      id ??= await _activate.fingerprint();
      if (emit.isDone || isClosed) return;
      emit(state.copyWith(fingerprint: id));
      final ok = await _activate(
        pick: event == DeveloperActivationEvent.importFile,
      );
      if (!isClosed && !emit.isDone) {
        emit(DeveloperActivationState(fingerprint: id, activated: ok));
      }
    } catch (e) {
      if (!isClosed && !emit.isDone) {
        emit(
          DeveloperActivationState(
            fingerprint: id,
            error: e is ActivationFailure
                ? e.message
                : 'تعذر التحقق من ترخيص المطور. تحقق من الملف وأعد المحاولة.',
          ),
        );
      }
    }
  }
}
