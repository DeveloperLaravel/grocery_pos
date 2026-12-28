import '../../domain/usecases/manage_groups.dart';
import 'package:grocery_pos/core/services/image_storage_service.dart';
import 'package:grocery_pos/features/master_data/brands/domain/entities/brand.dart';
import 'package:grocery_pos/features/master_data/categories/domain/entities/category.dart';
import '../../domain/usecases/manage_catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import '../../domain/entities/catalog.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/product/product_usecases.dart';
import 'products_event.dart';
import 'products_state.dart';

@injectable
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetAllProducts getAllProducts;
  final WatchAllProducts watchAllProducts;
  final GetProductById getProductById;
  final SearchProducts searchProducts;
  final WatchProductsByCategory watchProductsByCategory;
  final WatchProductsByBrand watchProductsByBrand;
  final InsertProduct insertProduct;
  final CreateProductWithBaseUnit createProductWithBaseUnit;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  StreamSubscription? _productsSubscription;

  final ManageGroups groups;
  final ImageStorageService imageStorageService;
  Future<List<Brand>> brands() => groups.brands();
  Future<List<Category>> categories() => groups.categories();
  Stream<List<Brand>> watchBrands() => groups.watchBrands();
  Stream<List<Category>> watchCategories() => groups.watchCategories();
  Future<int> saveBrand(int? id, Brand brand) => groups.saveBrand(id, brand);
  Future<int> saveCategory(int? id, Category value) =>
      groups.saveCategory(id, value);
  final ManageCatalog catalog;
  Future<ProductOptions> optionsFor(int id) => catalog.options(id);
  Future<void> applyEdits(List<CatalogEdit> edits) => catalog.applyEdits(edits);
  StreamSubscription<CatalogIndex>? _index;
  bool _starting = false;
  int _revision = 0;
  ProductsBloc({
    required this.catalog,
    required this.groups,
    required this.imageStorageService,
    required this.getAllProducts,
    required this.watchAllProducts,
    required this.getProductById,
    required this.searchProducts,
    required this.watchProductsByCategory,
    required this.watchProductsByBrand,
    required this.insertProduct,
    required this.createProductWithBaseUnit,
    required this.updateProduct,
    required this.deleteProduct,
  }) : super(const ProductsState()) {
    on<ImportDraftPhotos>((event, emit) async {
      if (state.importing || state.isSubmitting) return;
      emit(state.copyWith(importing: true, errorMessage: null));
      final photos = [...state.draftPhotos];
      try {
        for (final path in event.paths) {
          if (emit.isDone || isClosed) return;
          photos.add(await catalog.storePhoto(path));
        }
        if (!emit.isDone) {
          emit(state.copyWith(importing: false, draftPhotos: photos));
        }
      } catch (_) {
        if (!emit.isDone) {
          emit(
            state.copyWith(
              importing: false,
              draftPhotos: photos,
              errorMessage: 'تعذر استيراد إحدى الصور. راجع الملفات المختارة.',
            ),
          );
        }
      }
    });
    on<ChooseDraftPhoto>((event, emit) {
      if (state.importing ||
          state.isSubmitting ||
          !state.draftPhotos.contains(event.path)) {
        return;
      }
      emit(
        state.copyWith(
          draftPhotos: [
            event.path,
            ...state.draftPhotos.where((p) => p != event.path),
          ],
        ),
      );
    });
    on<RemoveDraftPhoto>((event, emit) {
      if (state.importing || state.isSubmitting) return;
      emit(
        state.copyWith(draftPhotos: [...state.draftPhotos]..remove(event.path)),
      );
    });
    on<IndexChanged>(
      (event, emit) =>
          emit(state.copyWith(index: event.index, indexError: null)),
    );
    on<IndexFailed>(
      (event, emit) => emit(state.copyWith(indexError: event.message)),
    );
    on<CatalogFilterChanged>(
      (event, emit) => emit(state.copyWith(filter: event.filter)),
    );
    on<LoadCatalogOptions>((event, emit) async {
      final version = ++_revision;
      try {
        final data = await catalog.options(event.productId);
        if (version == _revision && !emit.isDone) {
          emit(
            state.copyWith(
              options: data,
              optionsError: null,
              optionsRevision: version,
            ),
          );
        }
      } catch (error) {
        if (version == _revision && !emit.isDone) {
          emit(
            state.copyWith(
              optionsError: error.toString(),
              optionsRevision: version,
            ),
          );
        }
      }
    });
    on<LoadProducts>(_onLoad);
    on<WatchProducts>(_onWatch);
    on<GetProductByIdEvent>(_onGetById);
    on<SearchProductsEvent>(_onSearch);
    on<WatchProductsByCategoryEvent>(_onWatchByCategory);
    on<WatchProductsByBrandEvent>(_onWatchByBrand);
    on<InsertProductEvent>(_onInsert);
    on<CreateProductWithBaseUnitEvent>(_onCreateWithBaseUnit);
    on<UpdateProductEvent>(_onUpdate);
    on<DeleteProductEvent>(_onDelete);
    on<ClearProductFilters>(_onClearFilters);
    on<ClearProductSelection>(_onClearSelection);
    on<ProductsUpdated>(_onProductsUpdated);
    on<ProductWatchFailed>(_onWatchFailed);
  }

  // =========================================================
  // LOAD PRODUCTS
  // =========================================================

  Future<void> _onLoad(LoadProducts event, Emitter<ProductsState> emit) async {
    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        isLoading: true,
        errorMessage: null,
      ),
    );

    try {
      final query = state.searchQuery.trim();
      final products = query.isEmpty
          ? await getAllProducts()
          : await searchProducts(query);

      emit(
        state.copyWith(
          status: ProductsStatus.success,
          isLoading: false,
          products: products,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // WATCH PRODUCTS
  // =========================================================

  Future<void> _watchIndex(
    Emitter<ProductsState> emit, {
    bool restart = false,
  }) async {
    if (_index != null && !restart) return;
    if (_starting) return;
    _starting = true;
    try {
      await _index?.cancel();
      if (isClosed || emit.isDone) return;
      _index = catalog.watch().listen(
        (index) {
          if (!isClosed) add(ProductsEvent.indexChanged(index));
        },
        onError: (Object e) {
          if (!isClosed) add(ProductsEvent.indexFailed(e.toString()));
        },
      );
    } catch (error) {
      if (!emit.isDone) emit(state.copyWith(indexError: error.toString()));
    } finally {
      _starting = false;
    }
  }

  Future<void> _onWatch(
    WatchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    await _watchIndex(emit, restart: true);
    await _productsSubscription?.cancel();
    if (isClosed || emit.isDone) return;

    emit(state.copyWith(isWatching: true, errorMessage: null));

    _productsSubscription = watchAllProducts().listen(
      (products) {
        add(ProductsEvent.productsUpdated(products: products));
      },
      onError: (error) {
        add(ProductsEvent.watchFailed(message: error.toString()));
      },
    );
  }

  // =========================================================
  // GET PRODUCT BY ID
  // =========================================================

  Future<void> _onGetById(
    GetProductByIdEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        isLoading: true,
        errorMessage: null,
      ),
    );

    try {
      await _watchIndex(emit);
      final product = await getProductById(event.id);

      emit(
        state.copyWith(
          status: ProductsStatus.success,
          isLoading: false,
          selectedProduct: product,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // SEARCH
  // =========================================================

  Future<void> _onSearch(
    SearchProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        isLoading: true,
        searchQuery: event.query,
        errorMessage: null,
      ),
    );

    try {
      final products = event.query.trim().isEmpty
          ? await getAllProducts()
          : await searchProducts(event.query.trim());

      emit(
        state.copyWith(
          status: ProductsStatus.success,
          isLoading: false,
          products: products,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductsStatus.failure,
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // =========================================================
  // WATCH BY CATEGORY
  // =========================================================

  Future<void> _onWatchByCategory(
    WatchProductsByCategoryEvent event,
    Emitter<ProductsState> emit,
  ) async {
    await _productsSubscription?.cancel();

    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        isLoading: true,
        selectedCategoryId: event.categoryId,
        selectedBrandId: null,
        isWatching: true,
      ),
    );

    _productsSubscription = watchProductsByCategory(event.categoryId).listen(
      (products) => add(ProductsEvent.productsUpdated(products: products)),
      onError: (error) =>
          add(ProductsEvent.watchFailed(message: error.toString())),
    );
  }

  // =========================================================
  // WATCH BY BRAND
  // =========================================================

  Future<void> _onWatchByBrand(
    WatchProductsByBrandEvent event,
    Emitter<ProductsState> emit,
  ) async {
    await _productsSubscription?.cancel();

    emit(
      state.copyWith(
        status: ProductsStatus.loading,
        isLoading: true,
        selectedBrandId: event.brandId,
        selectedCategoryId: null,
        isWatching: true,
      ),
    );

    _productsSubscription = watchProductsByBrand(event.brandId).listen(
      (products) => add(ProductsEvent.productsUpdated(products: products)),
      onError: (error) =>
          add(ProductsEvent.watchFailed(message: error.toString())),
    );
  }

  // =========================================================
  // CREATE
  // =========================================================

  Future<void> _onInsert(
    InsertProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (state.isSubmitting || state.importing) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final id = await insertProduct(event.product);

      emit(
        state.copyWith(
          isSubmitting: false,
          lastInsertedId: id,
          successMessage: 'تمت إضافة المنتج بنجاح',
        ),
      );
      add(const LoadProducts());
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
    }
  }

  // =========================================================
  // CREATE WITH BASE UNIT
  // =========================================================

  Future<void> _onCreateWithBaseUnit(
    CreateProductWithBaseUnitEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (state.isSubmitting || state.importing) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      Future<int> persist() => createProductWithBaseUnit(
        product: event.product,
        unitName: event.unitName,
      );
      final id = event.changes == null
          ? await persist()
          : await catalog.save(persist, event.changes!);

      emit(
        state.copyWith(
          isSubmitting: false,
          lastInsertedId: id,
          successMessage: 'تمت إضافة المنتج ووحدته بنجاح',
        ),
      );
      add(const LoadProducts());
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
    }
  }

  // =========================================================
  // UPDATE
  // =========================================================

  Future<void> _onUpdate(
    UpdateProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (state.isSubmitting || state.importing) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      late Product updated;
      Future<int> persist() async {
        updated = await updateProduct(id: event.id, product: event.product);
        return event.id;
      }

      if (event.changes == null) {
        await persist();
      } else {
        await catalog.save(persist, event.changes!);
      }

      emit(
        state.copyWith(
          isSubmitting: false,
          selectedProduct: updated,
          successMessage: 'تم تحديث المنتج بنجاح',
        ),
      );
      add(const LoadProducts());
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
    }
  }

  // =========================================================
  // DELETE
  // =========================================================

  Future<void> _onDelete(
    DeleteProductEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (state.isSubmitting || state.importing) return;
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await deleteProduct(event.id);

      emit(
        state.copyWith(
          isSubmitting: false,
          selectedProduct: state.selectedProduct?.id == event.id
              ? null
              : state.selectedProduct,
          successMessage: 'تم حذف المنتج بنجاح',
        ),
      );
      add(const LoadProducts());
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
    }
  }

  void _onClearFilters(ClearProductFilters event, Emitter<ProductsState> emit) {
    emit(
      state.copyWith(
        searchQuery: '',
        selectedCategoryId: null,
        selectedBrandId: null,
        errorMessage: null,
        successMessage: null,
      ),
    );
    add(const LoadProducts());
  }

  void _onClearSelection(
    ClearProductSelection event,
    Emitter<ProductsState> emit,
  ) {
    emit(state.copyWith(selectedProduct: null));
  }

  void _onProductsUpdated(ProductsUpdated event, Emitter<ProductsState> emit) {
    final query = state.searchQuery.trim().toLowerCase();
    final products = query.isEmpty
        ? event.products
        : event.products.where((product) {
            return product.name.toLowerCase().contains(query) ||
                (product.description?.toLowerCase().contains(query) ?? false);
          }).toList();

    emit(
      state.copyWith(
        status: ProductsStatus.success,
        isLoading: false,
        isWatching: true,
        products: products,
        errorMessage: null,
      ),
    );
  }

  void _onWatchFailed(ProductWatchFailed event, Emitter<ProductsState> emit) {
    emit(
      state.copyWith(
        status: ProductsStatus.failure,
        isWatching: false,
        errorMessage: event.message,
      ),
    );
  }

  // =========================================================
  // INTERNAL EVENTS
  // =========================================================

  @override
  Future<void> close() async {
    ++_revision;
    await _index?.cancel();
    await _productsSubscription?.cancel();
    return super.close();
  }
}
