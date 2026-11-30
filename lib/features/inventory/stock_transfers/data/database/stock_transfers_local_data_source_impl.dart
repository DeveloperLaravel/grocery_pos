
import 'package:injectable/injectable.dart';


import '../../../../../core/database/daos/inventory/stock_transfers_dao.dart';
import '../mappers/stock_transfer_mapper.dart';
import '../models/stock_transfer_item_model.dart';
import '../models/stock_transfer_model.dart';
import 'stock_transfers_local_data_source.dart';

@LazySingleton(as: StockTransfersLocalDataSource)
class StockTransfersLocalDataSourceImpl
    implements StockTransfersLocalDataSource {
  final StockTransfersDao _dao;

  StockTransfersLocalDataSourceImpl(this._dao);

  // =====================================================
  // Create
  // =====================================================

  @override
  Future<int> createTransfer({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
  }) {
    return _dao.createTransfer(
      transferNumber: transferNumber,
      fromStoreId: fromStoreId,
      toStoreId: toStoreId,
      transferDate: transferDate,
      expectedArrivalDate: expectedArrivalDate,
      note: note,
      createdBy: createdBy,
    );
  }

  // =====================================================
  // Items CRUD
  // =====================================================

  @override
  Future<int> addTransferItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    double conversionFactor = 1,
    double unitCost = 0,
    String? note,
  }) {
    return _dao.addTransferItem(
      transferId: transferId,
      productId: productId,
      productUnitId: productUnitId,
      unitName: unitName,
      enteredQuantity: enteredQuantity,
      conversionFactor: conversionFactor,
      unitCost: unitCost,
      note: note,
    );
  }

  @override
  Future<bool> updateTransferItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
  }) {
    return _dao.updateTransferItem(
      itemId: itemId,
      enteredQuantity: enteredQuantity,
      unitCost: unitCost,
      note: note,
    );
  }

  @override
  Future<bool> removeTransferItem(int itemId) {
    return _dao.removeTransferItem(itemId);
  }

  // =====================================================
  // Workflow
  // =====================================================

  @override
  Future<void> approveTransfer({
    required int transferId,
    int? approvedBy,
  }) {
    return _dao.approveTransfer(
      transferId: transferId,
      approvedBy: approvedBy,
    );
  }

  @override
  Future<void> shipTransfer({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
  }) {
    return _dao.shipTransfer(
      transferId: transferId,
      shippedBy: shippedBy,
      shippedAt: shippedAt,
    );
  }

  @override
  Future<void> receiveTransferItem({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
  }) {
    return _dao.receiveTransferItem(
      itemId: itemId,
      receivedEnteredQuantity: receivedEnteredQuantity,
      receivedBy: receivedBy,
      receivedAt: receivedAt,
      note: note,
    );
  }

  @override
  Future<void> cancelTransfer(int transferId) {
    return _dao.cancelTransfer(transferId);
  }

  @override
  Future<bool> deleteDraftTransfer(int transferId) {
    return _dao.deleteDraftTransfer(transferId);
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<List<StockTransferModel>> getAllTransfers() async {
    final result = await _dao.getAllTransfers();

    return result
        .map((item) => StockTransferMapper.fromDb(item))
        .toList();
  }

  @override
  Future<StockTransferModel?> getTransferById(int id) async {
    final result = await _dao.getTransferById(id);

    if (result == null) return null;

    final items = await _dao.getTransferItems(id);

    return StockTransferMapper.fromDb(
      result,
      items: items,
    );
  }

  @override
  Future<StockTransferModel?> getTransferByNumber(
    String number,
  ) async {
    final result = await _dao.getTransferByNumber(number);

    if (result == null) return null;

    final items = await _dao.getTransferItems(result.id);

    return StockTransferMapper.fromDb(
      result,
      items: items,
    );
  }

  @override
  Future<List<StockTransferItemModel>> getTransferItems(
    int transferId,
  ) async {
    final result = await _dao.getTransferItems(transferId);

    return result
        .map(StockTransferMapper.itemFromDb)
        .toList();
  }

  @override
  Future<List<StockTransferModel>> getTransfersByStatus(
    String status,
  ) async {
    final result = await _dao.getTransfersByStatus(status);

    return result
        .map((item) => StockTransferMapper.fromDb(item))
        .toList();
  }

  @override
  Future<List<StockTransferModel>> getTransfersByStore(
    int storeId,
  ) async {
    final result = await _dao.getTransfersByStore(storeId);

    return result
        .map((item) => StockTransferMapper.fromDb(item))
        .toList();
  }

  // =====================================================
  // Watch
  // =====================================================

  @override
  Stream<List<StockTransferModel>> watchAllTransfers() {
    return _dao.watchAllTransfers().map(
          (items) => items
              .map((item) => StockTransferMapper.fromDb(item))
              .toList(),
        );
  }

  @override
  Stream<List<StockTransferModel>> watchTransfersByStatus(
    String status,
  ) {
    return _dao.watchTransfersByStatus(status).map(
          (items) => items
              .map((item) => StockTransferMapper.fromDb(item))
              .toList(),
        );
  }

  @override
  Stream<List<StockTransferItemModel>> watchTransferItems(
    int transferId,
  ) {
    return _dao.watchTransferItems(transferId).map(
          (items) => items
              .map(StockTransferMapper.itemFromDb)
              .toList(),
        );
  }

  // =====================================================
  // Statistics
  // =====================================================

  @override
  Future<int> countTransfers() {
    return _dao.countTransfers();
  }

  @override
  Future<int> countTransfersByStatus(String status) {
    return _dao.countTransfersByStatus(status);
  }
}
