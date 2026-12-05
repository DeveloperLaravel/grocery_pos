
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/customer_payment_allocation.dart';
import '../../domain/usecases/allocations/allocate_customer_payment.dart';
import '../../domain/usecases/allocations/delete_customer_payment_allocation.dart';
import '../../domain/usecases/allocations/get_allocations_by_payment.dart';
import '../../domain/usecases/allocations/get_allocations_by_sale.dart';
import '../../domain/usecases/allocations/watch_allocations_by_payment.dart';
import 'customer_payment_allocations_event.dart';
import 'customer_payment_allocations_state.dart';


@injectable
class CustomerPaymentAllocationsBloc extends Bloc<
    CustomerPaymentAllocationsEvent,
    CustomerPaymentAllocationsState> {

  final AllocateCustomerPayment _allocateCustomerPayment;

  final GetAllocationsByPayment _getAllocationsByPayment;

  final GetAllocationsBySale _getAllocationsBySale;

  final WatchAllocationsByPayment _watchAllocationsByPayment;

  final DeleteCustomerPaymentAllocation
      _deleteCustomerPaymentAllocation;

  StreamSubscription<List<CustomerPaymentAllocation>>?
      _allocationsSubscription;

  int? _currentPaymentId;

  CustomerPaymentAllocationsBloc(
    this._allocateCustomerPayment,
    this._getAllocationsByPayment,
    this._getAllocationsBySale,
    this._watchAllocationsByPayment,
    this._deleteCustomerPaymentAllocation,
  ) : super(const CustomerPaymentAllocationsState()) {

    on<CustomerPaymentAllocationsEvent>(_onEvent);
  }

  // =====================================================
  // EVENT HANDLER
  // =====================================================

  Future<void> _onEvent(
    CustomerPaymentAllocationsEvent event,
    Emitter<CustomerPaymentAllocationsState> emit,
  ) async {
    switch (event) {

      case AllocateCustomerPaymentEvent(
          :final customerPaymentId,
          :final saleId,
          :final amount,
        ):
        await _allocate(
          customerPaymentId: customerPaymentId,
          saleId: saleId,
          amount: amount,
          emit: emit,
        );

      case LoadAllocationsByPaymentEvent(:final paymentId):
        await _loadByPayment(paymentId, emit);

      case LoadAllocationsBySaleEvent(:final saleId):
        await _loadBySale(saleId, emit);

      case WatchAllocationsByPaymentEvent(:final paymentId):
        await _watchByPayment(paymentId, emit);

      case DeleteCustomerPaymentAllocationEvent(:final allocationId):
        await _deleteAllocation(allocationId, emit);

      case ClearCustomerPaymentAllocationMessages():
        emit(state.copyWith(
          errorMessage: null,
          successMessage: null,
          isSuccess: false,
        ));
    }
  }

  // =====================================================
  // LOAD ALLOCATIONS BY PAYMENT
  // =====================================================

  Future<void> _loadByPayment(
    int paymentId,
    Emitter<CustomerPaymentAllocationsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      selectedPaymentId: paymentId,
    ));

    final result =
        await _getAllocationsByPayment(paymentId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (allocations) {
        emit(state.copyWith(
          isLoading: false,
          allocations: allocations,
          totalAllocated: _calculateTotal(allocations),
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // LOAD ALLOCATIONS BY SALE
  // =====================================================

  Future<void> _loadBySale(
    int saleId,
    Emitter<CustomerPaymentAllocationsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      selectedSaleId: saleId,
    ));

    final result = await _getAllocationsBySale(saleId).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
      },
      (allocations) {
        emit(state.copyWith(
          isLoading: false,
          allocations: allocations,
          totalAllocated: _calculateTotal(allocations),
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH ALLOCATIONS BY PAYMENT
  // =====================================================

  Future<void> _watchByPayment(
    int paymentId,
    Emitter<CustomerPaymentAllocationsState> emit,
  ) async {
    if (_currentPaymentId != paymentId) {
      await _allocationsSubscription?.cancel();
      _allocationsSubscription = null;
    }

    _currentPaymentId = paymentId;

    emit(state.copyWith(
      isWatching: true,
      selectedPaymentId: paymentId,
      errorMessage: null,
    ));

    final result =
        await _watchAllocationsByPayment(paymentId).run();

    if (isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isWatching: false,
          errorMessage: error,
        ));
      },
      (stream) async {
        await _allocationsSubscription?.cancel();

        if (isClosed) return;

        _allocationsSubscription = stream.listen(
          (allocations) {
            if (isClosed || _currentPaymentId != paymentId) {
              return;
            }

            emit(state.copyWith(
              allocations: allocations,
              totalAllocated: _calculateTotal(allocations),
              isWatching: true,
              errorMessage: null,
            ));
          },
          onError: (Object error) {
            if (isClosed) return;

            emit(state.copyWith(
              isWatching: false,
              errorMessage: error.toString(),
            ));
          },
        );
      },
    );
  }

  // =====================================================
  // ALLOCATE PAYMENT
  // =====================================================

  Future<void> _allocate({
    required int customerPaymentId,
    required int saleId,
    required double amount,
    required Emitter<CustomerPaymentAllocationsState> emit,
  }) async {
    if (amount <= 0) {
      emit(state.copyWith(
        errorMessage: 'يجب أن يكون مبلغ التوزيع أكبر من صفر',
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

    final result = await _allocateCustomerPayment(
      customerPaymentId: customerPaymentId,
      saleId: saleId,
      amount: amount,
    ).run();

    if (isClosed) return;

    await result.fold(
      (error) async {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: error,
          isSuccess: false,
        ));
      },
      (allocationId) async {
        emit(state.copyWith(
          isSaving: false,
          isSuccess: true,
          successMessage: 'تم توزيع الدفعة على الفاتورة بنجاح',
          errorMessage: null,
          selectedPaymentId: customerPaymentId,
          selectedSaleId: saleId,
        ));

        // Refresh payment allocations.
        if (_currentPaymentId == customerPaymentId) {
          final refresh =
              await _getAllocationsByPayment(customerPaymentId).run();

          if (isClosed) return;

          refresh.fold(
            (error) {
              emit(state.copyWith(errorMessage: error));
            },
            (allocations) {
              emit(state.copyWith(
                allocations: allocations,
                totalAllocated: _calculateTotal(allocations),
              ));
            },
          );
        } else if (state.selectedPaymentId == customerPaymentId) {
          final refresh =
              await _getAllocationsByPayment(customerPaymentId).run();

          if (isClosed) return;

          refresh.fold(
            (error) {
              emit(state.copyWith(errorMessage: error));
            },
            (allocations) {
              emit(state.copyWith(
                allocations: allocations,
                totalAllocated: _calculateTotal(allocations),
              ));
            },
          );
        }

        // Keep allocationId available through the success result
        // in the database; the allocations list is the source of truth.
        assert(allocationId > 0);
      },
    );
  }

  // =====================================================
  // DELETE / REVERSE ALLOCATION
  // =====================================================

  Future<void> _deleteAllocation(
    int allocationId,
    Emitter<CustomerPaymentAllocationsState> emit,
  ) async {
    final existingAllocation = state.allocations
        .where((item) => item.id == allocationId)
        .firstOrNull;

    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result =
        await _deleteCustomerPaymentAllocation(allocationId).run();

    if (isClosed) return;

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
          isSuccess: true,
          successMessage: 'تم عكس توزيع الدفعة بنجاح',
          errorMessage: null,
        ));

        // Refresh payment allocations.
        if (_currentPaymentId != null) {
          final refresh = await _getAllocationsByPayment(
            _currentPaymentId!,
          ).run();

          if (isClosed) return;

          refresh.fold(
            (error) {
              emit(state.copyWith(errorMessage: error));
            },
            (allocations) {
              emit(state.copyWith(
                allocations: allocations,
                totalAllocated: _calculateTotal(allocations),
              ));
            },
          );
        } else if (existingAllocation != null &&
            state.selectedPaymentId ==
                existingAllocation.customerPaymentId) {
          final refresh = await _getAllocationsByPayment(
            existingAllocation.customerPaymentId,
          ).run();

          if (isClosed) return;

          refresh.fold(
            (error) {
              emit(state.copyWith(errorMessage: error));
            },
            (allocations) {
              emit(state.copyWith(
                allocations: allocations,
                totalAllocated: _calculateTotal(allocations),
              ));
            },
          );
        }
      },
    );
  }

  // =====================================================
  // CALCULATE TOTAL
  // =====================================================

  double _calculateTotal(
    List<CustomerPaymentAllocation> allocations,
  ) {
    return allocations.fold<double>(
      0.0,
      (total, allocation) => total + allocation.amount,
    );
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    _currentPaymentId = null;
    await _allocationsSubscription?.cancel();
    return super.close();
  }
}
