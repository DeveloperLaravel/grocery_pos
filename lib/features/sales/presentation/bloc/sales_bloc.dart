import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_sale_items.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/sale.dart';
import '../../domain/usecases/get_all_sales.dart';
import '../../domain/usecases/get_sale_by_id.dart.dart';
import '../../domain/usecases/cancel_sale.dart';

import 'sales_event.dart';
import 'sales_state.dart';

@injectable
class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final GetAllSales _getSalesUseCase;
  final GetSaleById _getSaleDetailsUseCase;
  final CancelSale _cancelSaleUseCase;
  final GetSaleItems _getItems;
  int _detailsVersion = 0;
  int _watchVersion = 0;
  int _loadVersion = 0;

  StreamSubscription<List<Sale>>? _salesSubscription;

  SalesBloc(
    this._getSalesUseCase,
    this._getSaleDetailsUseCase,
    this._cancelSaleUseCase,
    this._getItems,
  ) : super(const SalesState()) {
    on<SalesEvent>(_onEvent);
  }

  // استقبال جميع أحداث Freezed
  Future<void> _onEvent(
    SalesEvent event,
    Emitter<SalesState> emit,
  ) async {
    switch (event) {
      case SalesLoadRequested():
        await _onLoadRequested(emit);

      case SalesWatchRequested():
        await _onWatchRequested(emit);

      case SalesWatchUpdated(:final sales):
        _onWatchUpdated(sales, emit);

      case SalesWatchFailed(:final message):
        _onWatchFailed(message, emit);

      case SalesSearchChanged(:final query):
        _onSearchChanged(query, emit);

      case SalesLimitChanged(:final limit):
        await _onLimitChanged(limit, emit);

      case SalesDetailsRequested(:final saleId):
        await _onDetailsRequested(saleId, emit);

      case SalesDetailsCleared():
        _onDetailsCleared(emit);

      case SalesCancelRequested(:final saleId):
        await _onCancelRequested(saleId, emit);

      case SalesMessagesCleared():
        _onMessagesCleared(emit);
    }
  }

  // تحميل المبيعات
  Future<void> _onLoadRequested(
    Emitter<SalesState> emit,
  ) async {
    final version = ++_loadVersion;
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );

    try {
      final result = await _getSalesUseCase(
        limit: state.limit,
      );

      if (emit.isDone || version != _loadVersion) return;
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isLoading: false,
              errorMessage: 'تعذر تحميل الفواتير',
            ),
          );
        },
        (sales) {
          emit(
            state.copyWith(
              sales: sales,
              isLoading: false,
              errorMessage: null,
            ),
          );
        },
      );
    } catch (error) {
      if (emit.isDone || version != _loadVersion) return;
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'تعذر تحديث الفواتير',
        ),
      );
    }
  }

  // مراقبة المبيعات بشكل مباشر
  Future<void> _onWatchRequested(
    Emitter<SalesState> emit,
  ) async {
    final version = ++_watchVersion;
    _loadVersion++;
    await _salesSubscription?.cancel();
    if (isClosed || emit.isDone || version != _watchVersion) return;

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: state.sales.isEmpty,
        errorMessage: null,
      ),
    );

    try {
      _salesSubscription = _getSalesUseCase.watch(limit: state.limit).listen(
        (sales) {
          if (!isClosed && version == _watchVersion) {
            add(SalesEvent.watchUpdated(sales));
          }
        },
        onError: (Object _) {
          if (!isClosed && version == _watchVersion) {
            add(const SalesEvent.watchFailed('تعذر تحديث الفواتير'));
          }
        },
      );
    } catch (_) {
      _onWatchFailed('تعذر بدء متابعة الفواتير', emit);
    }
  }

  // تحديث القائمة عند تغير قاعدة البيانات
  void _onWatchUpdated(
    List<Sale> sales,
    Emitter<SalesState> emit,
  ) {
    _loadVersion++;
    emit(
      state.copyWith(
        sales: sales,
        isLoading: false,
        isWatching: true,
        errorMessage: null,
      ),
    );
  }

  // خطأ المراقبة
  void _onWatchFailed(
    String message,
    Emitter<SalesState> emit,
  ) {
    emit(
      state.copyWith(
        isWatching: false,
        isLoading: false,
        errorMessage: message,
      ),
    );
  }

  // البحث
  void _onSearchChanged(
    String query,
    Emitter<SalesState> emit,
  ) {
    emit(
      state.copyWith(
        searchQuery: query,
      ),
    );
  }

  // تغيير عدد النتائج
  Future<void> _onLimitChanged(
    int limit,
    Emitter<SalesState> emit,
  ) async {
    if (limit <= 0 || limit == state.limit) return;

    emit(
      state.copyWith(
        limit: limit,
      ),
    );

    await _onWatchRequested(emit);
  }

  // جلب تفاصيل الفاتورة
  Future<void> _onDetailsRequested(
    int saleId,
    Emitter<SalesState> emit,
  ) async {
    final version = ++_detailsVersion;
    emit(state.copyWith(
      isLoadingDetails: true,
      selectedSale: null,
      selectedItems: const [],
      errorMessage: null,
    ));
    try {
      final result = await _getSaleDetailsUseCase(saleId);
      if (emit.isDone || version != _detailsVersion) return;
      final sale = result.fold((error) => throw error, (value) => value);
      if (sale == null) {
        emit(state.copyWith(
            isLoadingDetails: false, errorMessage: 'الفاتورة غير موجودة'));
        return;
      }
      final items = await _getItems(saleId);
      if (emit.isDone || version != _detailsVersion) return;
      emit(state.copyWith(
        selectedSale: sale,
        selectedItems: items.fold((error) => throw error, (value) => value),
        isLoadingDetails: false,
      ));
    } catch (_) {
      if (!emit.isDone && version == _detailsVersion) {
        emit(state.copyWith(
          isLoadingDetails: false,
          errorMessage: 'تعذر تحميل الفاتورة وبنودها',
        ));
      }
    }
  }

  // إغلاق التفاصيل
  void _onDetailsCleared(
    Emitter<SalesState> emit,
  ) {
    _detailsVersion++;
    emit(
      state.clearSelectedSale(),
    );
  }

  // إلغاء الفاتورة
  Future<void> _onCancelRequested(
    int saleId,
    Emitter<SalesState> emit,
  ) async {
    if (state.isCancelling) return;
    emit(
      state.copyWith(
        isCancelling: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final result = await _cancelSaleUseCase(
        saleId: saleId,
        reason: 'إلغاء الفاتورة',
      );

      await result.fold(
        (failure) async {
          emit(
            state.copyWith(
              isCancelling: false,
              errorMessage: 'تعذر الإلغاء. استخدم المرتجعات للفاتورة المكتملة',
            ),
          );
        },
        (success) async {
          if (!success) {
            emit(
              state.copyWith(
                isCancelling: false,
                errorMessage: 'تعذر إلغاء الفاتورة',
              ),
            );
            return;
          }

          emit(
            state.copyWith(
              isCancelling: false,
              successMessage: 'تم إلغاء الفاتورة بنجاح',
            ),
          );

          await _onLoadRequested(emit);
        },
      );
    } catch (error) {
      emit(
        state.copyWith(
          isCancelling: false,
          errorMessage: 'تعذر إلغاء الفاتورة',
        ),
      );
    }
  }

  // مسح رسائل الحالة
  void _onMessagesCleared(
    Emitter<SalesState> emit,
  ) {
    emit(
      state.copyWith(
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  @override
  Future<void> close() async {
    _watchVersion++;
    _loadVersion++;
    _detailsVersion++;
    await _salesSubscription?.cancel();
    return super.close();
  }
}
