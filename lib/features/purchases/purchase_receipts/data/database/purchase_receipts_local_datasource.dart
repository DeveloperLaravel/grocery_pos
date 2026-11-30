import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/purchases/purchase_receipt_items_dao.dart';
import '../../../../../core/database/daos/purchases/purchase_receipts_dao.dart';

import '../../domain/entities/purchase_receipt.dart';
import '../../domain/entities/purchase_receipt_item.dart';
import '../models/purchase_receipt_item_model.dart';
import '../models/purchase_receipt_model.dart';

abstract class PurchaseReceiptsLocalDataSource {
  Future<int> createPurchaseReceipt({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  });

  Future<void> receivePurchaseItems({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  });

  Future<PurchaseReceiptModel?> confirmPurchaseReceipt(int receiptId);

  Future<List<PurchaseReceiptModel>> getPurchaseReceipts();

  Stream<List<PurchaseReceiptModel>> watchPurchaseReceipts();

  Future<PurchaseReceiptModel?> getPurchaseReceiptById(int id);

  Future<List<PurchaseReceiptModel>> getReceiptsByPurchaseOrder(
    int purchaseOrderId,
  );

  Stream<List<PurchaseReceiptModel>> watchReceiptsByPurchaseOrder(
    int purchaseOrderId,
  );
}

