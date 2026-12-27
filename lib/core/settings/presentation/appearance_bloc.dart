import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../appearance.dart';

sealed class AppearanceEvent {
  const AppearanceEvent();
}

final class Preview extends AppearanceEvent {
  const Preview({this.mode, this.accent, this.motion, this.language});
  final ThemeMode? mode;
  final Accent? accent;
  final bool? motion;
  final String? language;
}

final class SaveAppearance extends AppearanceEvent {
  const SaveAppearance();
}

final class DiscardAppearance extends AppearanceEvent {
  const DiscardAppearance();
}

final class _Refresh extends AppearanceEvent {
  const _Refresh();
}

enum SaveStatus { idle, saving, saved, failed, conflict }

class AppearanceState {
  final Appearance saved, draft;
  final SaveStatus status;
  const AppearanceState(
    this.saved,
    this.draft, [
    this.status = SaveStatus.idle,
  ]);
  bool get dirty => draft != saved;
  bool get busy => status == SaveStatus.saving;
}

class AppearanceBloc extends Bloc<AppearanceEvent, AppearanceState> {
  final AppearanceStore store;
  AppearanceBloc(this.store)
    : super(AppearanceState(store.appearance, store.appearance)) {
    on<AppearanceEvent>(
      _handle,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
    if (store is Listenable) (store as Listenable).addListener(_refresh);
  }
  void _refresh() {
    if (!isClosed && !state.busy && state.saved != store.appearance) {
      add(const _Refresh());
    }
  }

  @override
  Future<void> close() {
    if (store is Listenable) (store as Listenable).removeListener(_refresh);
    return super.close();
  }

  Future<void> _handle(
    AppearanceEvent event,
    Emitter<AppearanceState> emit,
  ) async {
    final d = state.draft;
    switch (event) {
      case Preview():
        emit(
          AppearanceState(state.saved, (
            mode: event.mode ?? d.mode,
            accent: event.accent ?? d.accent,
            language: event.language ?? d.language,
            motion: event.motion ?? d.motion,
          )),
        );
      case DiscardAppearance():
        emit(AppearanceState(store.appearance, store.appearance));
      case _Refresh():
        if (!state.dirty) {
          emit(AppearanceState(store.appearance, store.appearance));
        }
      case SaveAppearance():
        if (store.appearance != state.saved) {
          emit(AppearanceState(store.appearance, d, SaveStatus.conflict));
          return;
        }
        if (!state.dirty) return;
        emit(AppearanceState(state.saved, d, SaveStatus.saving));
        try {
          await store.saveAppearance(d);
          emit(AppearanceState(d, d, SaveStatus.saved));
        } catch (_) {
          emit(AppearanceState(state.saved, d, SaveStatus.failed));
        }
    }
  }
}
