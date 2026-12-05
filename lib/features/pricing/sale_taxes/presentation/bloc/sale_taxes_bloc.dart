
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';


import '../../domain/entities/sale_tax.dart';
import '../../domain/usecases/delete_sale_taxes.dart';
import '../../domain/usecases/get_sale_tax_by_id.dart';
import '../../domain/usecases/get_sale_taxes.dart';
import '../../domain/usecases/get_sale_taxes_by_product.dart';
import '../../domain/usecases/get_total_sale_tax.dart';
import '../../domain/usecases/insert_many_sale_taxes.dart';
import '../../domain/usecases/insert_sale_tax.dart';
import '../../domain/usecases/replace_sale_taxes.dart';
import '../../domain/usecases/watch_sale_taxes.dart';
import 'sale_taxes_event.dart';
import 'sale_taxes_state.dart';

@injectable
class SaleTaxesBloc extends Bloc<SaleTaxesEvent, SaleTaxesState> {
  final GetSaleTaxes _getSaleTaxes;
  final WatchSaleTaxes _watchSaleTaxes;
  final GetSaleTaxById _getSaleTaxById;
  final GetSaleTaxesByProduct _getSaleTaxesByProduct;
  final GetTotalSaleTax _getTotalSaleTax;
  final InsertSaleTax _insertSaleTax;
  final InsertManySaleTaxes _insertManySaleTaxes;
  final ReplaceSaleTaxes _replaceSaleTaxes;
  final DeleteSaleTaxes _deleteSaleTaxes;

  StreamSubscription<List<SaleTax>>? _subscription;

  int? _currentSaleId;

  SaleTaxesBloc(
    this._getSaleTaxes,
    this._watchSaleTaxes,
    this._getSaleTaxById,
    this._getSaleTaxesByProduct,
    this._getTotalSaleTax,
    this._insertSaleTax,
    this._insertManySaleTaxes,
    this._replaceSaleTaxes,
    this._deleteSaleTaxes,
  ) : super(const SaleTaxesState()) {
    on<SaleTaxesEvent>((event, emit) async {
      await event.map(
        load: (e) => _onLoad(e.saleId, emit),
        watch: (e) => _onWatch(e.saleId, emit),
        getById: (e) => _onGetById(e.id, emit),
        getByProduct: (e) => _onGetByProduct(e.productId, emit),
        getTotal: (e) => _onGetTotal(e.saleId, emit),
        insert: (e) => _onInsert(e.tax, emit),
        insertMany: (e) => _onInsertMany(e.taxes, emit),
        replace: (e) => _onReplace(
          e.saleId,
          e.taxes,
          emit,
        ),
        deleteBySale: (e) => _onDelete(e.saleId, emit),
        clear: (_) => _onClear(emit),
        watchUpdated: (e) => _onWatchUpdated(e.taxes, emit),
        watchError: (e) => _onWatchError(e.message, emit),
      );
    });
  }

  // =====================================================
  // LOAD
  // =====================================================

