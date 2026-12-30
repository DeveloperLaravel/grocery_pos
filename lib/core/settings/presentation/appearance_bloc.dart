import 'dart:async';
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

final class UpdateDisplay extends AppearanceEvent {
  const UpdateDisplay(this.write);
  final Future<void> Function() write;
}

final class _Flush extends AppearanceEvent {
  const _Flush(this.result);
  final Completer<bool> result;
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
  final bool autoSave;
  UpdateDisplay? _retry;
  Future<bool> flush() {
    if (isClosed) return Future.value(false);
    final done = Completer<bool>();
    add(_Flush(done));
    return done.future;
  }

  AppearanceBloc(this.store, {this.autoSave = false})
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
    // Never let a queued change replace an earlier, failed write.
    if (autoSave && (event is Preview || event is UpdateDisplay) &&
        (state.status == SaveStatus.failed || state.status == SaveStatus.conflict)) {
      await _handle(const SaveAppearance(), emit);
      if (state.dirty || _retry != null) return;
    }
    final d = state.draft;
    switch (event) {
      case _Flush():
        // The sequential transformer runs this after all earlier edits.
        if (state.dirty || _retry != null) {
          await _handle(const SaveAppearance(), emit);
        }
        event.result.complete(!state.dirty && !state.busy && _retry == null);
      case UpdateDisplay():
        emit(AppearanceState(state.saved, d, SaveStatus.saving));
        try {
          await event.write();
          _retry = null;
          emit(AppearanceState(store.appearance, store.appearance, SaveStatus.saved));
        } catch (_) {
          _retry = event;
          emit(AppearanceState(state.saved, d, SaveStatus.failed));
        }
      case Preview():
        emit(
          AppearanceState(state.saved, (
            mode: event.mode ?? d.mode,
            accent: event.accent ?? d.accent,
            language: event.language ?? d.language,
            motion: event.motion ?? d.motion,
          )),
        );
        if (autoSave) await _handle(const SaveAppearance(), emit);
      case DiscardAppearance():
        _retry = null;
        emit(AppearanceState(store.appearance, store.appearance));
      case _Refresh():
        if (!state.dirty) {
          emit(AppearanceState(store.appearance, store.appearance));
        }
      case SaveAppearance():
        final retry = _retry;
        if (retry != null) {
          await _handle(retry, emit);
          return;
        }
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
