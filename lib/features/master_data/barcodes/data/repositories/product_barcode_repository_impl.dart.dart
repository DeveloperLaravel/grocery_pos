
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_barcode.dart';
import '../../domain/repositories/product_barcode_repository.dart';

import '../database/product_barcode_local_repository.dart';
import '../mappers/product_barcode_mapper.dart';

@LazySingleton(as: ProductBarcodeRepository)
class ProductBarcodeRepositoryImpl
    implements ProductBarcodeRepository {
  final ProductBarcodeLocalRepository _localRepository;

  ProductBarcodeRepositoryImpl(this._localRepository);

  @override
  Future<List<ProductBarcode>> getProductBarcodes(
    int productId,
  ) async {
    final result =
        await _localRepository.getProductBarcodes(productId);

    return ProductBarcodeMapper.fromDbList(result);
  }

  @override
  Stream<List<ProductBarcode>> watchProductBarcodes(
    int productId,
  ) {
    return _localRepository.watchProductBarcodes(productId).map(
      ProductBarcodeMapper.fromDbList,
    );
  }

  @override
  Future<ProductBarcode?> getBarcode(String barcode) async {
    final result = await _localRepository.getBarcode(barcode);

    if (result == null) return null;

    return ProductBarcodeMapper.fromDb(result);
  }

  @override
  Future<int> insertProductBarcode(
    ProductBarcode barcode,
  ) {
    final companion =
        ProductBarcodeMapper.toInsertCompanion(barcode);

    return _localRepository.insertProductBarcode(companion);
  }

  @override
  Future<bool> updateProductBarcode(
    ProductBarcode barcode,
  ) {
    final companion =
        ProductBarcodeMapper.toUpdateCompanion(barcode);

    return _localRepository.updateProductBarcode(
      barcode.id,
      companion,
    );
  }

  @override
  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  }) {
    return _localRepository.setDefaultBarcode(
      productId: productId,
      barcodeId: barcodeId,
    );
  }

  @override
  Future<bool> deleteProductBarcode(int id) async {
    final rows =
        await _localRepository.deleteProductBarcode(id);

    return rows > 0;
  }

  @override
  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) {
    return _localRepository.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }
}