  Future<void> _onLoad(
    int saleId,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _getSaleTaxes(saleId).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (taxes) async {
        final totalResult = await _getTotalSaleTax(saleId).run();

        totalResult.fold(
          (error) {
            emit(state.copyWith(
              taxes: taxes,
              totalTax: _calculateTotal(taxes),
              isLoading: false,
              errorMessage: error,
            ));
          },
          (total) {
            emit(state.copyWith(
              taxes: taxes,
              totalTax: total,
              isLoading: false,
              errorMessage: null,
            ));
          },
        );
      },
    );
  }

  // =====================================================
  // WATCH
  // =====================================================

  Future<void> _onWatch(
    int saleId,
    Emitter<SaleTaxesState> emit,
  ) async {
    await _subscription?.cancel();

    _currentSaleId = saleId;

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    final result = await _getSaleTaxes(saleId).run();

    if (isClosed || _currentSaleId != saleId) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isWatching: false,
          errorMessage: error,
        ));
      },
      (taxes) {
        emit(state.copyWith(
          taxes: taxes,
          totalTax: _calculateTotal(taxes),
          isWatching: true,
          errorMessage: null,
        ));
      },
    );

    _subscription = _watchSaleTaxes(saleId).listen(
      (taxes) {
        if (!isClosed && _currentSaleId == saleId) {
          add(SaleTaxesEvent.watchUpdated(taxes));
        }
      },
      onError: (Object error) {
        if (!isClosed && _currentSaleId == saleId) {
          add(SaleTaxesEvent.watchError(error.toString()));
        }
      },
    );
  }

  Future<void> _onWatchUpdated(
    List<SaleTax> taxes,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      taxes: taxes,
      totalTax: _calculateTotal(taxes),
      errorMessage: null,
    ));
  }

  Future<void> _onWatchError(
    String message,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(errorMessage: message));
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _onGetById(
    int id,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getSaleTaxById(id).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (tax) {
        emit(state.copyWith(
          selectedTax: tax,
          isLoading: false,
          errorMessage: tax == null ? 'الضريبة غير موجودة' : null,
        ));
      },
    );
  }

  // =====================================================
  // GET BY PRODUCT
  // =====================================================

  Future<void> _onGetByProduct(
    int productId,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getSaleTaxesByProduct(productId).run();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (taxes) {
        emit(state.copyWith(
          productTaxes: taxes,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // GET TOTAL
  // =====================================================

  Future<void> _onGetTotal(
    int saleId,
    Emitter<SaleTaxesState> emit,
  ) async {
    final result = await _getTotalSaleTax(saleId).run();

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (total) {
        emit(state.copyWith(
          totalTax: total,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // INSERT
  // =====================================================

  Future<void> _onInsert(
    SaleTax tax,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _insertSaleTax(tax).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (id) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تمت إضافة الضريبة بنجاح',
        ));

        await _refreshAfterMutation(tax.saleId, emit);
      },
    );
  }

  // =====================================================
  // INSERT MANY
  // =====================================================

  Future<void> _onInsertMany(
    List<SaleTax> taxes,
    Emitter<SaleTaxesState> emit,
  ) async {
    if (taxes.isEmpty) return;

    final saleId = taxes.first.saleId;

    if (taxes.any((tax) => tax.saleId != saleId)) {
      emit(state.copyWith(
        errorMessage: 'يجب أن تكون جميع الضرائب لنفس الفاتورة',
      ));
      return;
    }

    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _insertManySaleTaxes(taxes).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (_) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تمت إضافة الضرائب بنجاح',
        ));

        await _refreshAfterMutation(saleId, emit);
      },
    );
  }

  // =====================================================
  // REPLACE
  // =====================================================

  Future<void> _onReplace(
    int saleId,
    List<SaleTax> taxes,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _replaceSaleTaxes(
      saleId: saleId,
      taxes: taxes,
    ).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (_) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم تحديث ضرائب الفاتورة بنجاح',
        ));

        await _refreshAfterMutation(saleId, emit);
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    int saleId,
    Emitter<SaleTaxesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteSaleTaxes(saleId).run();

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
        ));
      },
      (_) async {
        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم حذف ضرائب الفاتورة',
        ));

        await _refreshAfterMutation(saleId, emit);
      },
    );
  }

  // =====================================================
  // REFRESH
  // =====================================================

  Future<void> _refreshAfterMutation(
    int saleId,
    Emitter<SaleTaxesState> emit,
  ) async {
    if (isClosed) return;

    final result = await _getSaleTaxes(saleId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (taxes) {
        emit(state.copyWith(
          taxes: taxes,
          totalTax: _calculateTotal(taxes),
        ));
      },
    );
  }

  double _calculateTotal(List<SaleTax> taxes) {
    return taxes.fold<double>(
      0,
      (sum, tax) => sum + tax.taxAmount,
    );
  }

  // =====================================================
  // CLEAR
  // =====================================================

  Future<void> _onClear(
    Emitter<SaleTaxesState> emit,
  ) async {
    await _subscription?.cancel();

    _subscription = null;
    _currentSaleId = null;

    emit(const SaleTaxesState());
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
