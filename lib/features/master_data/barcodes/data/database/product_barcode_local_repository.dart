

import '../../../../../core/database/app_database.dart';


abstract class ProductBarcodeLocalRepository {
  Future<List<ProductBarcodeDb>> getProductBarcodes(
    int productId,
  );

  Stream<List<ProductBarcodeDb>> watchProductBarcodes(
    int productId,
  );

  Future<ProductBarcodeDb?> getBarcode(String barcode);

  Future<int> insertProductBarcode(
    ProductBarcodesCompanion entry,
  );

  Future<bool> updateProductBarcode(
    int id,
    ProductBarcodesCompanion entry,
  );

  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  });

  Future<int> deleteProductBarcode(int id);

  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  });
}