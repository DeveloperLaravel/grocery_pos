import 'package:injectable/injectable.dart';

// Domain Entities
import '../../../barcodes/data/datasources/product_barcode_repository.dart';
import '../../domain/entities/product/product.dart';
import '../../product_images/data/datasources/product_image_local_repository.dart';
import '../../product_units/data/datasources/product_unit_local_repository.dart';
import '../../product_units/domain/entities/product_unit.dart';
import '../../../barcodes/domain/entities/product_barcode.dart';
import '../../product_images/domain/entities/product_image.dart';

import '../../../categories/domain/entities/category.dart';
import '../../../brands/domain/entities/brand.dart';

// Domain Repository
import '../../domain/repositories/product_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../brands/domain/repositories/brand_repository.dart';

// Mappers
import '../mappers/product_mapper.dart';
import '../../product_images/data/mappers/product_image_mapper.dart';

import '../../product_units/data/mappers/product_unit_mapper.dart';
import '../../../barcodes/data/mappers/product_barcode_mapper.dart';

// Local Data Source
import '../datasources/product_local_data_source.dart';

@LazySingleton(as: ProductsRepository)
class ProductRepositoryImpl implements ProductsRepository {
  final ProductsLocalDataSource _localDataSource;
  final ProductUnitLocalRepository _unitsLocalDataSource;
  final ProductBarcodesLocalDataSource _barcodesLocalDataSource;
  final ProductImageLocalRepository _imagesLocalDataSource;
  final CategoryRepository _categoryRepository;
  final BrandRepository _brandRepository;

  const ProductRepositoryImpl(
    this._localDataSource,
    this._unitsLocalDataSource,
    this._barcodesLocalDataSource,
    this._imagesLocalDataSource,
    this._categoryRepository,
    this._brandRepository,
  );

  // =========================================================
  // PRODUCTS
  // =========================================================

  @override
  Future<List<Product>> getAllProducts() async {
    final models = await _localDataSource.getAllProducts();

    return models.map(ProductMapper.toEntity).toList();
  }

  @override
  Stream<List<Product>> watchAllProducts() {
    return _localDataSource.watchAllProducts().map(
          (models) => models.map(ProductMapper.toEntity).toList(),
        );
  }

  @override
  Future<Product?> getProductById(int id) async {
    final model = await _localDataSource.getProductById(id);

    if (model == null) return null;

    return ProductMapper.toEntity(model);
  }

  @override
  Stream<Product?> watchProductById(int id) {
    return _localDataSource.watchProductById(id).map(
          (model) => model == null ? null : ProductMapper.toEntity(model),
        );
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    final models = await _localDataSource.searchProducts(query);

    return models.map(ProductMapper.toEntity).toList();
  }

  @override
  Stream<List<Product>> watchProductsByCategory(int categoryId) {
    return _localDataSource.watchProductsByCategory(categoryId).map(
          (models) => models.map(ProductMapper.toEntity).toList(),
        );
  }

  @override
  Stream<List<Product>> watchProductsByBrand(int brandId) {
    return _localDataSource.watchProductsByBrand(brandId).map(
          (models) => models.map(ProductMapper.toEntity).toList(),
        );
  }

  @override
  Future<int> insertProduct(Product product) {
    final model = ProductMapper.fromEntity(product);

    return _localDataSource.insertProduct(model);
  }

  @override
  Future<int> createProductWithBaseUnit({
    required Product product,
    required String unitName,
  }) {
    final model = ProductMapper.fromEntity(product);

    return _localDataSource.createProductWithBaseUnit(
      product: model,
      unitName: unitName,
    );
  }

  @override
  Future<Product> updateProduct(int id, Product product) async {
    final model = ProductMapper.fromEntity(product);

    final updatedModel = await _localDataSource.updateProduct(
      id,
      model,
    );

    return ProductMapper.toEntity(updatedModel);
  }

  @override
  Future<int> deleteProduct(int id) {
    return _localDataSource.deleteProduct(id);
  }

  // =========================================================
  // PRODUCT UNITS
  // =========================================================

  @override
  Future<List<ProductUnit>> getProductUnits(int productId) async {
    final models = await _unitsLocalDataSource.getProductUnits(productId);

    return models
        .map(ProductUnitMapper.fromDb)
        .map(ProductUnitMapper.toEntity)
        .toList();
  }

  @override
  Stream<List<ProductUnit>> watchProductUnits(int productId) {
    return _unitsLocalDataSource.watchProductUnits(productId).map(
          (models) => models
              .map(ProductUnitMapper.fromDb)
              .map(ProductUnitMapper.toEntity)
              .toList(),
        );
  }

  @override
  Future<ProductUnit?> getUnitById(int id) async {
    final db = await _unitsLocalDataSource.getUnitById(id);

    if (db == null) return null;

    return ProductUnitMapper.toEntity(ProductUnitMapper.fromDb(db));
  }

  @override
  Future<int> insertProductUnit(ProductUnit unit) {
    final entry = ProductUnitMapper.toInsertCompanion(unit);
    return _unitsLocalDataSource.insertProductUnit(entry);
  }

