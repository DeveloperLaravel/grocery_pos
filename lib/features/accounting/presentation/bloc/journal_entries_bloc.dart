import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'ledger_watch.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/journal_entry.dart';
import '../../domain/usecases/journal_entries/journal_entry_crud_usecases.dart';
import '../../domain/usecases/journal_entries/journal_entry_query_usecases.dart';
import 'journal_entries_event.dart';
import 'journal_entries_state.dart';

@injectable
class JournalEntriesBloc
    extends Bloc<JournalEntriesEvent, JournalEntriesState> {
  final GetAllJournalEntries _getAll;
  final WatchAllJournalEntries _watchAll;
  final GetJournalEntryById _getById;
  final GetJournalEntryByNumber _getByNumber;
  final GetJournalEntriesByStatus _getByStatus;
  final GetJournalEntriesByDateRange _getByDateRange;

  final InsertJournalEntry _insert;
  final UpdateJournalEntry _update;
  final DeleteJournalEntryDraft _deleteDraft;

  final _watch = LedgerWatch<JournalEntry>();

  bool _posting = false;

  JournalEntriesBloc(
    ChangeJournalPosting posting,
    this._getAll,
    this._watchAll,
    this._getById,
    this._getByNumber,
    this._getByStatus,
    this._getByDateRange,
    this._insert,
    this._update,
    this._deleteDraft,
  ) : super(const JournalEntriesState.initial()) {
    on<ChangePostingRequested>((event, emit) async {
      if (_posting) return;
      _posting = true;
      try {
        final result = await posting(
          event.id,
          reverse: event.reverse,
          reason: event.reason,
        ).run();
        if (emit.isDone) return;
        result.match(
          (message) => emit(JournalEntriesState.error(message)),
          (id) => emit(
            JournalEntriesState.success(message: 'تم حفظ القيد رقم $id'),
          ),
        );
        if (!isClosed && !emit.isDone) await _reload(emit);
      } catch (_) {
        if (!emit.isDone) {
          emit(const JournalEntriesState.error('تعذرت عملية المحاسبة'));
        }
      } finally {
        _posting = false;
      }
    });
    on<JournalEntriesLoadRequested>(_onLoad);
    on<JournalEntriesWatchRequested>(_onWatch);

    on<JournalEntriesWatchDataReceived>((event, emit) {
      emit(JournalEntriesState.loaded(event.entries));
    });

    on<JournalEntriesWatchErrorReceived>((event, emit) {
      emit(JournalEntriesState.error(event.message));
    });

    on<JournalEntryGetByIdRequested>(_onGetById);
    on<JournalEntryGetByNumberRequested>(_onGetByNumber);
    on<JournalEntriesGetByStatusRequested>(_onGetByStatus);
    on<JournalEntriesGetByDateRangeRequested>(_onGetByDateRange);

    on<JournalEntryInsertRequested>(_onInsert);
    on<JournalEntryUpdateRequested>(_onUpdate);
    on<JournalEntryDeleteDraftRequested>(_onDeleteDraft);
  }

  Future<void> _onLoad(
    JournalEntriesLoadRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _getAll().run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entries) => emit(JournalEntriesState.loaded(entries)),
    );
  }

  Future<void> _onWatch(
    JournalEntriesWatchRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());
    await _watch.start(
      open: () => _watchAll(),
      onRows: (rows) {
        if (!isClosed) add(JournalEntriesEvent.watchData(rows));
      },
      onFailure: () {
        if (!isClosed) {
          add(const JournalEntriesEvent.watchError('تعذر عرض القيود'));
        }
      },
    );
  }

  Future<void> _onGetById(
    JournalEntryGetByIdRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _getById(event.id).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entry) => emit(JournalEntriesState.entryLoaded(entry)),
    );
  }

  Future<void> _onGetByNumber(
    JournalEntryGetByNumberRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _getByNumber(event.number).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entry) => emit(JournalEntriesState.entryLoaded(entry)),
    );
  }

  Future<void> _onGetByStatus(
    JournalEntriesGetByStatusRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _getByStatus(event.status).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entries) => emit(JournalEntriesState.loaded(entries)),
    );
  }

  Future<void> _onGetByDateRange(
    JournalEntriesGetByDateRangeRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _getByDateRange(from: event.from, to: event.to).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entries) => emit(JournalEntriesState.loaded(entries)),
    );
  }

  Future<void> _onInsert(
    JournalEntryInsertRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _insert(event.entry).run();
    if (emit.isDone) return;

    await result.fold((error) async => emit(JournalEntriesState.error(error)), (
      id,
    ) async {
      emit(
        const JournalEntriesState.success(
          message: 'تم إنشاء قيد اليومية بنجاح',
        ),
      );

      await _reload(emit);
    });
  }

  Future<void> _onUpdate(
    JournalEntryUpdateRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _update(id: event.id, entry: event.entry).run();
    if (emit.isDone) return;

    await result.fold((error) async => emit(JournalEntriesState.error(error)), (
      success,
    ) async {
      if (!success) {
        emit(
          const JournalEntriesState.error('القيد غير موجود أو لا يمكن تعديله'),
        );
        return;
      }

      emit(const JournalEntriesState.success(message: 'تم تعديل القيد بنجاح'));

      await _reload(emit);
    });
  }

  Future<void> _onDeleteDraft(
    JournalEntryDeleteDraftRequested event,
    Emitter<JournalEntriesState> emit,
  ) async {
    emit(const JournalEntriesState.loading());

    final result = await _deleteDraft(event.id).run();
    if (emit.isDone) return;

    await result.fold((error) async => emit(JournalEntriesState.error(error)), (
      rows,
    ) async {
      if (rows == 0) {
        emit(const JournalEntriesState.error('القيد غير موجود أو ليس مسودة'));
        return;
      }

      emit(
        const JournalEntriesState.success(message: 'تم حذف مسودة القيد بنجاح'),
      );

      await _reload(emit);
    });
  }

  Future<void> _reload(Emitter<JournalEntriesState> emit) async {
    final result = await _getAll().run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntriesState.error(error)),
      (entries) => emit(JournalEntriesState.loaded(entries)),
    );
  }

  @override
  Future<void> close() async {
    await _watch.close();
    return super.close();
  }
}
