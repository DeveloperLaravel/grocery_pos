
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_receipt.dart';
import '../entities/purchase_receipt_item.dart';
import '../repositories/purchase_receipts_repository.dart';

@lazySingleton
class CreatePurchaseReceipt {
  final PurchaseReceiptRepository _repository;

  CreatePurchaseReceipt(this._repository);

  Future<Either<String, int>> call({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  }) {
    return _repository.createPurchaseReceipt(
      receipt: receipt,
      items: items,
    );
  }
}
