import '../../domain/entities/payment_method_input.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/payment_method.dart';
import '../../domain/usecases/payment_methods_usecases.dart';
import 'payment_methods_event.dart';
import 'payment_methods_state.dart';

@injectable
class PaymentMethodsBloc
    extends Bloc<PaymentMethodsEvent, PaymentMethodsState> {
  // =====================================================
  // USE CASES
  // =====================================================

  final CreatePaymentMethod _createPaymentMethod;
  final UpdatePaymentMethod _updatePaymentMethod;
  final GetAllPaymentMethods _getAllPaymentMethods;
  final GetPaymentMethodById _getPaymentMethodById;
  final GetDefaultPaymentMethod _getDefaultPaymentMethod;
  final WatchAllPaymentMethods _watchAllPaymentMethods;
  final WatchActivePaymentMethods _watchActivePaymentMethods;
  final SearchPaymentMethods _searchPaymentMethods;
  final SetDefaultPaymentMethod _setDefaultPaymentMethod;
  final ActivatePaymentMethod _activatePaymentMethod;
  final DeactivatePaymentMethod _deactivatePaymentMethod;
  final DeletePaymentMethod _deletePaymentMethod;
  final IsPaymentMethodCodeExists _isPaymentMethodCodeExists;
  final CountPaymentMethods _countPaymentMethods;

  // =====================================================
  // SUBSCRIPTION
  // =====================================================

  void submitMethod({
    PaymentMethod? old,
    required String name,
    required String code,
    required String description,
    required PaymentMethodType type,
    required String accountName,
    required String accountNumber,
    required String bankName,
    required bool active,
    required bool preferred,
    required String order,
  }) {
    final method = PaymentInput.build(
      old: old,
      name: name,
      code: code,
      description: description,
      type: type,
      accountName: accountName,
      accountNumber: accountNumber,
      bankName: bankName,
      active: active,
      preferred: preferred,
      order: order,
    );
    add(
      old == null
          ? PaymentMethodsEvent.create(method)
          : PaymentMethodsEvent.update(method),
    );
  }

  StreamSubscription? _subscription;

  PaymentMethodsBloc(
    this._createPaymentMethod,
    this._updatePaymentMethod,
    this._getAllPaymentMethods,
    this._getPaymentMethodById,
    this._getDefaultPaymentMethod,
    this._watchAllPaymentMethods,
    this._watchActivePaymentMethods,
    this._searchPaymentMethods,
    this._setDefaultPaymentMethod,
    this._activatePaymentMethod,
    this._deactivatePaymentMethod,
    this._deletePaymentMethod,
    this._isPaymentMethodCodeExists,
    this._countPaymentMethods,
  ) : super(PaymentMethodsState.initial()) {
    // LOAD
    on<LoadPaymentMethods>(_onLoad);
    on<LoadPaymentMethodById>(_onLoadById);
    on<LoadDefaultPaymentMethod>(_onLoadDefault);

    // WATCH
    on<WatchAllPaymentMethodsEvent>(_onWatchAll);
    on<WatchActivePaymentMethodsEvent>(_onWatchActive);

    // CREATE / UPDATE
    on<CreatePaymentMethodEvent>(_onCreate);
    on<UpdatePaymentMethodEvent>(_onUpdate);

    // SEARCH
    on<SearchPaymentMethodsEvent>(_onSearch);

    // DEFAULT
    on<SetDefaultPaymentMethodEvent>(_onSetDefault);

    // ACTIVATE / DEACTIVATE
    on<ActivatePaymentMethodEvent>(_onActivate);
    on<DeactivatePaymentMethodEvent>(_onDeactivate);

    // DELETE
    on<DeletePaymentMethodEvent>(_onDelete);

    // VALIDATION
    on<CheckPaymentMethodCodeEvent>(_onCheckCode);

    // COUNT
    on<CountPaymentMethodsEvent>(_onCount);

    // RESET
    on<ResetPaymentMethodsMessageEvent>(_onResetMessage);
    on<WatchPaymentMethodsResultEvent>(_onWatchResult);
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoad(
    LoadPaymentMethods event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getAllPaymentMethods();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (methods) {
        emit(state.copyWith(isLoading: false, methods: methods));
      },
    );
  }

  // =====================================================
  // LOAD BY ID
  // =====================================================
  void _onWatchResult(
    WatchPaymentMethodsResultEvent event,
    Emitter<PaymentMethodsState> emit,
  ) {
    event.result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (methods) {
        emit(state.copyWith(isLoading: false, methods: methods));
      },
    );
  }

  Future<void> _onLoadById(
    LoadPaymentMethodById event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPaymentMethodById(event.id);

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (method) {
        emit(state.copyWith(isLoading: false, selectedMethod: method));
      },
    );
  }

  // =====================================================
  // LOAD DEFAULT
  // =====================================================

  Future<void> _onLoadDefault(
    LoadDefaultPaymentMethod event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getDefaultPaymentMethod();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (method) {
        emit(state.copyWith(isLoading: false, selectedMethod: method));
      },
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _onWatchAll(
    WatchAllPaymentMethodsEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    await _cancelSubscription();

    emit(state.copyWith(isLoading: true, errorMessage: null));

    _subscription = _watchAllPaymentMethods().listen(
      (result) {
        if (!isClosed) {
          add(PaymentMethodsEvent.watchResult(result));
        }
      },
      onError: (error) {
        if (!isClosed) {
          add(PaymentMethodsEvent.watchResult(Left(error.toString())));
        }
      },
    );
  }

  // =====================================================
  // WATCH ACTIVE
  // =====================================================

  Future<void> _onWatchActive(
    WatchActivePaymentMethodsEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    await _cancelSubscription();

    emit(state.copyWith(isLoading: true, errorMessage: null));

    _subscription = _watchActivePaymentMethods().listen(
      (result) {
        if (!isClosed) {
          add(PaymentMethodsEvent.watchResult(result));
        }
      },
      onError: (error) {
        if (!isClosed) {
          add(PaymentMethodsEvent.watchResult(Left(error.toString())));
        }
      },
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _onCreate(
    CreatePaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _createPaymentMethod(event.method);

    await result.fold<Future<void>>(
      (error) async {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage:
                error.contains('UNIQUE constraint failed: payment_methods.code')
                ? 'رمز طريقة الدفع مستخدم بالفعل'
                : error,
          ),
        );
      },
      (id) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم إضافة طريقة الدفع',
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    UpdatePaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _updatePaymentMethod(event.method);

    await result.fold<Future<void>>(
      (error) async {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage:
                error.contains('UNIQUE constraint failed: payment_methods.code')
                ? 'رمز طريقة الدفع مستخدم بالفعل'
                : error,
          ),
        );
      },
      (updated) async {
        if (!updated) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تعديل طريقة الدفع',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تعديل طريقة الدفع',
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _onSearch(
    SearchPaymentMethodsEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      add(const PaymentMethodsEvent.load());
      return;
    }

    emit(state.copyWith(isSearching: true, errorMessage: null));

    final result = await _searchPaymentMethods(event.query.trim());

    result.fold(
      (error) {
        emit(state.copyWith(isSearching: false, errorMessage: error));
      },
      (methods) {
        emit(state.copyWith(isSearching: false, methods: methods));
      },
    );
  }

  // =====================================================
  // SET DEFAULT
  // =====================================================

  Future<void> _onSetDefault(
    SetDefaultPaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _setDefaultPaymentMethod(event.id);

    await result.fold<Future<void>>(
      (error) async {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage:
                error.contains('UNIQUE constraint failed: payment_methods.code')
                ? 'رمز طريقة الدفع مستخدم بالفعل'
                : error,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تغيير طريقة الدفع الافتراضية',
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // ACTIVATE
  // =====================================================

  Future<void> _onActivate(
    ActivatePaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _activatePaymentMethod(event.id);

    await result.fold<Future<void>>(
      (error) async {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage:
                error.contains('UNIQUE constraint failed: payment_methods.code')
                ? 'رمز طريقة الدفع مستخدم بالفعل'
                : error,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تفعيل طريقة الدفع',
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // DEACTIVATE
  // =====================================================

  Future<void> _onDeactivate(
    DeactivatePaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _deactivatePaymentMethod(event.id);

    await result.fold<Future<void>>(
      (error) async {
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage:
                error.contains('UNIQUE constraint failed: payment_methods.code')
                ? 'رمز طريقة الدفع مستخدم بالفعل'
                : error,
          ),
        );
      },
      (_) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تعطيل طريقة الدفع',
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    DeletePaymentMethodEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    if (state.isSaving || state.isDeleting) return;
    emit(
      state.copyWith(
        isDeleting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _deletePaymentMethod(event.id);

    await result.fold<Future<void>>(
      (error) async {
        emit(state.copyWith(isDeleting: false, errorMessage: error));
      },
      (_) async {
        emit(
          state.copyWith(
            isDeleting: false,
            successMessage: 'تم حذف طريقة الدفع',
            selectedMethod: state.selectedMethod?.id == event.id
                ? null
                : state.selectedMethod,
          ),
        );

        await _refreshMethods(emit);
      },
    );
  }

  // =====================================================
  // CHECK CODE
  // =====================================================

  Future<void> _onCheckCode(
    CheckPaymentMethodCodeEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, codeExists: null));

    final result = await _isPaymentMethodCodeExists(
      event.code,
      excludeId: event.excludeId,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error));
      },
      (exists) {
        emit(state.copyWith(isLoading: false, codeExists: exists));
      },
    );
  }

  // =====================================================
  // COUNT
  // =====================================================

  Future<void> _onCount(
    CountPaymentMethodsEvent event,
    Emitter<PaymentMethodsState> emit,
  ) async {
    final result = await _countPaymentMethods();

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (count) {
        emit(state.copyWith(count: count));
      },
    );
  }

  // =====================================================
  // RESET MESSAGE
  // =====================================================

  void _onResetMessage(
    ResetPaymentMethodsMessageEvent event,
    Emitter<PaymentMethodsState> emit,
  ) {
    emit(
      state.copyWith(
        errorMessage: null,
        successMessage: null,
        codeExists: null,
      ),
    );
  }

  // =====================================================
  // REFRESH
  // =====================================================

  Future<void> _refreshMethods(Emitter<PaymentMethodsState> emit) async {
    final results = await Future.wait([
      _getAllPaymentMethods(),
      _countPaymentMethods(),
    ]);

    if (isClosed) return;

    final methodsResult = results[0] as Either<String, List<PaymentMethod>>;
    final countResult = results[1] as Either<String, int>;

    methodsResult.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (methods) {
        emit(state.copyWith(methods: methods));
      },
    );

    countResult.fold(
      (error) {
        emit(state.copyWith(errorMessage: error));
      },
      (count) {
        emit(state.copyWith(count: count));
      },
    );
  }

  // =====================================================
  // CANCEL SUBSCRIPTION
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
    return super.close();
  }
}

extension PaymentView on PaymentMethodsState {
  Map<int, String> optionsFor(int? current) => {
    for (final item in methods)
      if (item.isActive || item.id == current) item.id: item.name,
  };
  int get activeCount => methods.where((m) => m.isActive).length;
  int get inactiveCount => methods.length - activeCount;
  List<PaymentMethod> matching(
    String search,
    String Function(PaymentMethodType) label,
  ) {
    final q = search.trim().toLowerCase();
    return q.isEmpty
        ? methods
        : methods
              .where(
                (m) =>
                    m.name.toLowerCase().contains(q) ||
                    m.code.toLowerCase().contains(q) ||
                    label(m.type).contains(q),
              )
              .toList(growable: false);
  }
}
