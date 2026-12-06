
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';


import '../../domain/usecases/coupons_crud_usecases.dart';
import '../../domain/usecases/coupons_query_usecases.dart';
import 'coupons_event.dart';
import 'coupons_state.dart';

@lazySingleton
class CouponsBloc extends Bloc<CouponsEvent, CouponsState> {
  // =====================================================
  // QUERY USECASES
  // =====================================================

  final GetAllCoupons _getAllCoupons;
  final WatchAllCoupons _watchAllCoupons;
  final GetCouponById _getCouponById;
  final GetCouponByCode _getCouponByCode;
  final GetActiveCoupons _getActiveCoupons;
  final ValidateCoupon _validateCoupon;
  final SearchCoupons _searchCoupons;

  // =====================================================
  // CRUD USECASES
  // =====================================================

  final CreateCoupon _createCoupon;
  final UpdateCoupon _updateCoupon;
  final SetCouponActive _setCouponActive;
  final DeleteCoupon _deleteCoupon;

  StreamSubscription? _subscription;

  CouponsBloc(
    this._getAllCoupons,
    this._watchAllCoupons,
    this._getCouponById,
    this._getCouponByCode,
    this._getActiveCoupons,
    this._validateCoupon,
    this._searchCoupons,
    this._createCoupon,
    this._updateCoupon,
    this._setCouponActive,
    this._deleteCoupon,
  ) : super(const CouponsState.initial()) {
    on<LoadAllCouponsEvent>(_onLoadAll);
    on<WatchAllCouponsEvent>(_onWatchAll);
    on<GetCouponByIdEvent>(_onGetById);
    on<GetCouponByCodeEvent>(_onGetByCode);
    on<LoadActiveCouponsEvent>(_onLoadActive);
    on<ValidateCouponEvent>(_onValidate);
    on<SearchCouponsEvent>(_onSearch);
    on<CreateCouponEvent>(_onCreate);
    on<UpdateCouponEvent>(_onUpdate);
    on<SetCouponActiveEvent>(_onSetActive);
    on<DeleteCouponEvent>(_onDelete);
    on<ClearSelectedCouponEvent>(_onClearSelected);
    on<ClearCouponsMessageEvent>(_onClearMessage);
    on<WatchUpdatedCouponsEvent>((event, emit) {
  emit(CouponsState.loaded(coupons: event.coupons));
});
on<WatchUpdatedCouponsEvent>((event, emit) {
  emit(CouponsState.loaded(coupons: event.coupons));
});

on<WatchFailedCouponsEvent>((event, emit) {
  emit(CouponsState.error(message: event.message));
});
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllCouponsEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _getAllCoupons();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupons) => emit(
        CouponsState.loaded(coupons: coupons),
      ),
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

 
Future<void> _onWatchAll(
  WatchAllCouponsEvent event,
  Emitter<CouponsState> emit,
) async {
  await _subscription?.cancel();

  emit(const CouponsState.loading());

  _subscription = _watchAllCoupons().listen(
    (result) {
      if (isClosed) return;

      result.fold(
        (error) {
          if (!isClosed) {
            add(CouponsEvent.watchFailed(error));
          }
        },
        (coupons) {
          if (!isClosed) {
            add(CouponsEvent.watchUpdated(coupons));
          }
        },
      );
    },
    onError: (error) {
      if (!isClosed) {
        add(CouponsEvent.watchFailed(error.toString()));
      }
    },
  );
}
  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _onGetById(
    GetCouponByIdEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _getCouponById(event.id);

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupon) => emit(
        CouponsState.selected(coupon: coupon),
      ),
    );
  }

  // =====================================================
  // GET BY CODE
  // =====================================================

  Future<void> _onGetByCode(
    GetCouponByCodeEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _getCouponByCode(event.code);

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupon) => emit(
        CouponsState.selected(coupon: coupon),
      ),
    );
  }

  // =====================================================
  // LOAD ACTIVE
  // =====================================================

  Future<void> _onLoadActive(
    LoadActiveCouponsEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _getActiveCoupons();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupons) => emit(
        CouponsState.activeLoaded(coupons: coupons),
      ),
    );
  }

  // =====================================================
  // VALIDATE
  // =====================================================

  Future<void> _onValidate(
    ValidateCouponEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _validateCoupon(event.code);

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupon) => emit(
        CouponsState.validationResult(
          coupon: coupon,
          code: event.code,
        ),
      ),
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _onSearch(
    SearchCouponsEvent event,
    Emitter<CouponsState> emit,
  ) async {
    final query = event.query.trim();

    if (query.isEmpty) {
      add(const CouponsEvent.loadAll());
      return;
    }

    emit(const CouponsState.loading());

    final result = await _searchCoupons(query);

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (coupons) => emit(
        CouponsState.searchLoaded(
          coupons: coupons,
          query: query,
        ),
      ),
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _onCreate(
    CreateCouponEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _createCoupon(event.input).run();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (id) => emit(
        CouponsState.operationSuccess(
          message: 'تم إنشاء القسيمة بنجاح',
          id: id,
        ),
      ),
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    UpdateCouponEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _updateCoupon(event.coupon).run();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (success) {
        if (success) {
          emit(
            CouponsState.operationSuccess(
              message: 'تم تعديل القسيمة بنجاح',
              id: event.coupon.id,
            ),
          );
        } else {
          emit(
            const CouponsState.error(
              message: 'لم يتم العثور على القسيمة',
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // SET ACTIVE
  // =====================================================

  Future<void> _onSetActive(
    SetCouponActiveEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _setCouponActive(
      id: event.id,
      active: event.active,
    ).run();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (success) {
        if (success) {
          emit(
            CouponsState.operationSuccess(
              message: event.active
                  ? 'تم تفعيل القسيمة بنجاح'
                  : 'تم تعطيل القسيمة بنجاح',
              id: event.id,
            ),
          );
        } else {
          emit(
            const CouponsState.error(
              message: 'لم يتم العثور على القسيمة',
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    DeleteCouponEvent event,
    Emitter<CouponsState> emit,
  ) async {
    emit(const CouponsState.loading());

    final result = await _deleteCoupon(event.id).run();

    result.fold(
      (error) => emit(CouponsState.error(message: error)),
      (deleted) {
        if (deleted > 0) {
          emit(CouponsState.deleted(id: event.id));
        } else {
          emit(
            const CouponsState.error(
              message: 'لم يتم العثور على القسيمة',
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // CLEAR SELECTED
  // =====================================================

  void _onClearSelected(
    ClearSelectedCouponEvent event,
    Emitter<CouponsState> emit,
  ) {
    emit(const CouponsState.initial());
  }

  // =====================================================
  // CLEAR MESSAGE
  // =====================================================

  void _onClearMessage(
    ClearCouponsMessageEvent event,
    Emitter<CouponsState> emit,
  ) {
    emit(const CouponsState.initial());
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
