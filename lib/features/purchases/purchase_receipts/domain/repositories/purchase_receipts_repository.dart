import 'package:fpdart/fpdart.dart';

import '../entities/purchase_receipt.dart';
import '../entities/purchase_receipt_item.dart';

abstract class PurchaseReceiptRepository {
  // CREATE RECEIPT

  Future<Either<String, int>> createPurchaseReceipt({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  });

// CONFIRM RECEIPT

  Future<Either<String, PurchaseReceipt>> confirmPurchaseReceipt(
    int receiptId,
  );
  // RECEIVE PURCHASE ITEMS

  Future<Either<String, Unit>> receivePurchaseItems({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  });

  // GET RECEIPTS

  Future<Either<String, List<PurchaseReceipt>>> getPurchaseReceipts();

  // WATCH RECEIPTS

  Stream<List<PurchaseReceipt>> watchPurchaseReceipts();

  // GET BY ID

  Future<Either<String, PurchaseReceipt>> getPurchaseReceiptById(
    int id,
  );

  // GET BY PURCHASE ORDER

  Future<Either<String, List<PurchaseReceipt>>> getReceiptsByPurchaseOrder(
    int purchaseOrderId,
  );

  // WATCH BY PURCHASE ORDER

  Stream<List<PurchaseReceipt>> watchReceiptsByPurchaseOrder(
    int purchaseOrderId,
  );
}
