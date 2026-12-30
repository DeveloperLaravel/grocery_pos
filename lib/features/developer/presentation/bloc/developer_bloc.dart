import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/developer_license.dart';

import 'dart:async';
import 'package:flutter/widgets.dart';
import '../../domain/usecases/load_developer_panel.dart';
part 'developer_bloc.freezed.dart';

@freezed
abstract class DeveloperEvent with _$DeveloperEvent {
  const factory DeveloperEvent({
    Permission? section,
    bool? compact,
    DeveloperDestination? destination,
  }) = _DeveloperEvent;
}

@freezed
abstract class DeveloperState with _$DeveloperState {
  const factory DeveloperState({
    PanelInfo? info,
    @Default(<Permission>[]) List<Permission> sections,
    Permission? selected,
    String? result,
    @Default(true) bool loading,
    @Default(false) bool denied,
    @Default(false) bool compact,
    DeveloperDestination? destination,
  }) = _DeveloperState;
}

@injectable
class DeveloperBloc extends Bloc<DeveloperEvent, DeveloperState>
    with WidgetsBindingObserver {
  final LoadDeveloperPanel _load;
  Timer? _expiry;
  int _generation = 0;
  DeveloperBloc(this._load) : super(const DeveloperState()) {
    on<DeveloperEvent>(_handle);
    WidgetsBinding.instance.addObserver(this);
  }
  void refresh([Permission? section, bool? compact]) =>
      add(DeveloperEvent(section: section, compact: compact));
  void open(DeveloperDestination target) =>
      add(DeveloperEvent(section: state.selected, destination: target));
  @override
  // ignore: avoid_renaming_method_parameters
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    if (lifecycle == AppLifecycleState.resumed && !isClosed) {
      refresh(state.selected);
    }
  }

  Future<void> _handle(DeveloperEvent e, Emitter<DeveloperState> emit) async {
    final id = ++_generation;
    bool stale() => isClosed || emit.isDone || _generation != id;
    final compact = e.compact ?? state.compact;
    emit(
      state.copyWith(
        loading: true,
        selected: e.section,
        destination: null,
        result: null,
      ),
    );
    if (e.destination != null) {
      final allowed = await _load.mayOpen(e.destination!);
      if (stale()) return;
      if (allowed &&
          state.info != null &&
          state.info!.license.expires.isAfter(DateTime.now())) {
        emit(state.copyWith(loading: false, destination: e.destination));
        return;
      }
    }
    final data = await _load(e.section, compact);
    if (stale()) return;
    _expiry?.cancel();
    final remaining = data?.info.license.expires.difference(DateTime.now());
    if (data == null || remaining == null || remaining <= Duration.zero) {
      emit(const DeveloperState(loading: false, denied: true));
      return;
    }
    _expiry = Timer(remaining, () {
      if (!isClosed) refresh(state.selected);
    });
    emit(
      DeveloperState(
        info: data.info,
        sections: data.sections,
        selected: data.selected,
        compact: data.compact,
        result: data.result,
        loading: false,
      ),
    );
  }

  @override
  Future<void> close() {
    _generation++;
    _expiry?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }
}