  @override
  Future<bool> updateProductUnit(int id, ProductUnit unit) {
    final entry = ProductUnitMapper.toUpdateCompanion(unit);
    return _unitsLocalDataSource.updateProductUnit(id, entry);
  }

  @override
  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  }) {
    return _unitsLocalDataSource.setBaseUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  }) {
    return _unitsLocalDataSource.setDefaultUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<int> deleteProductUnit(int id) {
    return _unitsLocalDataSource.deleteProductUnit(id);
  }

  // =========================================================
  // PRODUCT BARCODES
  // =========================================================

  @override
  Future<List<ProductBarcode>> getProductBarcodes(int productId) async {
    final models = await _barcodesLocalDataSource.getProductBarcodes(productId);

    return models
        .map(ProductBarcodeMapper.fromDb)
        .map(ProductBarcodeMapper.toEntity)
        .toList();
  }

  @override
  Stream<List<ProductBarcode>> watchProductBarcodes(int productId) {
    return _barcodesLocalDataSource.watchProductBarcodes(productId).map(
          (models) => models
              .map(ProductBarcodeMapper.fromDb)
              .map(ProductBarcodeMapper.toEntity)
              .toList(),
        );
  }

  @override
  Future<ProductBarcode?> getBarcode(String barcode) async {
    final db = await _barcodesLocalDataSource.getBarcode(barcode);

    if (db == null) return null;

    return ProductBarcodeMapper.toEntity(ProductBarcodeMapper.fromDb(db));
  }

  @override
  Future<Product?> getProductByBarcode(String barcode) async {
    final db = await _barcodesLocalDataSource.getProductByBarcode(barcode);

    if (db == null) return null;

    return ProductMapper.toEntity(ProductMapper.fromDb(db));
  }

  @override
  Future<int> insertProductBarcode(ProductBarcode barcode) {
    final entry = ProductBarcodeMapper.toInsertCompanion(barcode);
    return _barcodesLocalDataSource.insertProductBarcode(entry);
  }

  @override
  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  }) {
    return _barcodesLocalDataSource.setDefaultBarcode(
      productId: productId,
      barcodeId: barcodeId,
    );
  }

  @override
  Future<void> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) {
    return _barcodesLocalDataSource.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }

  @override
  Future<int> deleteProductBarcode(int id) {
    return _barcodesLocalDataSource.deleteProductBarcode(id);
  }

  // =========================================================
  // PRODUCT IMAGES
  // =========================================================

  @override
  Future<List<ProductImage>> getProductImages(int productId) async {
    final models = await _imagesLocalDataSource.getProductImages(productId);

    return models
        .map(ProductImageMapper.fromDb)
        .map(ProductImageMapper.toEntity)
        .toList();
  }

  @override
  Stream<List<ProductImage>> watchProductImages(int productId) {
    return _imagesLocalDataSource.watchProductImages(productId).map(
          (models) => models
              .map(ProductImageMapper.fromDb)
              .map(ProductImageMapper.toEntity)
              .toList(),
        );
  }

  @override
  Future<int> insertProductImage(ProductImage image) {
    final entry = ProductImageMapper.toInsertCompanion(image);
    return _imagesLocalDataSource.insertProductImage(entry);
  }

  @override
  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  }) {
    return _imagesLocalDataSource.setPrimaryImage(
      productId: productId,
      imageId: imageId,
    );
  }

  @override
  Future<int> deleteProductImage(int id) {
    return _imagesLocalDataSource.deleteProductImage(id);
  }

  // =========================================================
  // CATEGORIES
  // =========================================================

  @override
  Future<List<Category>> getAllCategories() {
    return _categoryRepository.getAllCategories();
  }

  @override
  Stream<List<Category>> watchAllCategories() {
    return _categoryRepository.watchAllCategories();
  }

  @override
  Future<List<Category>> getRootCategories() {
    return _categoryRepository.getRootCategories();
  }

  @override
  Future<List<Category>> getChildCategories(int parentId) {
    return _categoryRepository.getChildCategories(parentId);
  }

  @override
  Future<int> insertCategory(Category category) {
    return _categoryRepository.insertCategory(category);
  }

  @override
  Future<bool> updateCategory(int id, Category category) {
    return _categoryRepository.updateCategory(category);
  }

  @override
  Future<int> deleteCategory(int id) async {
    return await _categoryRepository.deleteCategory(id) ? 1 : 0;
  }

  // =========================================================
  // BRANDS
  // =========================================================

  @override
  Future<List<Brand>> getAllBrands() {
    return _brandRepository.getAllBrands();
  }

  @override
  Stream<List<Brand>> watchAllBrands() {
    return _brandRepository.watchAllBrands();
  }

  @override
  Future<int> insertBrand(Brand brand) {
    return _brandRepository.insertBrand(brand);
  }

  @override
  Future<bool> updateBrand(int id, Brand brand) {
    return _brandRepository.updateBrand(brand);
  }

  @override
  Future<int> deleteBrand(int id) async {
    return await _brandRepository.deleteBrand(id) ? 1 : 0;
  }
}
