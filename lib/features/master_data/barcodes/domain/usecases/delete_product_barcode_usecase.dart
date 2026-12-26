import 'package:injectable/injectable.dart';

import '../repositories/product_barcode_repository.dart';

@lazySingleton
class DeleteProductBarcodeUseCase {
  final ProductBarcodeRepository repository;

  DeleteProductBarcodeUseCase(this.repository);

  Future<bool> call(int id) {
    return repository.deleteProductBarcode(id);
  }
}
