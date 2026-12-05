import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/tax.dart';
import '../../domain/usecases/taxes_query_usecases.dart';
import '../../domain/usecases/taxes_crud_usecases.dart';

import 'taxes_event.dart';
import 'taxes_state.dart';

@injectable
class TaxesBloc extends Bloc<TaxEvent, TaxesState> {
  // =====================================================
  // QUERY USECASES
  // =====================================================

  final GetAllTaxes _getAllTaxes;
  final WatchAllTaxes _watchAllTaxes;

  final GetActiveTaxes _getActiveTaxes;
  final WatchActiveTaxes _watchActiveTaxes;

  final GetTaxById _getTaxById;
  final GetTaxByCode _getTaxByCode;
  final GetDefaultTax _getDefaultTax;

  final SearchTaxes _searchTaxes;

  // =====================================================
  // CRUD USECASES
  // =====================================================

  final CreateTax _createTax;
  final UpdateTax _updateTax;
  final SetTaxActive _setTaxActive;
  final DeleteTax _deleteTax;

  // =====================================================
  // STREAM
  // =====================================================

  StreamSubscription<List<Tax>>? _subscription;

  TaxesBloc(
    this._getAllTaxes,
    this._watchAllTaxes,
    this._getActiveTaxes,
    this._watchActiveTaxes,
    this._getTaxById,
    this._getTaxByCode,
    this._getDefaultTax,
    this._searchTaxes,
    this._createTax,
    this._updateTax,
    this._setTaxActive,
    this._deleteTax,
  ) : super(const TaxesState()) {
    on<TaxEvent>(_onEvent);
  }

  // =====================================================
  // EVENT HANDLER
  // =====================================================

  Future<void> _onEvent(
    TaxEvent event,
    Emitter<TaxesState> emit,
  ) async {
    await event.map(
      loadAll: (_) async => _loadAll(emit),
      watchAll: (_) async => _watchAll(emit),
      loadActive: (_) async => _loadActive(emit),
      watchActive: (_) async => _watchActive(emit),
      getById: (event) async => _getById(event.id, emit),
      getByCode: (event) async => _getByCode(event.code, emit),
      getDefault: (_) async => _getDefault(emit),
      search: (event) async => _search(event.query, emit),
      create: (event) async => _create(event.tax, emit),
      update: (event) async => _update(event.id, event.tax, emit),
      setActive: (event) async => _changeActive(event.id, event.active, emit),
      delete: (event) async => _delete(event.id, emit),
      clearMessages: (_) async => _clearMessages(emit),
      streamUpdated: (event) async => _streamUpdated(event.taxes, emit),
      streamFailed: (event) async => _streamFailed(event.message, emit),
    );
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _loadAll(
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getAllTaxes().run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (taxes) {
        emit(state.copyWith(
          isLoading: false,
          taxes: taxes,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _watchAll(
    Emitter<TaxesState> emit,
  ) async {
    await _cancelSubscription();

    if (emit.isDone) return;

    emit(state.copyWith(
      isLoading: true,
      isWatching: false,
      errorMessage: null,
    ));

    _subscription = _watchAllTaxes().listen(
      (taxes) {
        if (!isClosed) {
          add(TaxEvent.streamUpdated(taxes));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(TaxEvent.streamFailed(error.toString()));
        }
      },
    );

    emit(state.copyWith(
      isLoading: false,
      isWatching: true,
    ));
  }

  // =====================================================
  // LOAD ACTIVE
  // =====================================================

  Future<void> _loadActive(
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getActiveTaxes().run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (taxes) {
        emit(state.copyWith(
          isLoading: false,
          taxes: taxes,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH ACTIVE
  // =====================================================

  Future<void> _watchActive(
    Emitter<TaxesState> emit,
  ) async {
    await _cancelSubscription();

    if (emit.isDone) return;

    emit(state.copyWith(
      isLoading: true,
      isWatching: false,
      errorMessage: null,
    ));

    _subscription = _watchActiveTaxes().listen(
      (taxes) {
        if (!isClosed) {
          add(TaxEvent.streamUpdated(taxes));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(TaxEvent.streamFailed(error.toString()));
        }
      },
    );

    emit(state.copyWith(
      isLoading: false,
      isWatching: true,
    ));
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _getById(
    int id,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getTaxById(id).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (tax) {
        emit(state.copyWith(
          isLoading: false,
          selectedTax: tax,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // GET BY CODE
  // =====================================================

  Future<void> _getByCode(
    String code,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getTaxByCode(code).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (tax) {
        emit(state.copyWith(
          isLoading: false,
          selectedTax: tax,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // GET DEFAULT
  // =====================================================

  Future<void> _getDefault(
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getDefaultTax().run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (tax) {
        emit(state.copyWith(
          isLoading: false,
          selectedTax: tax,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _search(
    String query,
    Emitter<TaxesState> emit,
  ) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      await _loadAll(emit);
      return;
    }

    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _searchTaxes(normalizedQuery).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (taxes) {
        emit(state.copyWith(
          isLoading: false,
          taxes: taxes,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _create(
    Tax tax,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _createTax(tax).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (id) {
        emit(state.copyWith(
          isLoading: false,
          successMessage: 'تمت إضافة الضريبة بنجاح',
          errorMessage: null,
        ));

        add(const TaxEvent.loadAll());
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _update(
    int id,
    Tax tax,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _updateTax(
      id: id,
      tax: tax,
    ).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (success) {
        if (!success) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: 'لم يتم العثور على الضريبة أو لم يتم تحديثها',
          ));
          return;
        }

        emit(state.copyWith(
          isLoading: false,
          successMessage: 'تم تحديث الضريبة بنجاح',
          errorMessage: null,
        ));

        add(const TaxEvent.loadAll());
      },
    );
  }

  // =====================================================
  // SET ACTIVE
  // =====================================================

  Future<void> _changeActive(
    int id,
    bool active,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _setTaxActive(
      id: id,
      active: active,
    ).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (success) {
        if (!success) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: 'تعذر تغيير حالة الضريبة',
          ));
          return;
        }

        emit(state.copyWith(
          isLoading: false,
          successMessage: active ? 'تم تفعيل الضريبة' : 'تم إيقاف الضريبة',
          errorMessage: null,
        ));

        add(const TaxEvent.loadAll());
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _delete(
    int id,
    Emitter<TaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteTax(id).run();

    if (emit.isDone) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error.toString(),
        ));
      },
      (deletedRows) {
        if (deletedRows == 0) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: 'الضريبة غير موجودة',
          ));
          return;
        }

        emit(state.copyWith(
          isLoading: false,
          selectedTax: state.selectedTax?.id == id ? null : state.selectedTax,
          successMessage: 'تم حذف الضريبة بنجاح',
          errorMessage: null,
        ));

        add(const TaxEvent.loadAll());
      },
    );
  }

  // =====================================================
  // STREAM UPDATED
  // =====================================================

  void _streamUpdated(
    List<Tax> taxes,
    Emitter<TaxesState> emit,
  ) {
    emit(state.copyWith(
      taxes: taxes,
      isLoading: false,
      isWatching: true,
      errorMessage: null,
    ));
  }

  // =====================================================
  // STREAM FAILED
  // =====================================================

  void _streamFailed(
    String message,
    Emitter<TaxesState> emit,
  ) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: message,
    ));
  }

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================

  void _clearMessages(
    Emitter<TaxesState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // =====================================================
  // CANCEL STREAM
  // =====================================================

  Future<void> _cancelSubscription() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _cancelSubscription();
    await super.close();
  }
}
