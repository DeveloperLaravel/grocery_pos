import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../mapper/parties/brand_mapper.dart';
import '../mapper/parties/category_mapper.dart';
import '../mapper/product/product_barcode_mapper.dart';
import '../mapper/product/product_image_mapper.dart';
import '../mapper/product/product_mapper.dart';
import '../mapper/product/product_unit_mapper.dart';
import '../models/parties/brand_model.dart';
import '../models/parties/category_model.dart';
import '../models/product/product_barcode_model.dart';
import '../models/product/product_image_model.dart';
import '../models/product/product_model.dart';
import '../models/product/product_unit_model.dart';
import 'product_local_data_source.dart';

@LazySingleton(as: ProductsLocalDataSource)
class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  final AppDatabase _database;

  const ProductsLocalDataSourceImpl(this._database);

  // =========================================================
  // PRODUCTS
  // =========================================================

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final result = await _database.productsDao.getAllProducts();

    return result
        .map<ProductModel>((product) => ProductMapper.fromDb(product))
        .toList();
  }

  @override
  Stream<List<ProductModel>> watchAllProducts() {
    return _database.productsDao.watchAllProducts().map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Future<ProductModel?> getProductById(int id) async {
    final result = await _database.productsDao.getProductById(id);

    if (result == null) return null;

    return ProductMapper.fromDb(result);
  }

  @override
  Stream<ProductModel?> watchProductById(int id) {
    return _database.productsDao.watchProductById(id).map(
          (product) => product == null ? null : ProductMapper.fromDb(product),
        );
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return getAllProducts();
    }

    final result = await _database.productsDao.searchProducts(normalizedQuery);

    return result
        .map<ProductModel>((product) => ProductMapper.fromDb(product))
        .toList();
  }

  @override
  Stream<List<ProductModel>> watchProductsByCategory(
    int categoryId,
  ) {
    return _database.productsDao.watchProductsByCategory(categoryId).map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Stream<List<ProductModel>> watchProductsByBrand(
    int brandId,
  ) {
    return _database.productsDao.watchProductsByBrand(brandId).map(
          (products) => products
              .map<ProductModel>((product) => ProductMapper.fromDb(product))
              .toList(),
        );
  }

  @override
  Future<int> insertProduct(ProductModel model) {
    final companion = ProductMapper.toCompanion(
      ProductMapper.toEntity(model),
    );

    return _database.productsDao.insertProduct(companion);
  }

  @override
  Future<int> createProductWithBaseUnit({
    required ProductModel product,
    required String unitName,
  }) {
    final companion = ProductMapper.toCompanion(
      ProductMapper.toEntity(product),
    );

    return _database.productsDao.createProductWithBaseUnit(
      product: companion,
      unitName: unitName,
    );
  }

  @override
  @override
  Future<ProductModel> updateProduct(
    int id,
    ProductModel model,
  ) async {
    final entity = ProductMapper.toEntity(model);

    final companion = ProductMapper.toCompanion(entity);

    final updatedProduct = await _database.productsDao.updateProduct(
      id,
      companion,
    );

    return ProductMapper.fromDb(updatedProduct);
  }

  @override
  Future<int> deleteProduct(int id) {
    return _database.productsDao.deleteProduct(id);
  }

  // =========================================================
  // PRODUCT UNITS
  // =========================================================

  @override
  Future<List<ProductUnitModel>> getProductUnits(
    int productId,
  ) async {
    final result = await _database.productUnitsDao.getProductUnits(productId);

    return result
        .map<ProductUnitModel>((unit) => ProductUnitMapper.fromDb(unit))
        .toList();
  }

  @override
  Stream<List<ProductUnitModel>> watchProductUnits(
    int productId,
  ) {
    return _database.productUnitsDao.watchProductUnits(productId).map(
          (units) => units
              .map<ProductUnitModel>(
                (unit) => ProductUnitMapper.fromDb(unit),
              )
              .toList(),
        );
  }

  @override
  Future<ProductUnitModel?> getUnitById(int id) async {
    final result = await _database.productUnitsDao.getUnitById(id);

    if (result == null) return null;

    return ProductUnitMapper.fromDb(result);
  }

  @override
  Future<int> insertProductUnit(ProductUnitModel model) {
    final companion = ProductUnitMapper.toCompanion(model);

    return _database.productUnitsDao.insertProductUnit(companion);
  }

  @override
  Future<bool> updateProductUnit(
    int id,
    ProductUnitModel model,
  ) {
    final companion = ProductUnitMapper.toCompanion(model);

    return _database.productUnitsDao.updateProductUnit(id, companion);
  }

  @override
  Future<void> setBaseUnit({
    required int productId,
    required int unitId,
  }) {
    return _database.productUnitsDao.setBaseUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<void> setDefaultUnit({
    required int productId,
    required int unitId,
  }) {
    return _database.productUnitsDao.setDefaultUnit(
      productId: productId,
      unitId: unitId,
    );
  }

  @override
  Future<int> deleteProductUnit(int id) {
    return _database.productUnitsDao.deleteProductUnit(id);
  }

  // =========================================================
  // PRODUCT BARCODES
  // =========================================================

  @override
  Future<List<ProductBarcodeModel>> getProductBarcodes(
    int productId,
  ) async {
    final result =
        await _database.productBarcodesDao.getProductBarcodes(productId);

    return result
        .map<ProductBarcodeModel>(
          (barcode) => ProductBarcodeMapper.fromDb(barcode),
        )
        .toList();
  }

  @override
  Stream<List<ProductBarcodeModel>> watchProductBarcodes(
    int productId,
  ) {
    return _database.productBarcodesDao.watchProductBarcodes(productId).map(
          (barcodes) => barcodes
              .map<ProductBarcodeModel>(
                (barcode) => ProductBarcodeMapper.fromDb(barcode),
              )
              .toList(),
        );
  }

  @override
  Future<ProductBarcodeModel?> getBarcode(String barcode) async {
    final result =
        await _database.productBarcodesDao.getBarcode(barcode.trim());

    if (result == null) return null;

    return ProductBarcodeMapper.fromDb(result);
  }

  @override
  Future<ProductModel?> getProductByBarcode(String barcode) async {
    final result =
        await _database.productBarcodesDao.getProductByBarcode(barcode.trim());

    if (result == null) return null;

    return ProductMapper.fromDb(result);
  }

  @override
  Future<int> insertProductBarcode(ProductBarcodeModel model) {
    final companion = ProductBarcodeMapper.toCompanion(model);

    return _database.productBarcodesDao.insertProductBarcode(companion);
  }

  @override
  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  }) {
    return _database.productBarcodesDao.setDefaultBarcode(
      productId: productId,
      barcodeId: barcodeId,
    );
  }

  @override
  Future<int> deleteProductBarcode(int id) {
    return _database.productBarcodesDao.deleteProductBarcode(id);
  }

  @override
  Future<void> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) async {
    await _database.productBarcodesDao.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }
  // =========================================================
  // PRODUCT IMAGES
  // =========================================================

  @override
  Future<List<ProductImageModel>> getProductImages(
    int productId,
  ) async {
    final result = await _database.productImagesDao.getProductImages(productId);

    return result
        .map<ProductImageModel>((image) => ProductImageMapper.fromDb(image))
        .toList();
  }

  @override
  Stream<List<ProductImageModel>> watchProductImages(
    int productId,
  ) {
    return _database.productImagesDao.watchProductImages(productId).map(
          (images) => images
              .map<ProductImageModel>(
                (image) => ProductImageMapper.fromDb(image),
              )
              .toList(),
        );
  }

  @override
  Future<int> insertProductImage(ProductImageModel model) {
    final companion = ProductImageMapper.toCompanion(model);

    return _database.productImagesDao.insertProductImage(companion);
  }

  @override
  Future<void> setPrimaryImage({
    required int productId,
    required int imageId,
  }) {
    return _database.productImagesDao.setPrimaryImage(
      productId: productId,
      imageId: imageId,
    );
  }

  @override
  Future<int> deleteProductImage(int id) {
    return _database.productImagesDao.deleteProductImage(id);
  }

  // =========================================================
  // CATEGORIES
  // =========================================================

  @override
  Future<List<CategoryModel>> getAllCategories() async {
    final result = await _database.categoriesDao.getAllCategories();

    return result
        .map<CategoryModel>((category) => CategoryMapper.fromDb(category))
        .toList();
  }

  @override
  Stream<List<CategoryModel>> watchAllCategories() {
    return _database.categoriesDao.watchAllCategories().map(
          (categories) => categories
              .map<CategoryModel>(
                (category) => CategoryMapper.fromDb(category),
              )
              .toList(),
        );
  }

  @override
  Future<List<CategoryModel>> getRootCategories() async {
    final result = await _database.categoriesDao.getRootCategories();

    return result
        .map<CategoryModel>((category) => CategoryMapper.fromDb(category))
        .toList();
  }

  @override
  Future<List<CategoryModel>> getChildCategories(int parentId) async {
    final result = await _database.categoriesDao.getChildCategories(parentId);

    return result
        .map<CategoryModel>((category) => CategoryMapper.fromDb(category))
        .toList();
  }

  @override
  Future<int> insertCategory(CategoryModel model) {
    final companion = CategoryMapper.toCompanion(model);

    return _database.categoriesDao.insertCategory(companion);
  }

  @override
  Future<bool> updateCategory(
    int id,
    CategoryModel model,
  ) {
    final companion = CategoryMapper.toCompanion(model);

    return _database.categoriesDao.updateCategory(id, companion);
  }

  @override
  Future<int> deleteCategory(int id) {
    return _database.categoriesDao.deleteCategory(id);
  }

  // =========================================================
  // BRANDS
  // =========================================================

  @override
  Future<List<BrandModel>> getAllBrands() async {
    final result = await _database.brandsDao.getAllBrands();

    return result
        .map<BrandModel>((brand) => BrandMapper.fromDb(brand))
        .toList();
  }

  @override
  Stream<List<BrandModel>> watchAllBrands() {
    return _database.brandsDao.watchAllBrands().map(
          (brands) => brands
              .map<BrandModel>((brand) => BrandMapper.fromDb(brand))
              .toList(),
        );
  }

  @override
  Future<int> insertBrand(BrandModel model) {
    final companion = BrandMapper.toCompanion(model);

    return _database.brandsDao.insertBrand(companion);
  }

  @override
  Future<bool> updateBrand(
    int id,
    BrandModel model,
  ) {
    final companion = BrandMapper.toCompanion(model);

    return _database.brandsDao.updateBrand(id, companion);
  }

  @override
  Future<int> deleteBrand(int id) {
    return _database.brandsDao.deleteBrand(id);
  }
}
