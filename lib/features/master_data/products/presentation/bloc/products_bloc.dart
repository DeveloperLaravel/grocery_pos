import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import '../../data/catalog_repository.dart';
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

  final CatalogRepository catalog;
  ProductsBloc({
    required this.catalog,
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

  Future<void> _onWatch(
    WatchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    await _productsSubscription?.cancel();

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
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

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
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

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
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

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
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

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
    await _productsSubscription?.cancel();
    return super.close();
  }
}
