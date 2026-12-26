import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/coupon_usages_crud_usecases.dart';
import '../../domain/usecases/coupon_usages_query_usecases.dart';
import 'coupon_usages_event.dart';
import 'coupon_usages_state.dart';

@lazySingleton
class CouponUsagesBloc extends Bloc<CouponUsagesEvent, CouponUsagesState> {
  // =====================================================
  // QUERY USECASES
  // =====================================================

  final GetAllCouponUsages _getAllCouponUsages;
  final GetCouponUsagesByCoupon _getByCoupon;
  final GetCouponUsagesBySale _getBySale;
  final GetCouponUsagesByCustomer _getByCustomer;
  final WatchCouponUsages _watchByCoupon;
  final GetCustomerCouponUsageCount _getCustomerUsageCount;
  final GetTotalCouponUsageCount _getTotalUsageCount;

  // =====================================================
  // CRUD USECASES
  // =====================================================

  final RegisterCouponUsage _registerUsage;
  final ReverseCouponUsage _reverseUsage;

  StreamSubscription? _subscription;

  CouponUsagesBloc(
    this._getAllCouponUsages,
    this._getByCoupon,
    this._getBySale,
    this._getByCustomer,
    this._watchByCoupon,
    this._getCustomerUsageCount,
    this._getTotalUsageCount,
    this._registerUsage,
    this._reverseUsage,
  ) : super(const CouponUsagesState.initial()) {
    on<LoadAllCouponUsagesEvent>(_onLoadAll);
    on<LoadCouponUsagesByCouponEvent>(_onLoadByCoupon);
    on<LoadCouponUsagesBySaleEvent>(_onLoadBySale);
    on<LoadCouponUsagesByCustomerEvent>(_onLoadByCustomer);
    on<WatchCouponUsagesEvent>(_onWatchByCoupon);
    on<WatchUpdatedCouponUsagesEvent>(_onWatchUpdated);
    on<GetCustomerCouponUsageCountEvent>(_onGetCustomerCount);
    on<GetTotalCouponUsageCountEvent>(_onGetTotalCount);
    on<RegisterCouponUsageEvent>(_onRegister);
    on<ReverseCouponUsageEvent>(_onReverse);
    on<ClearCouponUsagesEvent>(_onClear);
    on<WatchFailedCouponUsagesEvent>((event, emit) {
      emit(CouponUsagesState.error(message: event.message));
    });
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllCouponUsagesEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getAllCouponUsages();

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (usages) => emit(
        CouponUsagesState.loaded(usages: usages),
      ),
    );
  }

  // =====================================================
  // LOAD BY COUPON
  // =====================================================

  Future<void> _onLoadByCoupon(
    LoadCouponUsagesByCouponEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getByCoupon(event.couponId);

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (usages) => emit(
        CouponUsagesState.loaded(usages: usages),
      ),
    );
  }

  // =====================================================
  // LOAD BY SALE
  // =====================================================

  Future<void> _onLoadBySale(
    LoadCouponUsagesBySaleEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getBySale(event.saleId);

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (usages) => emit(
        CouponUsagesState.loaded(usages: usages),
      ),
    );
  }

  // =====================================================
  // LOAD BY CUSTOMER
  // =====================================================

  Future<void> _onLoadByCustomer(
    LoadCouponUsagesByCustomerEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getByCustomer(event.customerId);

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (usages) => emit(
        CouponUsagesState.loaded(usages: usages),
      ),
    );
  }

  // =====================================================
  // WATCH BY COUPON
  // =====================================================

  Future<void> _onWatchByCoupon(
    WatchCouponUsagesEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    await _subscription?.cancel();

    emit(const CouponUsagesState.loading());

    _subscription = _watchByCoupon(event.couponId).listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (error) {
            if (!isClosed) {
              add(const CouponUsagesEvent.clear());
            }
          },
          (usages) {
            if (!isClosed) {
              add(
                CouponUsagesEvent.watchUpdated(usages),
              );
            }
          },
        );
      },
      onError: (error) {
        if (!isClosed) {
          add(const CouponUsagesEvent.loadAll());
        }
      },
    );
  }

  // =====================================================
  // WATCH UPDATED
  // =====================================================

  void _onWatchUpdated(
    WatchUpdatedCouponUsagesEvent event,
    Emitter<CouponUsagesState> emit,
  ) {
    emit(
      CouponUsagesState.loaded(
        usages: event.usages,
      ),
    );
  }

  // =====================================================
  // CUSTOMER USAGE COUNT
  // =====================================================

  Future<void> _onGetCustomerCount(
    GetCustomerCouponUsageCountEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getCustomerUsageCount(
      couponId: event.couponId,
      customerId: event.customerId,
    );

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (count) => emit(
        CouponUsagesState.countLoaded(
          count: count,
          couponId: event.couponId,
          customerId: event.customerId,
        ),
      ),
    );
  }

  // =====================================================
  // TOTAL USAGE COUNT
  // =====================================================

  Future<void> _onGetTotalCount(
    GetTotalCouponUsageCountEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _getTotalUsageCount(event.couponId);

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (count) => emit(
        CouponUsagesState.countLoaded(
          count: count,
          couponId: event.couponId,
        ),
      ),
    );
  }

  // =====================================================
  // REGISTER USAGE
  // =====================================================

  Future<void> _onRegister(
    RegisterCouponUsageEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _registerUsage(event.input).run();

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (id) => emit(
        CouponUsagesState.operationSuccess(
          message: 'تم تسجيل استخدام القسيمة بنجاح',
          id: id,
        ),
      ),
    );
  }

  // =====================================================
  // REVERSE USAGE
  // =====================================================

  Future<void> _onReverse(
    ReverseCouponUsageEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    emit(const CouponUsagesState.loading());

    final result = await _reverseUsage(event.usageId).run();

    result.fold(
      (error) => emit(
        CouponUsagesState.error(message: error),
      ),
      (success) {
        if (success) {
          emit(
            CouponUsagesState.reversed(
              usageId: event.usageId,
            ),
          );
        } else {
          emit(
            const CouponUsagesState.error(
              message: 'الاستخدام غير موجود أو تم عكسه مسبقاً',
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // CLEAR
  // =====================================================

  Future<void> _onClear(
    ClearCouponUsagesEvent event,
    Emitter<CouponUsagesState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;

    emit(const CouponUsagesState.initial());
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
