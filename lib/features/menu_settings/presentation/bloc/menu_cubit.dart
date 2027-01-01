import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/menu_order.dart';
import '../../domain/usecases/arrange_menu.dart';
part 'menu_cubit.freezed.dart';

enum MenuFailure { invalid, storage }

@freezed
abstract class MenuState with _$MenuState {
  const factory MenuState(
    MenuOrder order, {
    @Default(false) bool saving,
    MenuFailure? failure,
  }) = _MenuState;
}

@lazySingleton
class MenuCubit extends Cubit<MenuState> {
  final ArrangeMenu arrange;
  MenuCubit(this.arrange) : super(MenuState(arrange.read()));
  void dismiss() {
    if (!state.saving) emit(MenuState(state.order));
  }

  Future<void> move(int tab, int from, int gap, Set<String> available) =>
      _commit(arrange.move(state.order, tab, from, gap, available));
  Future<void> reset() => _commit(MenuOrder.defaults);
  Future<void> _commit(MenuOrder? next) async {
    if (state.saving) return;
    final saved = state.order;
    if (next == null) {
      emit(MenuState(saved, failure: MenuFailure.invalid));
      return;
    }
    emit(MenuState(saved, saving: true));
    try {
      await arrange.save(next);
      if (!isClosed) emit(MenuState(next));
    } catch (_) {
      if (!isClosed) emit(MenuState(saved, failure: MenuFailure.storage));
    }
  }

  @disposeMethod
  @override
  Future<void> close() => super.close();
}
