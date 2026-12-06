
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/price_list.dart';
import '../../domain/usecases/price_lists.dart';
import 'price_lists_event.dart';
import 'price_lists_state.dart';

@lazySingleton
class PriceListsBloc extends Bloc<PriceListsEvent, PriceListsState> {
  // =====================================================
  // USECASES
  // =====================================================

  final GetPriceLists _getPriceLists;
  final WatchPriceLists _watchPriceLists;
  final GetActivePriceLists _getActivePriceLists;
  final GetPriceListById _getPriceListById;
  final GetPriceListByCode _getPriceListByCode;
  final GetDefaultPriceList _getDefaultPriceList;
  final GetPriceListsByCustomer _getPriceListsByCustomer;
  final SearchPriceLists _searchPriceLists;
  final CreatePriceList _createPriceList;
  final UpdatePriceList _updatePriceList;
  final SetDefaultPriceList _setDefaultPriceList;
  final SetPriceListActive _setPriceListActive;
  final DeletePriceList _deletePriceList;

  // =====================================================
  // STREAM
  // =====================================================

  StreamSubscription<List<PriceList>>? _subscription;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  PriceListsBloc({
    required GetPriceLists getPriceLists,
    required WatchPriceLists watchPriceLists,
    required GetActivePriceLists getActivePriceLists,
    required GetPriceListById getPriceListById,
    required GetPriceListByCode getPriceListByCode,
    required GetDefaultPriceList getDefaultPriceList,
    required GetPriceListsByCustomer getPriceListsByCustomer,
    required SearchPriceLists searchPriceLists,
    required CreatePriceList createPriceList,
    required UpdatePriceList updatePriceList,
    required SetDefaultPriceList setDefaultPriceList,
    required SetPriceListActive setPriceListActive,
    required DeletePriceList deletePriceList,
  })  : _getPriceLists = getPriceLists,
        _watchPriceLists = watchPriceLists,
        _getActivePriceLists = getActivePriceLists,
        _getPriceListById = getPriceListById,
        _getPriceListByCode = getPriceListByCode,
        _getDefaultPriceList = getDefaultPriceList,
        _getPriceListsByCustomer = getPriceListsByCustomer,
        _searchPriceLists = searchPriceLists,
        _createPriceList = createPriceList,
        _updatePriceList = updatePriceList,
        _setDefaultPriceList = setDefaultPriceList,
        _setPriceListActive = setPriceListActive,
        _deletePriceList = deletePriceList,
        super(const PriceListsState()) {
    on<PriceListsEvent>(_onEvent);
  }

  // =====================================================
  // EVENT HANDLER
  // =====================================================

  Future<void> _onEvent(
    PriceListsEvent event,
    Emitter<PriceListsState> emit,
  ) async {
    await event.map<Future<void>>(
      streamUpdated: (e) async {
        emit(state.copyWith(
          status: PriceListsStatus.loaded,
          priceLists: e.lists,
          errorMessage: null,
        ));
      },
      streamError: (e) async {
        emit(state.copyWith(
          status: PriceListsStatus.failure,
          errorMessage: e.message,
        ));
      },
      load: (_) => _load(emit),
      watch: (_) => _watch(emit),
      search: (e) => _search(e.query, emit),
      getById: (e) => _getById(e.id, emit),
      getByCode: (e) => _getByCode(e.code, emit),
      getDefault: (_) => _getDefault(emit),
      getActive: (_) => _getActive(emit),
      getByCustomer: (e) => _getByCustomer(e.customerId, emit),
      create: (e) => _create(e.priceList, emit),
      update: (e) => _update(e.id, e.priceList, emit),
      setDefault: (e) => _setDefault(e.id, emit),
      setActive: (e) => _setActive(e.id, e.active, emit),
      delete: (e) => _delete(e.id, emit),
      clearMessages: (_) async => _clearMessages(emit),
    );
  }

  // =====================================================
  // LOAD
  // =====================================================

