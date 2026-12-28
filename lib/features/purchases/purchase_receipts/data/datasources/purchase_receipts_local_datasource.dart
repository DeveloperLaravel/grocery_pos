import '../../../../../core/utils/quantity_utils.dart';
import '../../../../../core/utils/sale_posting.dart';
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
        throw Exception('لا يمكن إضافة أصناف إلى سند استلام غير مسودة.');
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
  Future<PurchaseReceiptModel?> confirmPurchaseReceipt(int receiptId) async {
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

      final orderId = receipt.purchaseOrderId;
      final order = await _database.purchaseOrdersDao.getOrderById(orderId);
      if (order == null ||
          !{'confirmed', 'partially_received'}.contains(order.status)) {
        throw StateError('يجب أن يكون أمر الشراء مؤكداً وقابلاً للاستلام');
      }
      final lines = await _database.purchaseOrdersDao.getOrderItems(orderId);
      final byId = {for (final row in lines) row.id: row};
      final accepted = await _itemsDao.confirmedQuantities(orderId);
      final basis = lines.fold<int>(
        0,
        (sum, line) => sum + millimes(line.total),
      );
      final invoiceUnits = millimes(order.total);
      if (basis == 0 && invoiceUnits > 0) {
        throw StateError('لا توجد قيمة بنود لتوزيع تكلفة الشراء');
      }
      // Allocate invoice adjustments by line value, then by accepted quantity.
      final costs = <int, int>{};
      var cumulative = 0;
      var allocated = 0;
      for (final line
          in (lines.toList()..sort((a, b) => a.id.compareTo(b.id)))) {
        cumulative += millimes(line.total);
        final target = proportionalUnits(invoiceUnits, cumulative, basis);
        costs[line.id] = target - allocated;
        allocated = target;
      }
      var receiptUnits = 0;
      for (final receiptItem in receiptItems) {
        final purchaseItem = byId[receiptItem.purchaseItemId];
        if (purchaseItem == null) throw StateError('البند لا يتبع أمر الشراء');
        final acceptedQuantity = QuantityUtils.accepted(
          receiptItem.quantity,
          receiptItem.rejectedQuantity,
        );
        if (acceptedQuantity == 0) continue;
        final id = purchaseItem.id;
        final next = (accepted[id] ?? 0.0) + acceptedQuantity;
        if (next - purchaseItem.quantity > QuantityUtils.tolerance) {
          throw StateError('إجمالي الاستلام يتجاوز الكمية المطلوبة');
        }
        final lineUnits = costs[id]!;
        final receivedUnits =
            allocatedMillimes(lineUnits, next, purchaseItem.quantity) -
            allocatedMillimes(
              lineUnits,
              accepted[id] ?? 0,
              purchaseItem.quantity,
            );
        receiptUnits += receivedUnits;
        accepted[id] = next;
        await _database.stockMovementsDao.recordMovementInTransaction(
          storeId: store.id,
          productId: purchaseItem.productId,
          movementNumber: 'PR${receipt.id}-I${receiptItem.id}',
          movementType: 'purchase',
          referenceType: 'purchase_receipt',
          referenceId: receipt.id,
          productUnitId: purchaseItem.productUnitId,
          unitName: purchaseItem.unitName,
          conversionFactor: purchaseItem.conversionFactor,
          enteredQuantity: acceptedQuantity,
          unitCost: receivedUnits / 1000 / acceptedQuantity,
          movementDate: receipt.receivedAt,
          note: 'سند الاستلام ${receipt.receiptNumber}',
        );
      }

      final updatedCount = await _receiptsDao.confirmDraft(receiptId);

      if (updatedCount == 0) {
        throw StateError('تعذر تأكيد سند الاستلام.');
      }
      await _database.purchaseTransactionsDao.postSupplierMovement(
        supplierId: order.supplierId,
        documentId: receipt.id,
        reference: receipt.receiptNumber,
        date: receipt.receivedAt,
        units: receiptUnits,
      );

      final complete = lines.every(
        (line) =>
            ((accepted[line.id] ?? 0.0) - line.quantity).abs() <=
            QuantityUtils.tolerance,
      );
      final status = complete
          ? 'received'
          : accepted.values.any((value) => value > 0)
          ? 'partially_received'
          : 'confirmed';
      await _database.purchaseOrdersDao.setReceiptStatus(orderId, status);
      await _database.auditLogsDao.logAction(
        action: 'purchase.received',
        entityType: 'purchase_receipt',
        entityId: '$receiptId',
        metadata: {'orderId': orderId, 'status': status},
      );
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

  Future<PurchaseReceiptModel> _buildReceipt(PurchaseReceiptDb receipt) async {
    final dbItems = await _itemsDao.getItemsByReceiptId(receipt.id);

    final itemModels = dbItems.map(PurchaseReceiptItemModel.fromDb).toList();

    return PurchaseReceiptModel.fromDb(receipt, items: itemModels);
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
  Future<PurchaseReceiptModel?> getPurchaseReceiptById(int id) async {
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
    final receipts = await _receiptsDao.getByOrder(purchaseOrderId);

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
    return _receiptsDao.watchByOrder(purchaseOrderId).asyncMap((
      receipts,
    ) async {
      final result = <PurchaseReceiptModel>[];

      for (final receipt in receipts) {
        result.add(await _buildReceipt(receipt));
      }

      return result;
    });
  }
}
