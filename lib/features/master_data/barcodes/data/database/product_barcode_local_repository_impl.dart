import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/master_data/products/product_barcodes_dao.dart';
import 'product_barcode_local_repository.dart';

@LazySingleton(as: ProductBarcodeLocalRepository)
class ProductBarcodeLocalRepositoryImpl
    implements ProductBarcodeLocalRepository {
  final ProductBarcodesDao _dao;

  ProductBarcodeLocalRepositoryImpl(this._dao);

  @override
  Future<List<ProductBarcodeDb>> getProductBarcodes(
    int productId,
  ) {
    return _dao.getProductBarcodes(productId);
  }

  @override
  Stream<List<ProductBarcodeDb>> watchProductBarcodes(
    int productId,
  ) {
    return _dao.watchProductBarcodes(productId);
  }

  @override
  Future<ProductBarcodeDb?> getBarcode(String barcode) {
    return _dao.getBarcode(barcode);
  }

  @override
  Future<int> insertProductBarcode(
    ProductBarcodesCompanion entry,
  ) {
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
  Future<int> deleteProductBarcode(int id) {
    return _dao.deleteProductBarcode(id);
  }

  @override
  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) async {
    return _dao.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }
}
