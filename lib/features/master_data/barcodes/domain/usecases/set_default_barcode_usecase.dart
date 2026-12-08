import 'package:injectable/injectable.dart';

import '../repositories/product_barcode_repository.dart';


@lazySingleton
class SetDefaultBarcodeUseCase {
  final ProductBarcodeRepository repository;

  SetDefaultBarcodeUseCase(this.repository);

  Future<void> call({
    required int productId,
    required int barcodeId,
  }) {
    return repository.setDefaultBarcode(
      productId: productId,
      barcodeId: barcodeId,
    );
  }
}