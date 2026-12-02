
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';

import '../../domain/entities/pos_held_sale.dart';
import '../../domain/entities/pos_held_sale_item.dart';

import '../../domain/usecases/get_held_sales.dart';
import '../../domain/usecases/watch_held_sales.dart';
import '../../domain/usecases/get_held_sale_by_id.dart';
import '../../domain/usecases/get_held_sale_items.dart';
import '../../domain/usecases/get_held_sale_details.dart';
import '../../domain/usecases/create_held_sale.dart';
import '../../domain/usecases/resume_held_sale.dart';
import '../../domain/usecases/cancel_held_sale.dart';
import '../../domain/usecases/delete_held_sale.dart';
import '../../domain/usecases/insert_held_sale_item.dart';
import '../../domain/usecases/update_held_sale_item.dart';
import '../../domain/usecases/delete_held_sale_item.dart';

import 'pos_held_sales_event.dart';
import 'pos_held_sales_state.dart';

@injectable
class PosHeldSalesBloc
    extends Bloc<PosHeldSalesEvent, PosHeldSalesState> {
  final GetHeldSales _getHeldSales;
  final WatchHeldSales _watchHeldSales;
  final GetHeldSaleById _getHeldSaleById;
  final GetHeldSaleItems _getHeldSaleItems;
  final GetHeldSaleDetails _getHeldSaleDetails;
  final CreateHeldSale _createHeldSale;
  final ResumeHeldSale _resumeHeldSale;
  final CancelHeldSale _cancelHeldSale;
  final DeleteHeldSale _deleteHeldSale;
  final InsertHeldSaleItem _insertHeldSaleItem;
  final UpdateHeldSaleItem _updateHeldSaleItem;
  final DeleteHeldSaleItem _deleteHeldSaleItem;

  StreamSubscription<Either<Failure, List<PosHeldSale>>>?
      _salesSubscription;

  PosHeldSalesBloc(
    this._getHeldSales,
    this._watchHeldSales,
    this._getHeldSaleById,
    this._getHeldSaleItems,
    this._getHeldSaleDetails,
    this._createHeldSale,
    this._resumeHeldSale,
    this._cancelHeldSale,
    this._deleteHeldSale,
    this._insertHeldSaleItem,
    this._updateHeldSaleItem,
    this._deleteHeldSaleItem,
  ) : super(const PosHeldSalesState()) {
    on<LoadHeldSales>(_onLoad);
    on<WatchHeldSalesEvent>(_onWatch);
    on<StopWatchingHeldSales>(_onStopWatching);
    on<GetHeldSaleByIdEvent>(_onGetById);
    on<GetHeldSaleDetailsEvent>(_onGetDetails);
    on<CreateHeldSaleEvent>(_onCreate);
    on<ResumeHeldSaleEvent>(_onResume);
    on<CancelHeldSaleEvent>(_onCancel);
    on<DeleteHeldSaleEvent>(_onDelete);
    on<InsertHeldSaleItemEvent>(_onInsertItem);
    on<UpdateHeldSaleItemEvent>(_onUpdateItem);
    on<DeleteHeldSaleItemEvent>(_onDeleteItem);
    on<LoadHeldSaleItemsEvent>(_onLoadItems);
  }

  // --------------------------------------------------
  // Helpers
  // --------------------------------------------------

  void _setError(
    Emitter<PosHeldSalesState> emit,
    Failure failure,
  ) {
    emit(state.copyWith(
      errorMessage: failure.message,
      successMessage: null,
    ));
  }

  void _setSuccess(
    Emitter<PosHeldSalesState> emit,
    String message,
  ) {
    emit(state.copyWith(
      successMessage: message,
      errorMessage: null,
    ));
  }

  Future<void> _reloadSales(
    Emitter<PosHeldSalesState> emit,
  ) async {
    final result = await _getHeldSales.run(
      terminalId: state.terminalId,
      registerId: state.registerId,
      cashierId: state.cashierId,
      status: state.status,
    );

    if (isClosed) return;

    result.match(
      (failure) {
        emit(state.copyWith(errorMessage: failure.message));
      },
      (sales) {
        emit(state.copyWith(sales: sales));
      },
    );
  }

  Future<void> _reloadItems(
    int heldSaleId,
    Emitter<PosHeldSalesState> emit,
  ) async {
    final result = await _getHeldSaleItems.run(heldSaleId);

    if (isClosed) return;

    result.match(
      (failure) {
        emit(state.copyWith(
          isItemsLoading: false,
          errorMessage: failure.message,
        ));
      },
      (items) {
        emit(state.copyWith(
          isItemsLoading: false,
          items: items,
        ));
      },
    );
  }

  // --------------------------------------------------
  // Load held sales
  // --------------------------------------------------

  Future<void> _onLoad(
    LoadHeldSales event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      terminalId: event.terminalId,
      registerId: event.registerId,
      cashierId: event.cashierId,
      status: event.status,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _getHeldSales.run(
      terminalId: event.terminalId,
      registerId: event.registerId,
      cashierId: event.cashierId,
      status: event.status,
    );

    result.match(
      (failure) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        ));
      },
      (sales) {
        emit(state.copyWith(
          isLoading: false,
          sales: sales,
          errorMessage: null,
        ));
      },
    );
  }

  // --------------------------------------------------
  // Watch held sales
  // --------------------------------------------------

  Future<void> _onWatch(
    WatchHeldSalesEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    await _salesSubscription?.cancel();

    emit(state.copyWith(
      isWatching: true,
      terminalId: event.terminalId,
      registerId: event.registerId,
      cashierId: event.cashierId,
      errorMessage: null,
    ));

    _salesSubscription = _watchHeldSales.run(
      terminalId: event.terminalId,
      registerId: event.registerId,
      cashierId: event.cashierId,
    ).listen(
      (result) {
        if (isClosed) return;

        result.match(
          (failure) {
            emit(state.copyWith(
              isWatching: false,
              errorMessage: failure.message,
            ));
          },
          (sales) {
            emit(state.copyWith(
              sales: sales,
              isWatching: true,
              errorMessage: null,
            ));
          },
        );
      },
      onError: (error) {
        if (isClosed) return;

        emit(state.copyWith(
          isWatching: false,
          errorMessage: error.toString(),
        ));
      },
    );
  }

  Future<void> _onStopWatching(
    StopWatchingHeldSales event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    await _salesSubscription?.cancel();
    _salesSubscription = null;

    emit(state.copyWith(isWatching: false));
  }

  // --------------------------------------------------
  // Get sale by ID
  // --------------------------------------------------

  Future<void> _onGetById(
    GetHeldSaleByIdEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      resumedSale: null,
      errorMessage: null,
    ));

    final result = await _getHeldSaleById.run(event.heldSaleId);

    result.match(
      (failure) {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (sale) {
        emit(state.copyWith(
          isActionLoading: false,
          selectedSale: sale,
          errorMessage: sale == null
              ? 'الفاتورة المعلقة غير موجودة.'
              : null,
        ));
      },
    );
  }

  // --------------------------------------------------
  // Get sale details
  // --------------------------------------------------

  Future<void> _onGetDetails(
    GetHeldSaleDetailsEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      resumedSale: null,
      errorMessage: null,
    ));

    final result =
        await _getHeldSaleDetails.run(event.heldSaleId);

    result.match(
      (failure) {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (details) {
        emit(state.copyWith(
          isActionLoading: false,
          selectedSale: details.sale,
          details: details,
          items: details.items,
          errorMessage: null,
        ));
      },
    );
  }

  // --------------------------------------------------
  // Create held sale
  // --------------------------------------------------

  Future<void> _onCreate(
    CreateHeldSaleEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      createdSaleId: null,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _createHeldSale.run(
      details: event.details,
    );

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (saleId) async {
        emit(state.copyWith(
          isActionLoading: false,
          createdSaleId: saleId,
          successMessage: 'تم تعليق الفاتورة بنجاح.',
        ));

        await _reloadSales(emit);

        final detailsResult =
            await _getHeldSaleDetails.run(saleId);

        if (isClosed) return;

        detailsResult.match(
          (failure) {
            emit(state.copyWith(
              errorMessage: failure.message,
            ));
          },
          (details) {
            emit(state.copyWith(
              selectedSale: details.sale,
              details: details,
              items: details.items,
            ));
          },
        );
      },
    );
  }

  // --------------------------------------------------
  // Resume held sale
  // --------------------------------------------------

  Future<void> _onResume(
    ResumeHeldSaleEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result =
        await _resumeHeldSale.run(event.heldSaleId);

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (sale) async {
        emit(state.copyWith(
          isActionLoading: false,
          resumedSale: sale,
          selectedSale: sale,
          successMessage: 'تم استئناف الفاتورة بنجاح.',
        ));

        await _reloadSales(emit);

        final detailsResult =
            await _getHeldSaleDetails.run(event.heldSaleId);

        if (isClosed) return;

        detailsResult.match(
          (failure) {
            emit(state.copyWith(errorMessage: failure.message));
          },
          (details) {
            emit(state.copyWith(
              details: details,
              items: details.items,
            ));
          },
        );
      },
    );
  }

  // --------------------------------------------------
  // Cancel held sale
  // --------------------------------------------------

  Future<void> _onCancel(
    CancelHeldSaleEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _cancelHeldSale.run(
      heldSaleId: event.heldSaleId,
      reason: event.reason,
      updatedBy: event.updatedBy,
    );

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (count) async {
        emit(state.copyWith(
          isActionLoading: false,
          successMessage: count > 0
              ? 'تم إلغاء الفاتورة بنجاح.'
              : 'لم يتم العثور على الفاتورة.',
        ));

        await _reloadSales(emit);
      },
    );
  }

  // --------------------------------------------------
  // Permanently delete cancelled sale
  // --------------------------------------------------

  Future<void> _onDelete(
    DeleteHeldSaleEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isActionLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result =
        await _deleteHeldSale.run(event.heldSaleId);

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isActionLoading: false,
          errorMessage: failure.message,
        ));
      },
      (count) async {
        emit(state.copyWith(
          isActionLoading: false,
          selectedSale: null,
          details: null,
          items: const [],
          successMessage: count > 0
              ? 'تم حذف الفاتورة نهائياً.'
              : 'لم يتم حذف الفاتورة.',
        ));

        await _reloadSales(emit);
      },
    );
  }

  // --------------------------------------------------
  // Insert item
  // --------------------------------------------------

  Future<void> _onInsertItem(
    InsertHeldSaleItemEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isItemsLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result =
        await _insertHeldSaleItem.run(event.item);

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isItemsLoading: false,
          errorMessage: failure.message,
        ));
      },
      (itemId) async {
        emit(state.copyWith(
          isItemsLoading: false,
          successMessage: itemId > 0
              ? 'تم إضافة المنتج بنجاح.'
              : 'لم تتم إضافة المنتج.',
        ));

        await _reloadItems(event.item.heldSaleId, emit);
      },
    );
  }

  // --------------------------------------------------
  // Update item
  // --------------------------------------------------

  Future<void> _onUpdateItem(
    UpdateHeldSaleItemEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isItemsLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result =
        await _updateHeldSaleItem.run(event.item);

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isItemsLoading: false,
          errorMessage: failure.message,
        ));
      },
      (updated) async {
        emit(state.copyWith(
          isItemsLoading: false,
          successMessage: updated
              ? 'تم تعديل المنتج بنجاح.'
              : 'لم يتم تعديل المنتج.',
        ));

        await _reloadItems(event.item.heldSaleId, emit);
      },
    );
  }

  // --------------------------------------------------
  // Delete item
  // --------------------------------------------------

  Future<void> _onDeleteItem(
    DeleteHeldSaleItemEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    final heldSaleId = state.selectedSale?.id ??
        state.details?.sale.id;

    emit(state.copyWith(
      isItemsLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result =
        await _deleteHeldSaleItem.run(event.itemId);

    await result.match(
      (failure) async {
        emit(state.copyWith(
          isItemsLoading: false,
          errorMessage: failure.message,
        ));
      },
      (count) async {
        emit(state.copyWith(
          isItemsLoading: false,
          successMessage: count > 0
              ? 'تم حذف المنتج بنجاح.'
              : 'المنتج غير موجود.',
        ));

        if (heldSaleId != null) {
          await _reloadItems(heldSaleId, emit);
        }
      },
    );
  }

  // --------------------------------------------------
  // Load items
  // --------------------------------------------------

  Future<void> _onLoadItems(
    LoadHeldSaleItemsEvent event,
    Emitter<PosHeldSalesState> emit,
  ) async {
    emit(state.copyWith(
      isItemsLoading: true,
      errorMessage: null,
    ));

    final result =
        await _getHeldSaleItems.run(event.heldSaleId);

    result.match(
      (failure) {
        emit(state.copyWith(
          isItemsLoading: false,
          errorMessage: failure.message,
        ));
      },
      (items) {
        emit(state.copyWith(
          isItemsLoading: false,
          items: items,
          errorMessage: null,
        ));
      },
    );
  }

  // --------------------------------------------------
  // Close Bloc
  // --------------------------------------------------

  @override
  Future<void> close() async {
    await _salesSubscription?.cancel();
    _salesSubscription = null;

    return super.close();
  }
}
