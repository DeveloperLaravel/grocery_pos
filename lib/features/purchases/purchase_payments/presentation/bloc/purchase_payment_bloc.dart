import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_payment.dart';
import '../../domain/usecases/purchase_payment_crud_usecases.dart';
import '../../domain/usecases/purchase_payment_query_usecases.dart';
import '../../domain/usecases/purchase_payment_statistics_usecases.dart';
import 'purchase_payment_event.dart';
import 'purchase_payment_state.dart';

@injectable
class PurchasePaymentBloc
    extends Bloc<PurchasePaymentEvent, PurchasePaymentState> {
  final PurchasePaymentCrudUseCases crudUseCases;
  final PurchasePaymentQueryUseCases queryUseCases;
  final PurchasePaymentStatisticsUseCases statisticsUseCases;

  StreamSubscription<List<PurchasePayment>>? _paymentsSubscription;
  int? _currentOrderId;

  PurchasePaymentBloc(
    this.crudUseCases,
    this.queryUseCases,
    this.statisticsUseCases,
  ) : super(const PurchasePaymentState.initial()) {
    on<PurchasePaymentEvent>(
      (event, emit) => event.map<Future<void>>(
        loadAll: (_) => _onLoadAll(emit),
        loadById: (event) => _onLoadById(event.id, emit),
        loadByOrder: (event) => _onLoadByOrder(event.orderId, emit),
        watchAll: (_) => _onWatchAll(emit),
        watchByOrder: (event) => _onWatchByOrder(event.orderId, emit),
        create: (event) => _onCreate(event.payment, emit),
        update: (event) => _onUpdate(event.payment, emit),
        delete: (event) => _onDelete(event.id, emit),
        loadStatistics: (event) => _onLoadStatistics(event.orderId, emit),
        refresh: (_) => _onRefresh(emit),
        clearMessages: (_) => _onClearMessages(emit),
        allPaymentsUpdated: (event) =>
            _onAllPaymentsUpdated(event.payments, emit),
        orderPaymentsUpdated: (event) =>
            _onOrderPaymentsUpdated(event.orderId, event.payments, emit),
        watchFailed: (event) => _onWatchFailed(event.message, emit),
      ),
    );
  }

  PurchasePaymentState _currentLoaded() {
    return state.maybeWhen(
      loaded:
          (
            payments,
            selectedPayment,
            totalPaid,
            paymentCount,
            activeOrderId,
            isSaving,
            isDeleting,
            errorMessage,
            successMessage,
          ) => PurchasePaymentState.loaded(
            payments: payments,
            selectedPayment: selectedPayment,
            totalPaid: totalPaid,
            paymentCount: paymentCount,
            activeOrderId: activeOrderId,
            isSaving: isSaving,
            isDeleting: isDeleting,
            errorMessage: errorMessage,
            successMessage: successMessage,
          ),
      orElse: () => const PurchasePaymentState.loaded(),
    );
  }

  void _emitLoaded(
    Emitter<PurchasePaymentState> emit, {
    List<PurchasePayment>? payments,
    PurchasePayment? selectedPayment,
    bool clearSelectedPayment = false,
    double? totalPaid,
    int? paymentCount,
    int? activeOrderId,
    bool? isSaving,
    bool? isDeleting,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    _currentLoaded().maybeWhen(
      loaded:
          (
            currentPayments,
            currentSelectedPayment,
            currentTotalPaid,
            currentPaymentCount,
            currentOrderId,
            currentIsSaving,
            currentIsDeleting,
            currentErrorMessage,
            currentSuccessMessage,
          ) {
            emit(
              PurchasePaymentState.loaded(
                payments: payments ?? currentPayments,
                selectedPayment: clearSelectedPayment
                    ? null
                    : selectedPayment ?? currentSelectedPayment,
                totalPaid: totalPaid ?? currentTotalPaid,
                paymentCount: paymentCount ?? currentPaymentCount,
                activeOrderId: activeOrderId ?? currentOrderId,
                isSaving: isSaving ?? currentIsSaving,
                isDeleting: isDeleting ?? currentIsDeleting,
                errorMessage: clearError
                    ? null
                    : errorMessage ?? currentErrorMessage,
                successMessage: clearSuccess
                    ? null
                    : successMessage ?? currentSuccessMessage,
              ),
            );
          },
      orElse: () {},
    );
  }

  Future<void> _loadOrderStatistics(
    int orderId,
    Emitter<PurchasePaymentState> emit,
  ) async {
    final totalResult = await statisticsUseCases.getTotalPaid(orderId);
    if (_currentOrderId != orderId) return;

    totalResult.fold(
      (error) => _emitLoaded(emit, errorMessage: error),
      (total) => _emitLoaded(emit, totalPaid: total),
    );

    final countResult = await statisticsUseCases.getPaymentCount(orderId);
    if (_currentOrderId != orderId) return;

    countResult.fold(
      (error) => _emitLoaded(emit, errorMessage: error),
      (count) => _emitLoaded(emit, paymentCount: count),
    );
  }

  Future<void> _reloadCurrentOrder(Emitter<PurchasePaymentState> emit) async {
    final orderId = _currentOrderId;
    if (orderId == null) return;

    final result = await queryUseCases.getPaymentsByOrder(orderId);
    if (_currentOrderId != orderId) return;

    result.fold(
      (error) => _emitLoaded(emit, errorMessage: error),
      (payments) => _emitLoaded(emit, payments: payments),
    );

    await _loadOrderStatistics(orderId, emit);
  }

  Future<void> _reloadCurrentView(Emitter<PurchasePaymentState> emit) async {
    if (_currentOrderId != null) {
      await _reloadCurrentOrder(emit);
      return;
    }

    final result = await queryUseCases.getAllPayments();
    result.fold(
      (error) => _emitLoaded(emit, errorMessage: error),
      (payments) => _emitLoaded(emit, payments: payments),
    );
  }

  Future<void> _cancelSubscription() async {
    await _paymentsSubscription?.cancel();
    _paymentsSubscription = null;
  }

  Future<void> _onLoadAll(Emitter<PurchasePaymentState> emit) async {
    await _cancelSubscription();
    _currentOrderId = null;
    emit(const PurchasePaymentState.loading());

    final result = await queryUseCases.getAllPayments();
    result.fold(
      (error) => emit(PurchasePaymentState.error(message: error)),
      (payments) => emit(PurchasePaymentState.loaded(payments: payments)),
    );
  }

  Future<void> _onLoadById(int id, Emitter<PurchasePaymentState> emit) async {
    final result = await queryUseCases.getPaymentById(id);
    result.fold(
      (error) => _emitLoaded(emit, errorMessage: error),
      (payment) => _emitLoaded(
        emit,
        selectedPayment: payment,
        clearSelectedPayment: payment == null,
        errorMessage: payment == null ? 'Purchase payment not found' : null,
        clearError: payment != null,
      ),
    );
  }

  Future<void> _onLoadByOrder(
    int orderId,
    Emitter<PurchasePaymentState> emit,
  ) async {
    _currentOrderId = orderId;
    emit(const PurchasePaymentState.loading());

    final result = await queryUseCases.getPaymentsByOrder(orderId);
    if (_currentOrderId != orderId) return;

    await result.fold(
      (error) async {
        emit(PurchasePaymentState.error(message: error));
      },
      (payments) async {
        emit(
          PurchasePaymentState.loaded(
            payments: payments,
            activeOrderId: orderId,
          ),
        );
        await _loadOrderStatistics(orderId, emit);
      },
    );
  }

  Future<void> _onWatchAll(Emitter<PurchasePaymentState> emit) async {
    await _cancelSubscription();
    _currentOrderId = null;
    emit(const PurchasePaymentState.loading());

    _paymentsSubscription = queryUseCases.watchAllPayments().listen(
      (payments) {
        add(PurchasePaymentEvent.allPaymentsUpdated(payments: payments));
      },
      onError: (Object error) {
        add(PurchasePaymentEvent.watchFailed(message: error.toString()));
      },
    );
  }

  Future<void> _onWatchByOrder(
    int orderId,
    Emitter<PurchasePaymentState> emit,
  ) async {
    await _cancelSubscription();
    _currentOrderId = orderId;
    emit(const PurchasePaymentState.loading());

    _paymentsSubscription = queryUseCases
        .watchPaymentsByOrder(orderId)
        .listen(
          (payments) {
            add(
              PurchasePaymentEvent.orderPaymentsUpdated(
                orderId: orderId,
                payments: payments,
              ),
            );
          },
          onError: (Object error) {
            add(PurchasePaymentEvent.watchFailed(message: error.toString()));
          },
        );
  }

  Future<void> _onCreate(
    PurchasePayment payment,
    Emitter<PurchasePaymentState> emit,
  ) async {
    if (!payment.amount.isFinite || payment.amount <= 0) {
      _emitLoaded(emit, errorMessage: 'أدخل مبلغاً أكبر من صفر');
      return;
    }
    if (payment.paymentNumber.trim().isEmpty) {
      _emitLoaded(emit, errorMessage: 'أدخل رقم الدفعة');
      return;
    }
    if (payment.purchaseOrderId <= 0) {
      _emitLoaded(emit, errorMessage: 'أمر الشراء غير صالح');
      return;
    }

    _emitLoaded(emit, isSaving: true, clearError: true, clearSuccess: true);
    final result = await crudUseCases.createPayment(payment);

    await result.fold(
      (error) async {
        _emitLoaded(emit, isSaving: false, errorMessage: error);
      },
      (createdPayment) async {
        _currentOrderId = createdPayment.purchaseOrderId;
        _emitLoaded(
          emit,
          isSaving: false,
          selectedPayment: createdPayment,
          activeOrderId: createdPayment.purchaseOrderId,
          successMessage: 'تم تسجيل الدفعة',
          clearError: true,
        );
        await _reloadCurrentOrder(emit);
      },
    );
  }

  Future<void> _onUpdate(
    PurchasePayment payment,
    Emitter<PurchasePaymentState> emit,
  ) async {
    if (payment.id <= 0 ||
        !payment.amount.isFinite ||
        payment.amount <= 0 ||
        payment.paymentNumber.trim().isEmpty ||
        payment.purchaseOrderId <= 0) {
      _emitLoaded(emit, errorMessage: 'بيانات الدفعة غير صحيحة');
      return;
    }

    _emitLoaded(emit, isSaving: true, clearError: true, clearSuccess: true);
    final result = await crudUseCases.updatePayment(payment);

    await result.fold(
      (error) async {
        _emitLoaded(emit, isSaving: false, errorMessage: error);
      },
      (updatedPayment) async {
        _currentOrderId = updatedPayment.purchaseOrderId;
        _emitLoaded(
          emit,
          isSaving: false,
          selectedPayment: updatedPayment,
          activeOrderId: updatedPayment.purchaseOrderId,
          successMessage: 'تم تحديث الدفعة',
          clearError: true,
        );
        await _reloadCurrentOrder(emit);
      },
    );
  }

  Future<void> _onDelete(int id, Emitter<PurchasePaymentState> emit) async {
    if (id <= 0) {
      _emitLoaded(emit, errorMessage: 'Invalid payment ID');
      return;
    }

    _emitLoaded(emit, isDeleting: true, clearError: true, clearSuccess: true);
    final result = await crudUseCases.deletePayment(id);

    await result.fold(
      (error) async {
        _emitLoaded(emit, isDeleting: false, errorMessage: error);
      },
      (_) async {
        _emitLoaded(
          emit,
          isDeleting: false,
          successMessage: 'Payment deleted successfully',
          clearSelectedPayment: true,
          clearError: true,
        );
        await _reloadCurrentView(emit);
      },
    );
  }

  Future<void> _onLoadStatistics(
    int orderId,
    Emitter<PurchasePaymentState> emit,
  ) async {
    _currentOrderId = orderId;
    await _loadOrderStatistics(orderId, emit);
  }

  Future<void> _onRefresh(Emitter<PurchasePaymentState> emit) {
    return _reloadCurrentView(emit);
  }

  Future<void> _onAllPaymentsUpdated(
    List<PurchasePayment> payments,
    Emitter<PurchasePaymentState> emit,
  ) async {
    _emitLoaded(emit, payments: payments, clearError: true);
  }

  Future<void> _onOrderPaymentsUpdated(
    int orderId,
    List<PurchasePayment> payments,
    Emitter<PurchasePaymentState> emit,
  ) async {
    if (_currentOrderId != orderId) return;

    _emitLoaded(
      emit,
      payments: payments,
      activeOrderId: orderId,
      clearError: true,
    );
    await _loadOrderStatistics(orderId, emit);
  }

  Future<void> _onWatchFailed(
    String message,
    Emitter<PurchasePaymentState> emit,
  ) async {
    _emitLoaded(emit, errorMessage: message);
  }

  Future<void> _onClearMessages(Emitter<PurchasePaymentState> emit) async {
    _emitLoaded(emit, clearError: true, clearSuccess: true);
  }

  @override
  Future<void> close() async {
    await _cancelSubscription();
    await super.close();
  }
}
