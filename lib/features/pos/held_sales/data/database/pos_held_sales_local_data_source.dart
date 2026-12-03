
import '../models/pos_held_sale_details_model.dart';
import '../models/pos_held_sale_item_model.dart';
import '../models/pos_held_sale_model.dart';

abstract class PosHeldSalesLocalDataSource {
  Future<List<PosHeldSaleModel>> getHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
    String status,
  });

  Stream<List<PosHeldSaleModel>> watchHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
  });

  Future<PosHeldSaleModel?> getHeldSaleById(int id);

  Future<List<PosHeldSaleItemModel>> getHeldSaleItems(
    int heldSaleId,
  );

  Future<PosHeldSaleDetailsModel> getHeldSaleDetails(
    int heldSaleId,
  );

  Future<int> createHeldSale({
    required PosHeldSaleModel sale,
    required List<PosHeldSaleItemModel> items,
  });

  Future<PosHeldSaleModel> resumeHeldSale(int heldSaleId);

  Future<int> cancelHeldSale({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  });

  Future<int> deleteHeldSalePermanently(int heldSaleId);

  Future<int> insertItem(PosHeldSaleItemModel item);

  Future<bool> updateItem(PosHeldSaleItemModel item);

  Future<int> deleteItem(int itemId);

  Stream<List<PosHeldSaleItemModel>> watchItemsByHeldSale(
    int heldSaleId,
  );
}