  Future<void> _load(Emitter<PriceListsState> emit) async {
    emit(state.copyWith(
      status: PriceListsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getPriceLists().run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          status: PriceListsStatus.failure,
          errorMessage: error,
        ));
      },
      (lists) {
        emit(state.copyWith(
          status: PriceListsStatus.loaded,
          priceLists: lists,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // WATCH
  // =====================================================

  Future<void> _watch(Emitter<PriceListsState> emit) async {
    await _subscription?.cancel();

    if (isClosed) return;

    _subscription = _watchPriceLists().listen(
      (lists) {
        if (!isClosed) add(PriceListsEvent.streamUpdated(lists: lists));
      },
      onError: (Object error) {
        if (!isClosed) {
          add(PriceListsEvent.streamError(message: error.toString()));
        }
      },
    );
  }

  // =====================================================
  // SEARCH
  // =====================================================

  Future<void> _search(
    String query,
    Emitter<PriceListsState> emit,
  ) async {
    if (query.trim().isEmpty) {
      emit(state.copyWith(
        searchResults: [],
        isSearching: false,
        errorMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isSearching: true,
      errorMessage: null,
    ));

    final result = await _searchPriceLists(query).run();

    if (isClosed) return;

    result.fold(
      (error) {
        emit(state.copyWith(
          isSearching: false,
          errorMessage: error,
        ));
      },
      (lists) {
        emit(state.copyWith(
          searchResults: lists,
          isSearching: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _getById(
    int id,
    Emitter<PriceListsState> emit,
  ) async {
    final result = await _getPriceListById(id).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (list) => emit(state.copyWith(
        selectedPriceList: list,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET BY CODE
  // =====================================================

  Future<void> _getByCode(
    String code,
    Emitter<PriceListsState> emit,
  ) async {
    final result = await _getPriceListByCode(code).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (list) => emit(state.copyWith(
        selectedPriceList: list,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET DEFAULT
  // =====================================================

  Future<void> _getDefault(Emitter<PriceListsState> emit) async {
    final result = await _getDefaultPriceList().run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (list) => emit(state.copyWith(
        defaultPriceList: list,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET ACTIVE
  // =====================================================

  Future<void> _getActive(Emitter<PriceListsState> emit) async {
    emit(state.copyWith(
      status: PriceListsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getActivePriceLists().run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        status: PriceListsStatus.failure,
        errorMessage: error,
      )),
      (lists) => emit(state.copyWith(
        status: PriceListsStatus.loaded,
        priceLists: lists,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET BY CUSTOMER
  // =====================================================

  Future<void> _getByCustomer(
    int customerId,
    Emitter<PriceListsState> emit,
  ) async {
    emit(state.copyWith(
      status: PriceListsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getPriceListsByCustomer(customerId).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        status: PriceListsStatus.failure,
        errorMessage: error,
      )),
      (lists) => emit(state.copyWith(
        status: PriceListsStatus.loaded,
        priceLists: lists,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _create(
    PriceList priceList,
    Emitter<PriceListsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _createPriceList(priceList).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (id) => emit(state.copyWith(
        isSubmitting: false,
        successMessage: 'تم إنشاء قائمة الأسعار بنجاح',
      )),
    );

    if (result.isRight()) {
      add(const PriceListsEvent.load());
    }
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _update(
    int id,
    PriceList priceList,
    Emitter<PriceListsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _updatePriceList(
      id: id,
      priceList: priceList,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (updated) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: updated
              ? 'تم تحديث قائمة الأسعار بنجاح'
              : 'لم يتم العثور على قائمة الأسعار',
        ));
      },
    );

    if (result.getRight().toNullable() == true) {
      add(const PriceListsEvent.load());
    }
  }

  // =====================================================
  // SET DEFAULT
  // =====================================================

  Future<void> _setDefault(
    int id,
    Emitter<PriceListsState> emit,
  ) async {
    final result = await _setDefaultPriceList(id).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (success) {
        emit(state.copyWith(
          successMessage: success
              ? 'تم تعيين قائمة الأسعار الافتراضية'
              : 'تعذر تعيين القائمة الافتراضية',
        ));

        if (success) add(const PriceListsEvent.load());
      },
    );
  }

  // =====================================================
  // SET ACTIVE
  // =====================================================

  Future<void> _setActive(
    int id,
    bool active,
    Emitter<PriceListsState> emit,
  ) async {
    final result = await _setPriceListActive(
      id: id,
      active: active,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (success) {
        emit(state.copyWith(
          successMessage: success
              ? (active ? 'تم تفعيل قائمة الأسعار' : 'تم إيقاف قائمة الأسعار')
              : 'لم يتم العثور على قائمة الأسعار',
        ));

        if (success) add(const PriceListsEvent.load());
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _delete(
    int id,
    Emitter<PriceListsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deletePriceList(id).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (deleted) {
        emit(state.copyWith(
          isSubmitting: false,
          selectedPriceList: state.selectedPriceList?.id == id
              ? null
              : state.selectedPriceList,
          successMessage: deleted
              ? 'تم حذف قائمة الأسعار بنجاح'
              : 'قائمة الأسعار غير موجودة',
        ));

        if (deleted) add(const PriceListsEvent.load());
      },
    );
  }

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================

  void _clearMessages(Emitter<PriceListsState> emit) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
