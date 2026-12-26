import 'package:injectable/injectable.dart';

import '../entities/product_barcode.dart';
import '../repositories/product_barcode_repository.dart';

@lazySingleton
class WatchProductBarcodesUseCase {
  final ProductBarcodeRepository repository;

  WatchProductBarcodesUseCase(this.repository);

  Stream<List<ProductBarcode>> call(int productId) {
    return repository.watchProductBarcodes(productId);
  }
}
