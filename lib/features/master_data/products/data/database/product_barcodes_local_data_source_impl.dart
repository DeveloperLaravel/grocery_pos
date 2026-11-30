import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/master_data/products/product_barcodes_dao.dart';
import 'package:grocery_pos/core/database/app_database.dart';

import 'product_barcodes_local_data_source.dart';

@LazySingleton(as: ProductBarcodesLocalDataSource)
class ProductBarcodesLocalDataSourceImpl
    implements ProductBarcodesLocalDataSource {
  final ProductBarcodesDao _dao;

  ProductBarcodesLocalDataSourceImpl(this._dao);

  @override
  Future<List<ProductBarcodeDb>> getProductBarcodes(int productId) {
    return _dao.getProductBarcodes(productId);
  }

  @override
  Stream<List<ProductBarcodeDb>> watchProductBarcodes(int productId) {
    return _dao.watchProductBarcodes(productId);
  }

  @override
  Future<ProductBarcodeDb?> getBarcode(String barcode) {
    return _dao.getBarcode(barcode);
  }

  @override
  Future<ProductDb?> getProductByBarcode(String barcode) {
    return _dao.getProductByBarcode(barcode);
  }

  @override
  Future<int> insertProductBarcode(ProductBarcodesCompanion entry) {
    return _dao.insertProductBarcode(entry);
  }

  @override
  Future<bool> updateProductBarcode(
    int id,
    ProductBarcodesCompanion entry,
  ) {
    return _dao.updateProductBarcode(id, entry);
  }

  @override
  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  }) {
    return _dao.setDefaultBarcode(
      productId: productId,
      barcodeId: barcodeId,
    );
  }

  @override
  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) {
    return _dao.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }

  @override
  Future<int> deleteProductBarcode(int id) {
    return _dao.deleteProductBarcode(id);
  }
}