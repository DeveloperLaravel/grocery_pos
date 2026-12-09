
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/brand.dart';
import '../../domain/usecases/create_brand.dart';
import '../../domain/usecases/delete_brand.dart';
import '../../domain/usecases/get_all_brands.dart';
import '../../domain/usecases/get_brand_by_id.dart';
import '../../domain/usecases/update_brand.dart';
import '../../domain/usecases/watch_all_brands.dart';

import 'brand_event.dart';
import 'brand_state.dart';

@injectable
class BrandBloc extends Bloc<BrandEvent, BrandState> {
  final GetAllBrands _getAllBrands;
  final GetBrandById _getBrandById;
  final WatchAllBrands _watchAllBrands;
  final CreateBrand _createBrand;
  final UpdateBrand _updateBrand;
  final DeleteBrand _deleteBrand;

  StreamSubscription<List<Brand>>? _brandsSubscription;

  BrandBloc(
    this._getAllBrands,
    this._getBrandById,
    this._watchAllBrands,
    this._createBrand,
    this._updateBrand,
    this._deleteBrand,
  ) : super(const BrandState()) {
    on<BrandLoadRequested>(_onLoadRequested);
    on<BrandWatchRequested>(_onWatchRequested);
    on<BrandGetByIdRequested>(_onGetByIdRequested);
    on<BrandBrandsUpdated>(_onBrandsUpdated);
    on<BrandWatchFailed>(_onWatchFailed);
    on<BrandCreateRequested>(_onCreateRequested);
    on<BrandUpdateRequested>(_onUpdateRequested);
    on<BrandDeleteRequested>(_onDeleteRequested);
    on<BrandSearchChanged>(_onSearchChanged);
    on<BrandClearMessages>(_onClearMessages);
  }

  // ==========================================
  // Load All Brands
  // ==========================================

  Future<void> _onLoadRequested(
    BrandLoadRequested event,
    Emitter<BrandState> emit,
  ) async {

          debugPrint('🔵 [BrandBloc] بدء جلب العلامات التجارية');
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    try {
      final brands = await _getAllBrands();
         debugPrint(
      '🟢 [BrandBloc] تم جلب ${brands.length} علامة تجارية',
    );

      emit(state.copyWith(
        brands: brands,
        filteredBrands: _filterBrands(
          brands,
          state.searchQuery,
        ),
        isLoading: false,
      ));
    // ignore: unused_catch_stack
    } catch (e, stackTrace) {
      debugPrint('🔴 [BrandBloc] خطأ في جلب العلامات التجارية: $e');
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  // ==========================================
  // Watch All Brands
  // ==========================================

  Future<void> _onWatchRequested(
    BrandWatchRequested event,
    Emitter<BrandState> emit,
  ) async {
    await _brandsSubscription?.cancel();

    emit(state.copyWith(
      isWatching: true,
      errorMessage: null,
    ));

    _brandsSubscription = _watchAllBrands().listen(
      (brands) {
        if (isClosed) return;

        add(BrandEvent.brandsUpdated(brands));
      },
      onError: (Object error) {
        if (isClosed) return;

        add(BrandEvent.watchFailed(error.toString()));
      },
    );
  }

  // ==========================================
  // Brands Updated From Stream
  // ==========================================

  void _onBrandsUpdated(
    BrandBrandsUpdated event,
    Emitter<BrandState> emit,
  ) {
    emit(state.copyWith(
      brands: event.brands,
      filteredBrands: _filterBrands(
        event.brands,
        state.searchQuery,
      ),
      isWatching: true,
    ));
  }

  // ==========================================
  // Watch Failed
  // ==========================================

  void _onWatchFailed(
    BrandWatchFailed event,
    Emitter<BrandState> emit,
  ) {
    emit(state.copyWith(
      isWatching: false,
      errorMessage: event.message,
    ));
  }

  // ==========================================
  // Get Brand By ID
  // ==========================================

  Future<void> _onGetByIdRequested(
    BrandGetByIdRequested event,
    Emitter<BrandState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      selectedBrand: null,
    ));

    try {
      final brand = await _getBrandById(event.id);

      emit(state.copyWith(
        selectedBrand: brand,
        isLoading: false,
        errorMessage: brand == null
            ? 'العلامة التجارية غير موجودة'
            : null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  // ==========================================
  // Create Brand
  // ==========================================

  Future<void> _onCreateRequested(
    BrandCreateRequested event,
    Emitter<BrandState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      await _createBrand(event.brand);

      final brands = await _getAllBrands();

      emit(state.copyWith(
        brands: brands,
        filteredBrands: _filterBrands(
          brands,
          state.searchQuery,
        ),
        isSaving: false,
        successMessage: 'تمت إضافة العلامة التجارية بنجاح',
      ));
    } catch (e) {
      emit(state.copyWith(
        isSaving: false,
        errorMessage: e.toString(),
      ));
    }
  }

  // ==========================================
  // Update Brand
  // ==========================================

  Future<void> _onUpdateRequested(
    BrandUpdateRequested event,
    Emitter<BrandState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final updated = await _updateBrand(event.brand);

      if (!updated) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: 'تعذر تعديل العلامة التجارية',
        ));
        return;
      }

      final brands = await _getAllBrands();

      emit(state.copyWith(
        brands: brands,
        filteredBrands: _filterBrands(
          brands,
          state.searchQuery,
        ),
        selectedBrand: event.brand,
        isSaving: false,
        successMessage: 'تم تعديل العلامة التجارية بنجاح',
      ));
    } catch (e) {
      emit(state.copyWith(
        isSaving: false,
        errorMessage: e.toString(),
      ));
    }
  }

  // ==========================================
  // Delete Brand
  // ==========================================

  Future<void> _onDeleteRequested(
    BrandDeleteRequested event,
    Emitter<BrandState> emit,
  ) async {
    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final deleted = await _deleteBrand(event.id);

      if (!deleted) {
        emit(state.copyWith(
          isDeleting: false,
          errorMessage: 'تعذر حذف العلامة التجارية',
        ));
        return;
      }

      final brands = await _getAllBrands();

      emit(state.copyWith(
        brands: brands,
        filteredBrands: _filterBrands(
          brands,
          state.searchQuery,
        ),
        selectedBrand: state.selectedBrand?.id == event.id
            ? null
            : state.selectedBrand,
        isDeleting: false,
        successMessage: 'تم حذف العلامة التجارية بنجاح',
      ));
    } catch (e) {
      emit(state.copyWith(
        isDeleting: false,
        errorMessage: e.toString(),
      ));
    }
  }

  // ==========================================
  // Search Brands
  // ==========================================

  void _onSearchChanged(
    BrandSearchChanged event,
    Emitter<BrandState> emit,
  ) {
    emit(state.copyWith(
      searchQuery: event.query,
      filteredBrands: _filterBrands(
        state.brands,
        event.query,
      ),
    ));
  }

  List<Brand> _filterBrands(
    List<Brand> brands,
    String query,
  ) {
    final value = query.trim().toLowerCase();

    if (value.isEmpty) {
      return brands;
    }

    return brands.where((brand) {
      final name = brand.name.toLowerCase();

      final description =
          (brand.description ?? '').toLowerCase();

      return name.contains(value) ||
          description.contains(value);
    }).toList();
  }

  // ==========================================
  // Clear Messages
  // ==========================================

  void _onClearMessages(
    BrandClearMessages event,
    Emitter<BrandState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // ==========================================
  // Close
  // ==========================================

  @override
  Future<void> close() async {
    await _brandsSubscription?.cancel();
    return super.close();
  }
}
