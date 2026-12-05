import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/customer_payment.dart';

// =====================================================
// USE CASES
// =====================================================

import '../../domain/usecases/customer_payments/insert_customer_payment.dart'
    as insert_customer_payment;
import '../../domain/usecases/customer_payments/get_all_customer_payments.dart';
import '../../domain/usecases/customer_payments/get_customer_payment_allocated_amount.dart';
import '../../domain/usecases/customer_payments/get_customer_payment_by_id.dart';
import '../../domain/usecases/customer_payments/get_customer_payment_unallocated_amount.dart';
import '../../domain/usecases/customer_payments/get_customer_payments_by_customer.dart';
import '../../domain/usecases/customer_payments/get_customer_total_payments.dart';
import '../../domain/usecases/customer_payments/void_customer_payment.dart';
import '../../domain/usecases/customer_payments/watch_customer_payments.dart'
    as watch_customer_payments;

// =====================================================
// EVENT & STATE
// =====================================================

import 'customer_payments_event.dart';
import 'customer_payments_state.dart';

@injectable
class CustomerPaymentsBloc
    extends Bloc<CustomerPaymentsEvent, CustomerPaymentsState> {
  // =====================================================
  // USE CASE DEPENDENCIES
  // =====================================================

  final insert_customer_payment.InsertCustomerPayment _insertCustomerPayment;

  final GetAllCustomerPayments _getAllCustomerPayments;

  final GetCustomerPaymentById _getCustomerPaymentById;

  final GetCustomerPaymentsByCustomer _getCustomerPaymentsByCustomer;

  final watch_customer_payments.WatchCustomerPayments _watchCustomerPayments;

  final GetCustomerTotalPayments _getCustomerTotalPayments;

  final GetCustomerPaymentAllocatedAmount _getCustomerPaymentAllocatedAmount;

  final GetCustomerPaymentUnallocatedAmount
      _getCustomerPaymentUnallocatedAmount;

  final VoidCustomerPayment _voidCustomerPayment;

  // =====================================================
  // STREAM
  // =====================================================

  StreamSubscription<List<CustomerPayment>>? _paymentsSubscription;

  int? _currentCustomerId;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  CustomerPaymentsBloc(
    this._insertCustomerPayment,
    this._getAllCustomerPayments,
    this._getCustomerPaymentById,
    this._getCustomerPaymentsByCustomer,
    this._watchCustomerPayments,
    this._getCustomerTotalPayments,
    this._getCustomerPaymentAllocatedAmount,
    this._getCustomerPaymentUnallocatedAmount,
    this._voidCustomerPayment,
  ) : super(const CustomerPaymentsState()) {
    on<CustomerPaymentsEvent>(_onEvent);
  }

  // =====================================================
  // EVENT HANDLER
  // =====================================================

  Future<void> _onEvent(
    CustomerPaymentsEvent event,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    switch (event) {
      // -------------------------------------------------
      // LOAD ALL
      // -------------------------------------------------

      case LoadAllCustomerPayments():
        await _loadAll(emit);

      // -------------------------------------------------
      // LOAD BY ID
      // -------------------------------------------------

      case LoadCustomerPaymentById(:final paymentId):
        await _loadById(paymentId, emit);

      // -------------------------------------------------
      // LOAD BY CUSTOMER
      // -------------------------------------------------

      case LoadCustomerPaymentsByCustomer(:final customerId):
        await _loadByCustomer(customerId, emit);

      // -------------------------------------------------
      // WATCH CUSTOMER
      // -------------------------------------------------

      case WatchCustomerPayments(:final customerId):
        await _watchByCustomer(customerId, emit);

      // -------------------------------------------------
      // STREAM UPDATED
      // -------------------------------------------------

      case CustomerPaymentsStreamUpdated(
          :final customerId,
          :final payments,
        ):
        if (_currentCustomerId == customerId) {
          emit(state.copyWith(
            payments: payments,
            isWatching: true,
            errorMessage: null,
          ));
        }

      // -------------------------------------------------
      // STREAM FAILED
      // -------------------------------------------------

      case CustomerPaymentsWatchFailed(:final message):
        emit(state.copyWith(
          isWatching: false,
          errorMessage: message,
        ));

      // -------------------------------------------------
      // INSERT
      // -------------------------------------------------

      case InsertCustomerPayment(
          customerId: final customerId,
          paymentMethodId: final paymentMethodId,
          amount: final amount,
          referenceNumber: final referenceNumber,
          transactionReference: final transactionReference,
          paymentDate: final paymentDate,
          notes: final notes,
        ):
        await _insert(
          customerId: customerId,
          paymentMethodId: paymentMethodId,
          amount: amount,
          referenceNumber: referenceNumber,
          transactionReference: transactionReference,
          paymentDate: paymentDate,
          notes: notes,
          emit: emit,
        );
      // -------------------------------------------------
      // LOAD TOTAL
      // -------------------------------------------------

      case LoadCustomerTotalPayments(:final customerId):
        await _loadTotal(customerId, emit);

      // -------------------------------------------------
      // LOAD ALLOCATED
      // -------------------------------------------------

      case LoadCustomerPaymentAllocatedAmount(:final paymentId):
        await _loadAllocatedAmount(paymentId, emit);

      // -------------------------------------------------
      // LOAD UNALLOCATED
      // -------------------------------------------------

      case LoadCustomerPaymentUnallocatedAmount(:final paymentId):
        await _loadUnallocatedAmount(paymentId, emit);

      // -------------------------------------------------
      // VOID PAYMENT
      // -------------------------------------------------

      case VoidCustomerPaymentEvent(:final paymentId):
        await _voidPayment(paymentId, emit);

      // -------------------------------------------------
      // CLEAR MESSAGES
      // -------------------------------------------------

      case ClearCustomerPaymentMessages():
        emit(state.copyWith(
          errorMessage: null,
          successMessage: null,
          isSuccess: false,
        ));
    }
  }

  // =====================================================
  // LOAD ALL PAYMENTS
  // =====================================================

  Future<void> _loadAll(
    Emitter<CustomerPaymentsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      isSuccess: false,
    ));

    final result = await _getAllCustomerPayments().run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (payments) {
        emit(state.copyWith(
          isLoading: false,
          payments: payments,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD PAYMENT BY ID
  // =====================================================

  Future<void> _loadById(
    int paymentId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getCustomerPaymentById(paymentId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (payment) {
        emit(state.copyWith(
          isLoading: false,
          selectedPayment: payment,
          errorMessage: payment == null ? 'الدفعة غير موجودة' : null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD PAYMENTS BY CUSTOMER
  // =====================================================

  Future<void> _loadByCustomer(
    int customerId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getCustomerPaymentsByCustomer(customerId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (payments) {
        emit(state.copyWith(
          isLoading: false,
          payments: payments,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH PAYMENTS BY CUSTOMER
  // =====================================================

  Future<void> _watchByCustomer(
    int customerId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    // Cancel previous subscription.
    await _paymentsSubscription?.cancel();

    _paymentsSubscription = null;

    if (isClosed) return;

    _currentCustomerId = customerId;

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    final result = await _watchCustomerPayments(customerId).run();

    if (isClosed || _currentCustomerId != customerId) {
      return;
    }

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isWatching: false,
          errorMessage: error,
        ));
      },
      (stream) async {
        if (isClosed || _currentCustomerId != customerId) {
          return;
        }

        _paymentsSubscription = stream.listen(
          (payments) {
            if (isClosed || _currentCustomerId != customerId) {
              return;
            }

            add(CustomerPaymentsEvent.streamUpdated(
              customerId: customerId,
              payments: payments,
            ));
          },
          onError: (Object error) {
            if (isClosed || _currentCustomerId != customerId) {
              return;
            }

            add(CustomerPaymentsEvent.watchFailed(
              message: error.toString(),
            ));
          },
        );
      },
    );
  }

  // =====================================================
  // INSERT CUSTOMER PAYMENT
  // =====================================================

  Future<void> _insert({
    required int customerId,
    required int paymentMethodId,
    required double amount,
    String? referenceNumber,
    String? transactionReference,
    DateTime? paymentDate,
    String? notes,
    required Emitter<CustomerPaymentsState> emit,
  }) async {
    // Validate amount.
    if (amount <= 0) {
      emit(state.copyWith(
        errorMessage: 'يجب أن يكون مبلغ الدفعة أكبر من صفر',
        isSuccess: false,
      ));

      return;
    }

    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _insertCustomerPayment(
      customerId: customerId,
      paymentMethodId: paymentMethodId,
      amount: amount,
      referenceNumber: referenceNumber,
      transactionReference: transactionReference,
      paymentDate: paymentDate,
      notes: notes,
    ).run();

    if (isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          isSuccess: false,
          errorMessage: error,
        ));
      },
      (paymentId) async {
        emit(state.copyWith(
          isSaving: false,
          isSuccess: true,
          successMessage: 'تم تسجيل الدفعة بنجاح',
          errorMessage: null,
        ));

        // Refresh payments list.
        await _refreshCustomerPayments(customerId, emit);

        if (isClosed) return;

        // Load newly inserted payment.
        final paymentResult = await _getCustomerPaymentById(paymentId).run();

        if (isClosed) return;

        paymentResult.fold(
          (error) {
            emit(state.copyWith(errorMessage: error));
          },
          (payment) {
            if (payment != null) {
              emit(state.copyWith(
                selectedPayment: payment,
              ));
            }
          },
        );

        // Refresh customer total.
        await _loadTotal(customerId, emit);
      },
    );
  }

  // =====================================================
  // REFRESH CUSTOMER PAYMENTS
  // =====================================================

  Future<void> _refreshCustomerPayments(
    int customerId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    final result = await _getCustomerPaymentsByCustomer(customerId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (payments) {
        emit(state.copyWith(
          payments: payments,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD TOTAL PAYMENTS
  // =====================================================

  Future<void> _loadTotal(
    int customerId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    final result = await _getCustomerTotalPayments(customerId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (total) {
        emit(state.copyWith(
          totalPayments: total,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD ALLOCATED AMOUNT
  // =====================================================

  Future<void> _loadAllocatedAmount(
    int paymentId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    final result = await _getCustomerPaymentAllocatedAmount(paymentId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (amount) {
        emit(state.copyWith(
          allocatedAmount: amount,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD UNALLOCATED AMOUNT
  // =====================================================

  Future<void> _loadUnallocatedAmount(
    int paymentId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    final result = await _getCustomerPaymentUnallocatedAmount(paymentId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (amount) {
        emit(state.copyWith(
          unallocatedAmount: amount,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // VOID CUSTOMER PAYMENT
  // =====================================================

  Future<void> _voidPayment(
    int paymentId,
    Emitter<CustomerPaymentsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _voidCustomerPayment(paymentId).run();

    if (isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          isSuccess: false,
          errorMessage: error,
        ));
      },
      (_) async {
        // Update selected payment status.
        final selectedPayment = state.selectedPayment;

        emit(state.copyWith(
          isSaving: false,
          isSuccess: true,
          successMessage: 'تم إلغاء الدفعة بنجاح',
          selectedPayment: selectedPayment?.id == paymentId
              ? selectedPayment!.copyWith(status: 'voided')
              : selectedPayment,
        ));

        // Refresh current customer's payments.
        if (_currentCustomerId != null) {
          await _refreshCustomerPayments(
            _currentCustomerId!,
            emit,
          );

          if (isClosed) return;

          await _loadTotal(_currentCustomerId!, emit);
        }

        if (isClosed) return;

        // Refresh unallocated amount.
        await _loadUnallocatedAmount(paymentId, emit);

        if (isClosed) return;

        // Refresh allocated amount.
        await _loadAllocatedAmount(paymentId, emit);
      },
    );
  }

  // =====================================================
  // CLOSE BLOC
  // =====================================================

  @override
  Future<void> close() async {
    _currentCustomerId = null;

    await _paymentsSubscription?.cancel();

    _paymentsSubscription = null;

    await super.close();
  }
}
