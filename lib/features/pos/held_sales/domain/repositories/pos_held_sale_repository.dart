
import 'package:fpdart/fpdart.dart';

import '../../../../../core/error/failure.dart';
import '../entities/pos_held_sale.dart';
import '../entities/pos_held_sale_item.dart';
import '../entities/pos_held_sale_details.dart';

abstract class PosHeldSalesRepository {
  Future<Either<Failure, List<PosHeldSale>>> getHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
    String status,
  });

  Stream<Either<Failure, List<PosHeldSale>>> watchHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
  });

  Future<Either<Failure, PosHeldSale?>> getHeldSaleById(int id);

  Future<Either<Failure, List<PosHeldSaleItem>>> getHeldSaleItems(
    int heldSaleId,
  );

  Future<Either<Failure, PosHeldSaleDetails>> getHeldSaleDetails(
    int heldSaleId,
  );

  Future<Either<Failure, int>> createHeldSale({
    required PosHeldSaleDetails details,
  });

  Future<Either<Failure, PosHeldSale>> resumeHeldSale(
    int heldSaleId,
  );

  Future<Either<Failure, int>> cancelHeldSale({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  });

  Future<Either<Failure, int>> deleteHeldSalePermanently(
    int heldSaleId,
  );

  Future<Either<Failure, int>> insertItem(
    PosHeldSaleItem item,
  );

  Future<Either<Failure, bool>> updateItem(
    PosHeldSaleItem item,
  );

  Future<Either<Failure, int>> deleteItem(
    int itemId,
  );

  Stream<Either<Failure, List<PosHeldSaleItem>>> watchItemsByHeldSale(
    int heldSaleId,
  );
}
