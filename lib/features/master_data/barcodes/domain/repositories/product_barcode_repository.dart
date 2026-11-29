
import '../entities/product_barcode.dart';

abstract class ProductBarcodeRepository {
  Future<List<ProductBarcode>> getProductBarcodes(
    int productId,
  );

  Stream<List<ProductBarcode>> watchProductBarcodes(
    int productId,
  );

  Future<ProductBarcode?> getBarcode(String barcode);

  Future<int> insertProductBarcode(ProductBarcode barcode);

  Future<bool> updateProductBarcode(ProductBarcode barcode);

  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  });

  Future<bool> deleteProductBarcode(int id);

  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  });
}