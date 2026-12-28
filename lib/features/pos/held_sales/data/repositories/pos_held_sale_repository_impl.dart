import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../../domain/entities/pos_held_sale.dart';
import '../../domain/entities/pos_held_sale_details.dart';
import '../../domain/entities/pos_held_sale_item.dart';
import '../../domain/repositories/pos_held_sale_repository.dart';
import '../datasources/pos_held_sales_local_data_source.dart';
import '../models/pos_held_sale_item_model.dart';
import '../models/pos_held_sale_model.dart';

@LazySingleton(as: PosHeldSalesRepository)
class PosHeldSalesRepositoryImpl implements PosHeldSalesRepository {
  final PosHeldSalesLocalDataSource _localDataSource;

  PosHeldSalesRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<PosHeldSale>>> getHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
    String status = 'held',
  }) async {
    try {
      final sales = await _localDataSource.getHeldSales(
        terminalId: terminalId,
        registerId: registerId,
        cashierId: cashierId,
        status: status,
      );
      return Right(sales.map((sale) => sale.toEntity()).toList());
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Stream<Either<Failure, List<PosHeldSale>>> watchHeldSales({
    int? terminalId,
    int? registerId,
    int? cashierId,
  }) async* {
    try {
      await for (final sales in _localDataSource.watchHeldSales(
        terminalId: terminalId,
        registerId: registerId,
        cashierId: cashierId,
      )) {
        yield Right(sales.map((sale) => sale.toEntity()).toList());
      }
    } catch (error) {
      yield Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, PosHeldSale?>> getHeldSaleById(int id) async {
    try {
      final sale = await _localDataSource.getHeldSaleById(id);
      return Right(sale?.toEntity());
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, List<PosHeldSaleItem>>> getHeldSaleItems(
    int heldSaleId,
  ) async {
    try {
      final items = await _localDataSource.getHeldSaleItems(heldSaleId);
      return Right(items.map((item) => item.toEntity()).toList());
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, PosHeldSaleDetails>> getHeldSaleDetails(
    int heldSaleId,
  ) async {
    try {
      final details = await _localDataSource.getHeldSaleDetails(heldSaleId);
      return Right(details.toEntity());
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, int>> createHeldSale({
    required PosHeldSaleDetails details,
  }) async {
    try {
      final sale = PosHeldSaleModel.fromEntity(details.sale);
      final items = details.items.map(PosHeldSaleItemModel.fromEntity).toList();
      final id = await _localDataSource.createHeldSale(
        sale: sale,
        items: items,
      );
      return Right(id);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, PosHeldSale>> resumeHeldSale(
    int heldSaleId,
  ) async {
    try {
      final sale = await _localDataSource.resumeHeldSale(heldSaleId);
      return Right(sale.toEntity());
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, int>> cancelHeldSale({
    required int heldSaleId,
    required String reason,
    int? updatedBy,
  }) async {
    try {
      final count = await _localDataSource.cancelHeldSale(
        heldSaleId: heldSaleId,
        reason: reason,
        updatedBy: updatedBy,
      );
      return Right(count);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, int>> deleteHeldSalePermanently(
    int heldSaleId,
  ) async {
    try {
      final count =
          await _localDataSource.deleteHeldSalePermanently(heldSaleId);
      return Right(count);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, int>> insertItem(PosHeldSaleItem item) async {
    try {
      final id = await _localDataSource.insertItem(
        PosHeldSaleItemModel.fromEntity(item),
      );
      return Right(id);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, bool>> updateItem(PosHeldSaleItem item) async {
    try {
      final updated = await _localDataSource.updateItem(
        PosHeldSaleItemModel.fromEntity(item),
      );
      return Right(updated);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Future<Either<Failure, int>> deleteItem(int itemId) async {
    try {
      final count = await _localDataSource.deleteItem(itemId);
      return Right(count);
    } catch (error) {
      return Left(_toFailure(error));
    }
  }

  @override
  Stream<Either<Failure, List<PosHeldSaleItem>>> watchItemsByHeldSale(
    int heldSaleId,
  ) async* {
    try {
      await for (final items
          in _localDataSource.watchItemsByHeldSale(heldSaleId)) {
        yield Right(items.map((item) => item.toEntity()).toList());
      }
    } catch (error) {
      yield Left(_toFailure(error));
    }
  }

  Failure _toFailure(Object error) {
    if (error is ArgumentError) {
      return ValidationFailure(
        message: error.message?.toString() ?? error.toString(),
      );
    }
    if (error is StateError) {
      return DatabaseFailure(message: error.message.toString());
    }

    final message = error.toString();
    return DatabaseFailure(
      message: message.startsWith('Exception: ')
          ? message.substring('Exception: '.length)
          : message,
    );
  }
}
