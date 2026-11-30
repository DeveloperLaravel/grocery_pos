
import 'package:drift/drift.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';

import '../../domain/entities/purchase_order.dart';

import '../../domain/enums/purchase_order.dart';

import '../../domain/repositories/purchase_orders_repository.dart';
import '../database/purchase_orders_local_datasource.dart';
import '../mappers/purchase_order_mapper.dart';

@LazySingleton(as: PurchaseOrderRepository)
class PurchaseOrderRepositoryImpl
    implements PurchaseOrderRepository {
  final PurchaseOrdersLocalDataSource _localDataSource;

  PurchaseOrderRepositoryImpl(this._localDataSource);

  // =====================================================
  // COMPANION MAPPERS
  // =====================================================

  PurchaseOrdersCompanion _orderToCompanion(
    PurchaseOrder order,
  ) {
    return PurchaseOrdersCompanion(
      supplierId: Value(order.supplierId),

      invoiceNumber: Value(order.invoiceNumber),
      supplierInvoiceNumber:
          Value(order.supplierInvoiceNumber),

      purchaseDate: Value(order.purchaseDate),
      expectedDeliveryDate:
          Value(order.expectedDeliveryDate),
      completedAt: Value(order.completedAt),

      subtotal: Value(order.subtotal),
      discount: Value(order.discount),
      tax: Value(order.tax),
      shippingCost: Value(order.shippingCost),
      additionalCost: Value(order.additionalCost),
      total: Value(order.total),

      paidAmount: Value(order.paidAmount),
      remainingAmount: Value(order.remainingAmount),

      status: Value(
        PurchaseOrderMapper.statusToDb(order.status),
      ),

      paymentStatus: Value(
        PurchaseOrderMapper.paymentStatusToDb(
          order.paymentStatus,
        ),
      ),

      notes: Value(order.notes),
      internalNotes: Value(order.internalNotes),

      updatedAt: Value(DateTime.now()),
    );
  }

  PurchaseItemsCompanion _itemToCompanion(
    PurchaseItem item,
  ) {
    return PurchaseItemsCompanion(
      purchaseOrderId: Value(item.purchaseOrderId),
      productId: Value(item.productId),
      productUnitId: Value(item.productUnitId),

      productName: Value(item.productName),
      unitName: Value(item.unitName),

      quantity: Value(item.quantity),
      conversionFactor: Value(item.conversionFactor),
      baseQuantity: Value(item.baseQuantity),

      unitPrice: Value(item.unitPrice),
      baseUnitCost: Value(item.baseUnitCost),
      total: Value(item.total),

      notes: Value(item.notes),
    );
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(
      'Exception: ',
      '',
    );
  }

  // =====================================================
  // INSERT ORDER
  // =====================================================

  @override
  Future<Either<String, int>> insertOrder(
    PurchaseOrder order,
  ) async {
    try {
      if (order.items.isEmpty) {
        return const Left(
          'يجب إضافة صنف واحد على الأقل لأمر الشراء.',
        );
      }

      if (order.status != PurchaseOrderStatus.draft) {
        return const Left(
          'يجب إنشاء أمر الشراء كمسودة أولاً.',
        );
      }

      final orderId = await _localDataSource.insertOrder(
        order: _orderToCompanion(order),
        items: order.items.map((item) {
          return _itemToCompanion(
            item.copyWith(purchaseOrderId: 0),
          );
        }).toList(),
      );

      return Right(orderId);
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // UPDATE ORDER
  // =====================================================

  @override
  Future<Either<String, bool>> updateOrder(
    PurchaseOrder order,
  ) async {
    try {
      if (!order.canEdit) {
        return const Left(
          'لا يمكن تعديل أمر الشراء إلا إذا كان مسودة.',
        );
      }

      final updated = await _localDataSource.updateOrder(
        order.id,
        _orderToCompanion(order),
      );

      return Right(updated);
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // DELETE ORDER
  // =====================================================

  @override
  Future<Either<String, bool>> deleteOrder(int id) async {
    try {
      final orderResult = await _localDataSource.getOrderById(id);

      if (orderResult == null) {
        return const Left('أمر الشراء غير موجود.');
      }

      if (orderResult.status != 'draft') {
        return const Left(
          'لا يمكن حذف أمر شراء غير مسودة.',
        );
      }

      return Right(
        (await _localDataSource.deleteOrder(id)) > 0,
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  @override
  Future<Either<String, PurchaseOrder?>> getOrderById(
    int id,
  ) async {
    try {
      final result = await _localDataSource.getOrderById(id);

      return Right(
        result == null
            ? null
            : PurchaseOrderMapper.orderToEntity(result),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // GET ALL
  // =====================================================

  @override
  Future<Either<String, List<PurchaseOrder>>> getAllOrders() async {
    try {
      final result = await _localDataSource.getAllOrders();

      return Right(
        PurchaseOrderMapper.ordersToEntities(result),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  @override
  Stream<List<PurchaseOrder>> watchAllOrders() {
    return _localDataSource.watchAllOrders().map(
      PurchaseOrderMapper.ordersToEntities,
    );
  }

  // =====================================================
  // BY SUPPLIER
  // =====================================================

  @override
  Future<Either<String, List<PurchaseOrder>>> getOrdersBySupplier(
    int supplierId,
  ) async {
    try {
      final result =
          await _localDataSource.getOrdersBySupplier(supplierId);

      return Right(
        PurchaseOrderMapper.ordersToEntities(result),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  @override
  Stream<List<PurchaseOrder>> watchOrdersBySupplier(
    int supplierId,
  ) {
    return _localDataSource
        .watchOrdersBySupplier(supplierId)
        .map(PurchaseOrderMapper.ordersToEntities);
  }

  // =====================================================
  // BY STATUS
  // =====================================================

  @override
  Future<Either<String, List<PurchaseOrder>>> getOrdersByStatus(
    PurchaseOrderStatus status,
  ) async {
    try {
      final result = await _localDataSource.getOrdersByStatus(
        PurchaseOrderMapper.statusToDb(status),
      );

      return Right(
        PurchaseOrderMapper.ordersToEntities(result),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // GET ITEMS
  // =====================================================

  @override
  Future<Either<String, List<PurchaseItem>>> getOrderItems(
    int orderId,
  ) async {
    try {
      final result = await _localDataSource.getOrderItems(orderId);

      return Right(
        PurchaseOrderMapper.itemsToEntities(result),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // WATCH ITEMS
  // =====================================================

  @override
  Stream<List<PurchaseItem>> watchOrderItems(int orderId) {
    return _localDataSource.watchOrderItems(orderId).map(
      PurchaseOrderMapper.itemsToEntities,
    );
  }

  // =====================================================
  // UPDATE ITEM
  // =====================================================

  @override
  Future<Either<String, bool>> updateOrderItem(
    int id,
    PurchaseItem item,
  ) async {
    try {
      final order = await _localDataSource.getOrderById(
        item.purchaseOrderId,
      );

      if (order == null) {
        return const Left('أمر الشراء غير موجود.');
      }

      if (order.status != 'draft') {
        return const Left(
          'لا يمكن تعديل أصناف أمر شراء غير مسودة.',
        );
      }

      final result = await _localDataSource.updateOrderItem(
        id,
        _itemToCompanion(item),
      );

      return Right(result);
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // DELETE ITEM
  // =====================================================

  @override
  Future<Either<String, bool>> deleteOrderItem(int id) async {
    try {
      final item = await _localDataSource.getOrderItems(
        -1,
      );

      // لا نستخدم نتيجة هذه القائمة لتحديد الصنف.
      // يتم تنفيذ الحذف بعد التحقق من أمر الشراء في DAO
      // في النسخة المحسنة الموضحة أدناه.

      if (item.any((element) => element.id == id)) {
        return const Left('تعذر تحديد أمر الشراء.');
      }

      return const Left(
        'استخدم حذف الصنف بعد التحقق من حالة أمر الشراء.',
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // DELETE ITEMS BY ORDER
  // =====================================================

  @override
  Future<Either<String, int>> deleteItemsByOrderId(
    int orderId,
  ) async {
    try {
      final order = await _localDataSource.getOrderById(orderId);

      if (order == null) {
        return const Left('أمر الشراء غير موجود.');
      }

      if (order.status != 'draft') {
        return const Left(
          'لا يمكن حذف الأصناف من أمر شراء غير مسودة.',
        );
      }

      final deleted =
          await _localDataSource.deleteItemsByOrderId(orderId);

      return Right(deleted);
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  // =====================================================
  // STATISTICS
  // =====================================================

  @override
  Future<Either<String, int>> getPurchaseItemsCount(
    int orderId,
  ) async {
    try {
      return Right(
        await _localDataSource.getPurchaseItemsCount(orderId),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }

  @override
  Future<Either<String, double>> getPurchaseOrderItemsTotal(
    int orderId,
  ) async {
    try {
      return Right(
        await _localDataSource.getPurchaseOrderItemsTotal(orderId),
      );
    } catch (error) {
      return Left(_errorMessage(error));
    }
  }
}
