import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/workspace.dart';
import '../../domain/usecases/store_actions.dart';
part 'launch_bloc.freezed.dart';

@freezed
sealed class LaunchEvent with _$LaunchEvent {
  const factory LaunchEvent.load(LaunchScreen screen) = LoadWorkspace;
  const factory LaunchEvent.create(Setup data) = SetupStore;
  const factory LaunchEvent.enter(Desk desk, String amount) = EnterDesk;
}

@freezed
abstract class LaunchState with _$LaunchState {
  const factory LaunchState({
    Workspace? workspace,
    @Default(true) bool busy,
    @Default(false) bool wizard,
    int? shift,
    LaunchIssue? error,
  }) = _LaunchState;
}

@injectable
class LaunchBloc extends Bloc<LaunchEvent,LaunchState> {
  final StoreActions actions;
  LaunchBloc(this.actions):super(const LaunchState()) {
    on<LaunchEvent>(_run, transformer:(events, handle)=>events.asyncExpand(handle));
  }

  Future<void> _run(LaunchEvent event, Emitter<LaunchState> emit) async {
    if (state.shift != null) return;
    if (event is SetupStore && !state.wizard) return;
    final previous = state.workspace;
    emit(state.copyWith(busy:true,error:null));
    try {
      switch (event) {
        case LoadWorkspace(:final screen):
          final data = await actions.load(screen);
          final desk = screen == LaunchScreen.sale ? actions.resume(data) : null;
          final shift = desk == null ? null : await actions.enter(data,desk,'');
          emit(LaunchState(workspace:data,shift:shift,busy:false,
              wizard:screen==LaunchScreen.home && actions.needsSetup(data)));
        case SetupStore(:final data):
          if (previous==null || !state.wizard) throw LaunchIssue.changed;
          await actions.create(data,previous);
          final saved = await actions.load(LaunchScreen.home);
          if (saved.empty || saved.staff != previous.staff || !saved.admin) {
            throw LaunchIssue.changed;
          }
          emit(LaunchState(workspace:saved,busy:false));
        case EnterDesk(:final desk,:final amount):
          if (previous==null) throw LaunchIssue.changed;
          final shift = await actions.enter(previous,desk,amount);
          emit(LaunchState(workspace:previous,shift:shift,busy:false));
      }
    } catch(e) {
      final issue = e is LaunchIssue ? e : LaunchIssue.storage;
      if (issue == LaunchIssue.access || issue == LaunchIssue.changed) {
        emit(LaunchState(error:issue,busy:false));
      } else {
        emit(state.copyWith(busy:false,error:issue));
      }
    }
  }
}