@LazySingleton(as: PurchaseReceiptsLocalDataSource)
class PurchaseReceiptsLocalDataSourceImpl
    implements PurchaseReceiptsLocalDataSource {
  final AppDatabase _database;
  final PurchaseReceiptsDao _receiptsDao;
  final PurchaseReceiptItemsDao _itemsDao;

  PurchaseReceiptsLocalDataSourceImpl(
    this._database,
    this._receiptsDao,
    this._itemsDao,
  );

  // =========================================================
  // VALIDATION
  // =========================================================

  void _validateItems(List<PurchaseReceiptItem> items) {
    if (items.isEmpty) {
      throw Exception('يجب إضافة صنف واحد على الأقل لسند الاستلام.');
    }

    for (final item in items) {
      if (item.purchaseItemId <= 0) {
        throw Exception('رقم صنف أمر الشراء غير صحيح.');
      }

      if (!item.quantity.isFinite || item.quantity <= 0) {
        throw Exception('الكمية المستلمة يجب أن تكون أكبر من صفر.');
      }

      if (!item.rejectedQuantity.isFinite ||
          item.rejectedQuantity < 0 ||
          item.rejectedQuantity > item.quantity) {
        throw Exception('الكمية المرفوضة غير صحيحة.');
      }
    }
  }

  // =========================================================
  // INSERT RECEIPT
  // =========================================================

  @override
  Future<int> createPurchaseReceipt({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  }) async {
    _validateItems(items);

    if (receipt.purchaseOrderId <= 0) {
      throw Exception('رقم أمر الشراء غير صحيح.');
    }

    if (receipt.receiptNumber.trim().isEmpty) {
      throw Exception('رقم سند الاستلام مطلوب.');
    }

    if (receipt.status != 'draft') {
      throw Exception('يجب إنشاء سند الاستلام بحالة مسودة.');
    }

    return _database.transaction(() async {
      final receiptId = await _receiptsDao.insertReceipt(
        PurchaseReceiptsCompanion.insert(
          purchaseOrderId: receipt.purchaseOrderId,
          receiptNumber: receipt.receiptNumber.trim(),
          receivedAt: Value(receipt.receivedAt),
          status: const Value('draft'),
          notes: Value(receipt.notes),
          internalNotes: Value(receipt.internalNotes),
        ),
      );

      final companions = items.map((item) {
        return PurchaseReceiptItemsCompanion.insert(
          purchaseReceiptId: receiptId,
          purchaseItemId: item.purchaseItemId,
          quantity: item.quantity,
          rejectedQuantity: Value(item.rejectedQuantity),
          notes: Value(item.notes),
        );
      }).toList();

      await _itemsDao.insertReceiptItems(companions);

      return receiptId;
    });
  }

  // =========================================================
  // RECEIVE PURCHASE ITEMS
  // Add items to an existing draft receipt
  // =========================================================

  @override
  Future<void> receivePurchaseItems({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  }) async {
    if (receiptId <= 0) {
      throw Exception('رقم سند الاستلام غير صحيح.');
    }

    _validateItems(items);

    await _database.transaction(() async {
      final receipt = await _receiptsDao.getById(receiptId);

      if (receipt == null) {
        throw Exception('سند الاستلام غير موجود.');
      }

      if (receipt.status != 'draft') {
        throw Exception(
          'لا يمكن إضافة أصناف إلى سند استلام غير مسودة.',
        );
      }

      final companions = items.map((item) {
        return PurchaseReceiptItemsCompanion.insert(
          purchaseReceiptId: receiptId,
          purchaseItemId: item.purchaseItemId,
          quantity: item.quantity,
          rejectedQuantity: Value(item.rejectedQuantity),
          notes: Value(item.notes),
        );
      }).toList();

      await _itemsDao.insertReceiptItems(companions);
    });
  }

  @override
  Future<PurchaseReceiptModel?> confirmPurchaseReceipt(
    int receiptId,
  ) async {
    if (receiptId <= 0) {
      throw ArgumentError('رقم سند الاستلام غير صحيح.');
    }

    return _database.transaction(() async {
      final receipt = await _receiptsDao.getById(receiptId);

      if (receipt == null) {
        return null;
      }

      if (receipt.status != 'draft') {
        throw StateError('لا يمكن تأكيد سند استلام غير مسودة.');
      }

      final receiptItems = await _itemsDao.getItemsByReceiptId(receiptId);

      if (receiptItems.isEmpty) {
        throw StateError('يجب إضافة صنف واحد على الأقل قبل التأكيد.');
      }

      final store = await _database.storesDao.getMainStore();

      if (store == null) {
        throw StateError('لا يوجد مخزن رئيسي نشط لإضافة الأصناف.');
      }

      for (final receiptItem in receiptItems) {
        final acceptedQuantity =
            receiptItem.quantity - receiptItem.rejectedQuantity;

        if (acceptedQuantity <= 0) {
          continue;
        }

        final purchaseItem = await _database.purchaseItemsDao
            .getPurchaseItemById(receiptItem.purchaseItemId);

        if (purchaseItem == null) {
          throw StateError('صنف أمر الشراء المرتبط بسند الاستلام غير موجود.');
        }

        await _database.stockMovementsDao.recordMovementInTransaction(
          storeId: store.id,
          productId: purchaseItem.productId,
          movementNumber: 'PR${receipt.id}-I${receiptItem.id}',
          movementType: 'purchase',
          referenceType: 'purchase_receipt',
          referenceId: receipt.id,
          enteredQuantity: acceptedQuantity * purchaseItem.conversionFactor,
          unitCost: purchaseItem.baseUnitCost,
          movementDate: receipt.receivedAt,
          note: 'سند الاستلام ${receipt.receiptNumber}',
        );
      }

      final updatedCount = await _receiptsDao.confirmDraft(receiptId);

      if (updatedCount == 0) {
        throw StateError('تعذر تأكيد سند الاستلام.');
      }

      final confirmedReceipt = await _receiptsDao.getById(receiptId);

      if (confirmedReceipt == null) {
        throw StateError('تعذر العثور على سند الاستلام بعد التأكيد.');
      }

      return _buildReceipt(confirmedReceipt);
    });
  }

  // =========================================================
  // BUILD RECEIPT WITH ITEMS
  // =========================================================

  Future<PurchaseReceiptModel> _buildReceipt(
    PurchaseReceiptDb receipt,
  ) async {
    final dbItems = await _itemsDao.getItemsByReceiptId(
      receipt.id,
    );

    final itemModels = dbItems.map(PurchaseReceiptItemModel.fromDb).toList();

    return PurchaseReceiptModel.fromDb(
      receipt,
      items: itemModels,
    );
  }

  // =========================================================
  // GET ALL
  // =========================================================

  @override
  Future<List<PurchaseReceiptModel>> getPurchaseReceipts() async {
    final receipts = await _receiptsDao.getAll();

    final result = <PurchaseReceiptModel>[];

    for (final receipt in receipts) {
      result.add(await _buildReceipt(receipt));
    }

    return result;
  }

  // =========================================================
  // WATCH ALL
  // =========================================================

  @override
  Stream<List<PurchaseReceiptModel>> watchPurchaseReceipts() {
    return _receiptsDao.watchAll().asyncMap((receipts) async {
      final result = <PurchaseReceiptModel>[];

      for (final receipt in receipts) {
        result.add(await _buildReceipt(receipt));
      }

      return result;
    });
  }

  // =========================================================
  // GET BY ID
  // =========================================================

  @override
  Future<PurchaseReceiptModel?> getPurchaseReceiptById(
    int id,
  ) async {
    final receipt = await _receiptsDao.getById(id);

    if (receipt == null) return null;

    return _buildReceipt(receipt);
  }

  // =========================================================
  // GET BY PURCHASE ORDER
  // =========================================================

  @override
  Future<List<PurchaseReceiptModel>> getReceiptsByPurchaseOrder(
    int purchaseOrderId,
  ) async {
    final receipts = await _receiptsDao.getByOrder(
      purchaseOrderId,
    );

    final result = <PurchaseReceiptModel>[];

    for (final receipt in receipts) {
      result.add(await _buildReceipt(receipt));
    }

    return result;
  }

  // =========================================================
  // WATCH BY PURCHASE ORDER
  // =========================================================

  @override
  Stream<List<PurchaseReceiptModel>> watchReceiptsByPurchaseOrder(
    int purchaseOrderId,
  ) {
    return _receiptsDao
        .watchByOrder(purchaseOrderId)
        .asyncMap((receipts) async {
      final result = <PurchaseReceiptModel>[];

      for (final receipt in receipts) {
        result.add(await _buildReceipt(receipt));
      }

      return result;
    });
  }
}
