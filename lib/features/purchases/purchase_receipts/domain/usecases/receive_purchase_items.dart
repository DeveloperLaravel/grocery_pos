
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_receipt_item.dart';
import '../repositories/purchase_receipts_repository.dart';

@lazySingleton
class ReceivePurchaseItems {
  final PurchaseReceiptRepository _repository;

  ReceivePurchaseItems(this._repository);

  Future<Either<String, Unit>> call({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  }) {
    return _repository.receivePurchaseItems(
      receiptId: receiptId,
      items: items,
    );
  }
}
