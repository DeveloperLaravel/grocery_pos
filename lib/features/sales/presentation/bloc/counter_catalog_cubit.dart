import 'package:injectable/injectable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/counter_visual.dart';
import '../../domain/usecases/load_counter_catalog.dart';

part 'counter_catalog_cubit.freezed.dart';

@freezed
abstract class CounterCatalogState with _$CounterCatalogState {
  const factory CounterCatalogState({
    @Default(<int, CounterVisual>{}) CounterVisuals visuals,
    @Default(false) bool loading,
    @Default(false) bool failed,
  }) = _CounterCatalogState;
}

@injectable
class CounterCatalogCubit extends Cubit<CounterCatalogState> {
  final LoadCounterCatalog load;
  int _generation = 0;
  CounterCatalogCubit(this.load) : super(const CounterCatalogState());

  Future<void> start(Iterable<int> ids) async {
    final id = ++_generation;
    emit(const CounterCatalogState(loading: true));
    try {
      final data = await load(ids);
      if (!isClosed && id == _generation) {
        emit(CounterCatalogState(visuals: data));
      }
    } catch (error, stack) {
      // Optional metadata must never prevent checkout.
      if (!isClosed && id == _generation) {
        emit(const CounterCatalogState(failed: true));
        addError(error, stack);
      }
    }
  }
}
