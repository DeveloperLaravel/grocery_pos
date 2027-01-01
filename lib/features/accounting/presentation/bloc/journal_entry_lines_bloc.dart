import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'ledger_watch.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/journal_entry_line.dart';
import '../../domain/usecases/journal_entry_lines/journal_entry_line_usecases.dart';
import 'journal_entry_lines_event.dart';
import 'journal_entry_lines_state.dart';

@injectable
class JournalEntryLinesBloc
    extends Bloc<JournalEntryLinesEvent, JournalEntryLinesState> {
  final GetJournalEntryLines _getLines;
  final WatchJournalEntryLines _watchLines;
  final InsertJournalEntryLine _insertLine;
  final InsertJournalEntryLines _insertLines;
  final DeleteJournalEntryLines _deleteLines;
  final GetJournalEntryTotalDebit _getTotalDebit;
  final GetJournalEntryTotalCredit _getTotalCredit;

  final _watch = LedgerWatch<JournalEntryLine>();

  JournalEntryLinesBloc(
    this._getLines,
    this._watchLines,
    this._insertLine,
    this._insertLines,
    this._deleteLines,
    this._getTotalDebit,
    this._getTotalCredit,
  ) : super(const JournalEntryLinesState.initial()) {
    on<JournalEntryLinesLoadRequested>(_onLoad);
    on<JournalEntryLinesWatchRequested>(_onWatch);

    on<JournalEntryLinesWatchDataReceived>((event, emit) {
      emit(JournalEntryLinesState.loaded(event.lines));
    });

    on<JournalEntryLinesWatchErrorReceived>((event, emit) {
      emit(JournalEntryLinesState.error(event.message));
    });

    on<JournalEntryLineInsertRequested>(_onInsert);
    on<JournalEntryLinesInsertMultipleRequested>(_onInsertMultiple);

    on<JournalEntryLinesDeleteRequested>(_onDelete);

    on<JournalEntryLinesGetTotalDebitRequested>(_onGetTotalDebit);

    on<JournalEntryLinesGetTotalCreditRequested>(_onGetTotalCredit);
  }

  Future<void> _onLoad(
    JournalEntryLinesLoadRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _getLines(event.entryId).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntryLinesState.error(error)),
      (lines) => emit(JournalEntryLinesState.loaded(lines)),
    );
  }

  Future<void> _onWatch(
    JournalEntryLinesWatchRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());
    await _watch.start(
      open: () => _watchLines(event.entryId),
      onRows: (rows) {
        if (!isClosed) add(JournalEntryLinesEvent.watchData(rows));
      },
      onFailure: () {
        if (!isClosed) {
          add(const JournalEntryLinesEvent.watchError('تعذر عرض التفاصيل'));
        }
      },
    );
  }

  Future<void> _onInsert(
    JournalEntryLineInsertRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _insertLine(event.line).run();
    if (emit.isDone) return;

    await result.fold(
      (error) async => emit(JournalEntryLinesState.error(error)),
      (id) async {
        emit(
          const JournalEntryLinesState.success(
            message: 'تمت إضافة سطر القيد بنجاح',
          ),
        );

        await _reload(event.line.journalEntryId, emit);
      },
    );
  }

  Future<void> _onInsertMultiple(
    JournalEntryLinesInsertMultipleRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _insertLines(event.lines).run();
    if (emit.isDone) return;

    await result.fold(
      (error) async => emit(JournalEntryLinesState.error(error)),
      (_) async {
        emit(
          const JournalEntryLinesState.success(
            message: 'تمت إضافة تفاصيل القيد بنجاح',
          ),
        );

        await _reload(event.lines.first.journalEntryId, emit);
      },
    );
  }

  Future<void> _onDelete(
    JournalEntryLinesDeleteRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _deleteLines(event.entryId).run();
    if (emit.isDone) return;

    await result.fold(
      (error) async => emit(JournalEntryLinesState.error(error)),
      (rows) async {
        emit(
          const JournalEntryLinesState.success(
            message: 'تم حذف تفاصيل القيد بنجاح',
          ),
        );

        await _reload(event.entryId, emit);
      },
    );
  }

  Future<void> _onGetTotalDebit(
    JournalEntryLinesGetTotalDebitRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _getTotalDebit(event.entryId).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntryLinesState.error(error)),
      (total) => emit(JournalEntryLinesState.totalDebitLoaded(total)),
    );
  }

  Future<void> _onGetTotalCredit(
    JournalEntryLinesGetTotalCreditRequested event,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    emit(const JournalEntryLinesState.loading());

    final result = await _getTotalCredit(event.entryId).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntryLinesState.error(error)),
      (total) => emit(JournalEntryLinesState.totalCreditLoaded(total)),
    );
  }

  Future<void> _reload(
    int entryId,
    Emitter<JournalEntryLinesState> emit,
  ) async {
    final result = await _getLines(entryId).run();
    if (emit.isDone) return;

    result.fold(
      (error) => emit(JournalEntryLinesState.error(error)),
      (lines) => emit(JournalEntryLinesState.loaded(lines)),
    );
  }

  @override
  Future<void> close() async {
    await _watch.close();
    return super.close();
  }
}
