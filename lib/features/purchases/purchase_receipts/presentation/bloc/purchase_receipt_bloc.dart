import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_receipt.dart';
import '../../domain/usecases/confirm_purchase_receipt.dart';
import '../../domain/usecases/create_purchase_receipt.dart';
import '../../domain/usecases/get_purchase_receipt_by_id.dart';
import '../../domain/usecases/get_purchase_receipts.dart';
import '../../domain/usecases/receive_purchase_items.dart';
import 'purchase_receipt_event.dart';
import 'purchase_receipt_state.dart';

@injectable
class PurchaseReceiptBloc
    extends Bloc<PurchaseReceiptEvent, PurchaseReceiptState> {
  final CreatePurchaseReceipt _createPurchaseReceipt;
  final ReceivePurchaseItems _receivePurchaseItems;
  final GetPurchaseReceipts _getPurchaseReceipts;
  final GetPurchaseReceiptById _getPurchaseReceiptById;
  final ConfirmPurchaseReceipt _confirmPurchaseReceipt;
  StreamSubscription<List<PurchaseReceipt>>? _receiptsSubscription;

  PurchaseReceiptBloc(
    this._createPurchaseReceipt,
    this._receivePurchaseItems,
    this._getPurchaseReceipts,
    this._getPurchaseReceiptById,
    this._confirmPurchaseReceipt,
  ) : super(const PurchaseReceiptState()) {
    on<LoadAllReceipts>(_onLoadAll);
    on<WatchAllReceipts>(_onWatchAll);
    on<LoadReceiptById>(_onLoadById);
    on<CreateReceipt>(_onCreate);
    on<ReceiveReceiptItems>(_onReceiveItems);
    on<LoadReceiptsByPurchaseOrder>(_onLoadByPurchaseOrder);
    on<WatchReceiptsByPurchaseOrder>(_onWatchByPurchaseOrder);
    on<ClearSelectedReceipt>(_onClearSelected);
    on<ClearReceiptMessages>(_onClearMessages);
    on<ConfirmReceipt>(_onConfirm);
    on<PurchaseReceiptsUpdated>(_onReceiptsUpdated);
    on<PurchaseReceiptStreamError>(_onStreamError);
  }

  // =========================================================
  // LOAD ALL RECEIPTS
  // =========================================================

  Future<void> _onLoadAll(
    LoadAllReceipts event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPurchaseReceipts();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (receipts) {
        emit(
          state.copyWith(
            receipts: receipts,
            isLoading: false,
            isLoaded: true,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =========================================================
  // WATCH ALL RECEIPTS
  // =========================================================

  Future<void> _onConfirm(
    ConfirmReceipt event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    if (state.isSubmitting) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _confirmPurchaseReceipt(event.receiptId);

    await result.fold<Future<void>>(
      (error) async {
        emit(state.copyWith(isSubmitting: false, errorMessage: error));
      },
      (receipt) async {
        emit(
          state.copyWith(
            isSubmitting: false,
            selectedReceipt: receipt,
            successMessage: 'تم تأكيد سند الاستلام وتحديث المخزون بنجاح.',
            errorMessage: null,
          ),
        );

        add(
          PurchaseReceiptEvent.loadByPurchaseOrder(
            purchaseOrderId: receipt.purchaseOrderId,
          ),
        );
      },
    );
  }

  Future<void> _onWatchAll(
    WatchAllReceipts event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    await _cancelSubscription();

    emit(state.copyWith(isWatching: true, errorMessage: null));

    _receiptsSubscription = _getPurchaseReceipts.watch().listen(
      (receipts) {
        if (!isClosed) {
          add(PurchaseReceiptEvent.receiptsUpdated(receipts: receipts));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(PurchaseReceiptEvent.streamError(message: error.toString()));
        }
      },
    );
  }

  // =========================================================
  // LOAD RECEIPT BY ID
  // =========================================================

  Future<void> _onLoadById(
    LoadReceiptById event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPurchaseReceiptById(event.id);

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (receipt) {
        emit(
          state.copyWith(
            selectedReceipt: receipt,
            isLoading: false,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =========================================================
  // CREATE RECEIPT
  // =========================================================

  Future<void> _onCreate(
    CreateReceipt event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    if (state.isSubmitting) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _createPurchaseReceipt(
      receipt: event.receipt,
      items: event.items,
    );

    await result.fold<Future<void>>(
      (error) async {
        emit(state.copyWith(isSubmitting: false, errorMessage: error));
      },
      (receiptId) async {
        emit(
          state.copyWith(
            isSubmitting: false,
            successMessage: 'تم إنشاء سند الاستلام بنجاح.',
            errorMessage: null,
          ),
        );

        add(
          PurchaseReceiptEvent.loadByPurchaseOrder(
            purchaseOrderId: event.receipt.purchaseOrderId,
          ),
        );
        add(PurchaseReceiptEvent.loadById(id: receiptId));
      },
    );
  }

  // =========================================================
  // RECEIVE ITEMS
  // =========================================================

  Future<void> _onReceiveItems(
    ReceiveReceiptItems event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    if (state.isSubmitting) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _receivePurchaseItems(
      receiptId: event.receiptId,
      items: event.items,
    );

    await result.fold<Future<void>>(
      (error) async {
        emit(state.copyWith(isSubmitting: false, errorMessage: error));
      },
      (_) async {
        emit(
          state.copyWith(
            isSubmitting: false,
            successMessage: 'تمت إضافة الأصناف إلى سند الاستلام.',
            errorMessage: null,
          ),
        );

        if (!state.isWatching) add(const PurchaseReceiptEvent.loadAll());

        add(PurchaseReceiptEvent.loadById(id: event.receiptId));
      },
    );
  }

  // =========================================================
  // LOAD RECEIPTS BY PURCHASE ORDER
  // =========================================================

  Future<void> _onLoadByPurchaseOrder(
    LoadReceiptsByPurchaseOrder event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPurchaseReceipts.byPurchaseOrder(
      event.purchaseOrderId,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (receipts) {
        emit(
          state.copyWith(
            receipts: receipts,
            isLoading: false,
            isLoaded: true,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =========================================================
  // WATCH RECEIPTS BY PURCHASE ORDER
  // =========================================================

  Future<void> _onWatchByPurchaseOrder(
    WatchReceiptsByPurchaseOrder event,
    Emitter<PurchaseReceiptState> emit,
  ) async {
    await _cancelSubscription();

    emit(state.copyWith(isWatching: true, errorMessage: null));

    _receiptsSubscription = _getPurchaseReceipts
        .watchByPurchaseOrder(event.purchaseOrderId)
        .listen(
          (receipts) {
            if (!isClosed) {
              add(PurchaseReceiptEvent.receiptsUpdated(receipts: receipts));
            }
          },
          onError: (Object error) {
            if (!isClosed) {
              add(PurchaseReceiptEvent.streamError(message: error.toString()));
            }
          },
        );
  }

  // =========================================================
  // INTERNAL STREAM EVENTS
  // =========================================================

  void _onReceiptsUpdated(
    PurchaseReceiptsUpdated event,
    Emitter<PurchaseReceiptState> emit,
  ) {
    emit(
      state.copyWith(
        receipts: event.receipts,
        isWatching: true,
        isLoaded: true,
        isLoading: false,
        errorMessage: null,
      ),
    );
  }

  void _onStreamError(
    PurchaseReceiptStreamError event,
    Emitter<PurchaseReceiptState> emit,
  ) {
    emit(
      state.copyWith(
        errorMessage: event.message,
        isWatching: false,
        isLoading: false,
      ),
    );
  }

  // =========================================================
  // CLEAR SELECTED RECEIPT
  // =========================================================

  void _onClearSelected(
    ClearSelectedReceipt event,
    Emitter<PurchaseReceiptState> emit,
  ) {
    emit(state.copyWith(selectedReceipt: null));
  }

  // =========================================================
  // CLEAR MESSAGES
  // =========================================================

  void _onClearMessages(
    ClearReceiptMessages event,
    Emitter<PurchaseReceiptState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  // =========================================================
  // CANCEL SUBSCRIPTION
  // =========================================================

  Future<void> _cancelSubscription() async {
    await _receiptsSubscription?.cancel();
    _receiptsSubscription = null;
  }

  @override
  Future<void> close() async {
    await _cancelSubscription();
    return super.close();
  }
}
