
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/pos/pos_held_sale_items_dao.dart';
import '../../../../../core/database/daos/pos/pos_held_sales_dao.dart';
import '../database/pos_held_sales_local_data_source_impl.dart';
import '../mappers/pos_held_sale_companion_mapper.dart';
import '../mappers/pos_held_sale_item_mapper.dart';
import '../mappers/pos_held_sale_mapper.dart';
import '../models/pos_held_sale_details_model.dart';
import '../models/pos_held_sale_item_model.dart';
import '../models/pos_held_sale_model.dart';



@LazySingleton(as: PosHeldSalesLocalDataSource)
class PosHeldSalesLocalDataSourceImpl
    implements PosHeldSalesLocalDataSource {
  final PosHeldSalesDao _salesDao;
  final PosHeldSaleItemsDao _itemsDao;

  PosHeldSalesLocalDataSourceImpl(
    this._salesDao,
    this._itemsDao,
  );

  @override
  Future<List<PosHeldSaleModel>> getHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
    String status = 'held',
  }) async {
    final result = await _salesDao.getHeldSales(
      terminalId: terminalId,
      registerId: registerId,
      cashierId: cashierId,
      status: status,
    );

    return result.map(PosHeldSaleMapper.fromDb).toList();
  }

  @override
  Stream<List<PosHeldSaleModel>> watchHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
  }) {
    return _salesDao
        .watchHeldSales(
          terminalId: terminalId,
          registerId: registerId,
          cashierId: cashierId,
        )
        .map(
          (rows) => rows.map(PosHeldSaleMapper.fromDb).toList(),
        );
  }

  @override
  Future<PosHeldSaleModel?> getHeldSaleById(int id) async {
    final result = await _salesDao.getHeldSaleById(id);

    if (result == null) return null;

    return PosHeldSaleMapper.fromDb(result);
  }

  @override
  Future<List<PosHeldSaleItemModel>> getHeldSaleItems(
    int heldSaleId,
  ) async {
    final result = await _salesDao.getHeldSaleItems(heldSaleId);

    return result.map(PosHeldSaleItemMapper.fromDb).toList();
  }

  @override
  Future<PosHeldSaleDetailsModel> getHeldSaleDetails(
    int heldSaleId,
  ) async {
    final sale = await getHeldSaleById(heldSaleId);

    if (sale == null) {
      throw StateError('الفاتورة المعلقة غير موجودة.');
    }

    final items = await getHeldSaleItems(heldSaleId);

    return PosHeldSaleDetailsModel(
      sale: sale,
      items: items,
    );
  }

  @override
  Future<int> createHeldSale({
    required PosHeldSaleModel sale,
    required List<PosHeldSaleItemModel> items,
  }) {
    return _salesDao.createHeldSale(
      sale: PosHeldSaleCompanionMapper.toCompanion(
        sale.toEntity(),
      ),
      items: items
          .map(
            (item) => PosHeldSaleCompanionMapper.itemToCompanion(
              item.toEntity(),
            ),
          )
          .toList(),
    );
  }

  @override
  Future<PosHeldSaleModel> resumeHeldSale(int heldSaleId) async {
    final result = await _salesDao.resumeHeldSale(heldSaleId);

    return PosHeldSaleMapper.fromDb(result);
  }

  @override
  Future<int> cancelHeldSale({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  }) {
    return _salesDao.cancelHeldSale(
      heldSaleId: heldSaleId,
      reason: reason,
      updatedBy: updatedBy,
    );
  }

  @override
  Future<int> deleteHeldSalePermanently(int heldSaleId) {
    return _salesDao.deleteHeldSalePermanently(heldSaleId);
  }

  @override
  Future<int> insertItem(PosHeldSaleItemModel item) {
    return _itemsDao.insertItem(
      PosHeldSaleCompanionMapper.itemToCompanion(
        item.toEntity(),
      ),
    );
  }

  @override
  Future<bool> updateItem(PosHeldSaleItemModel item) {
    return _itemsDao.updateItem(
      _toDbItem(item),
    );
  }

  @override
  Future<int> deleteItem(int itemId) {
    return _itemsDao.deleteItem(itemId);
  }

  @override
  Stream<List<PosHeldSaleItemModel>> watchItemsByHeldSale(
    int heldSaleId,
  ) {
    return _itemsDao
        .watchItemsByHeldSale(heldSaleId)
        .map(
          (rows) => rows.map(PosHeldSaleItemMapper.fromDb).toList(),
        );
  }

  // يستخدم لتحويل Model إلى Drift row عند التحديث.
  PosHeldSaleItemDb _toDbItem(PosHeldSaleItemModel model) {
    return PosHeldSaleItemDb(
      id: model.id,
      heldSaleId: model.heldSaleId,
      productId: model.productId,
      productUnitId: model.productUnitId,
      productName: model.productName,
      productCode: model.productCode,
      barcode: model.barcode,
      unitName: model.unitName,
      quantity: model.quantity,
      conversionFactor: model.conversionFactor,
      baseQuantity: model.baseQuantity,
      unitPrice: model.unitPrice,
      baseUnitPrice: model.baseUnitPrice,
      discountPercent: model.discountPercent,
      discountAmount: model.discountAmount,
      taxPercent: model.taxPercent,
      taxAmount: model.taxAmount,
      subtotal: model.subtotal,
      total: model.total,
      sortOrder: model.sortOrder,
      notes: model.notes,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
