
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';

import '../mappers/stock_adjustments_mapper.dart';
import 'stock_adjustments_local_datasource.dart';

@LazySingleton(as: StockAdjustmentsLocalDataSource)
class StockAdjustmentsLocalDataSourceImpl
    implements StockAdjustmentsLocalDataSource {
  final AppDatabase _database;

  StockAdjustmentsLocalDataSourceImpl(this._database);

  // =====================================================
  // Adjustment CRUD
  // =====================================================

  @override
  Future<int> createAdjustment(
    StockAdjustment adjustment,
  ) {
    return _database.stockAdjustmentsDao.createAdjustment(
      adjustment: StockAdjustmentsMapper.toCompanion(adjustment),
      items: adjustment.items
          .map(StockAdjustmentsMapper.itemToCompanion)
          .toList(),
    );
  }

  @override
  Future<bool> updateAdjustment(
    StockAdjustment adjustment,
  ) async {
    return _database.stockAdjustmentsDao.updateAdjustment(
      adjustment.id,
      StockAdjustmentsMapper.toCompanion(adjustment),
    );
  }

  @override
  Future<int> deleteAdjustment(int id) {
    return _database.stockAdjustmentsDao.deleteAdjustment(id);
  }

  @override
  Future<StockAdjustment?> getAdjustmentById(int id) async {
    final result =
        await _database.stockAdjustmentsDao.getAdjustmentById(id);

    if (result == null) return null;

    final items = await getAdjustmentItems(id);

    return StockAdjustmentsMapper.toEntity(
      result,
      items: items,
    );
  }

  @override
  Future<StockAdjustment?> getAdjustmentByNumber(
    String number,
  ) async {
    final result =
        await _database.stockAdjustmentsDao.getAdjustmentByNumber(number);

    if (result == null) return null;

    final items = await getAdjustmentItems(result.id);

    return StockAdjustmentsMapper.toEntity(
      result,
      items: items,
    );
  }

  @override
  Future<List<StockAdjustment>> getAllAdjustments() async {
    final results =
        await _database.stockAdjustmentsDao.getAllAdjustments();

    final adjustments = <StockAdjustment>[];

    for (final result in results) {
      final items = await getAdjustmentItems(result.id);

      adjustments.add(
        StockAdjustmentsMapper.toEntity(
          result,
          items: items,
        ),
      );
    }

    return adjustments;
  }

  @override
  Future<List<StockAdjustment>> getAdjustmentsByStore(
    int storeId,
  ) async {
    final results =
        await _database.stockAdjustmentsDao.getAdjustmentsByStore(storeId);

    final adjustments = <StockAdjustment>[];

    for (final result in results) {
      final items = await getAdjustmentItems(result.id);

      adjustments.add(
        StockAdjustmentsMapper.toEntity(
          result,
          items: items,
        ),
      );
    }

    return adjustments;
  }

  @override
  Future<List<StockAdjustment>> getAdjustmentsByStatus(
    String status,
  ) async {
    final results =
        await _database.stockAdjustmentsDao.getAdjustmentsByStatus(status);

    final adjustments = <StockAdjustment>[];

    for (final result in results) {
      final items = await getAdjustmentItems(result.id);

      adjustments.add(
        StockAdjustmentsMapper.toEntity(
          result,
          items: items,
        ),
      );
    }

    return adjustments;
  }

  @override
  Stream<List<StockAdjustment>> watchAllAdjustments() {
    return _database.stockAdjustmentsDao
        .watchAllAdjustments()
        .asyncMap((results) async {
      final adjustments = <StockAdjustment>[];

      for (final result in results) {
        final items = await getAdjustmentItems(result.id);

        adjustments.add(
          StockAdjustmentsMapper.toEntity(
            result,
            items: items,
          ),
        );
      }

      return adjustments;
    });
  }

  @override
  Stream<List<StockAdjustment>> watchAdjustmentsByStore(
    int storeId,
  ) {
    return _database.stockAdjustmentsDao
        .watchAdjustmentsByStore(storeId)
        .asyncMap((results) async {
      final adjustments = <StockAdjustment>[];

      for (final result in results) {
        final items = await getAdjustmentItems(result.id);

        adjustments.add(
          StockAdjustmentsMapper.toEntity(
            result,
            items: items,
          ),
        );
      }

      return adjustments;
    });
  }

  // =====================================================
  // Adjustment Items
  // =====================================================

  @override
  Future<List<StockAdjustmentItem>> getAdjustmentItems(
    int adjustmentId,
  ) async {
    final results = await _database.stockAdjustmentsDao
        .getAdjustmentItems(adjustmentId);

    return results
        .map(StockAdjustmentsMapper.itemToEntity)
        .toList();
  }

  @override
  Stream<List<StockAdjustmentItem>> watchAdjustmentItems(
    int adjustmentId,
  ) {
    return _database.stockAdjustmentsDao
        .watchAdjustmentItems(adjustmentId)
        .map(
          (results) => results
              .map(StockAdjustmentsMapper.itemToEntity)
              .toList(),
        );
  }

  @override
  Future<int> addAdjustmentItem(
    StockAdjustmentItem item,
  ) {
    return _database.stockAdjustmentsDao.addAdjustmentItem(
      StockAdjustmentsMapper.itemToCompanion(item),
    );
  }

  @override
  Future<bool> updateAdjustmentItem(
    StockAdjustmentItem item,
  ) {
    return _database.stockAdjustmentsDao.updateAdjustmentItem(
      item.id,
      StockAdjustmentsMapper.itemToCompanion(item),
    );
  }

  @override
  Future<int> deleteAdjustmentItem(int itemId) {
    return _database.stockAdjustmentsDao.deleteAdjustmentItem(itemId);
  }

  @override
  Future<void> replaceAdjustmentItems({
    required int adjustmentId,
    required List<StockAdjustmentItem> items,
  }) {
    return _database.stockAdjustmentsDao.replaceAdjustmentItems(
      adjustmentId: adjustmentId,
      items: items
          .map(StockAdjustmentsMapper.itemToCompanion)
          .toList(),
    );
  }

  // =====================================================
  // Workflow
  // =====================================================

  @override
  Future<bool> approveAdjustment({
    required int id,
    String? approvedBy,
  }) {
    return _database.stockAdjustmentsDao.approveAdjustment(
      id: id,
      approvedBy: approvedBy,
    );
  }

  @override
  Future<bool> applyAdjustment({
    required int id,
    String? appliedBy,
  }) {
    return _database.stockAdjustmentsDao.applyAdjustment(
      id: id,
      appliedBy: appliedBy,
    );
  }

  @override
  Future<bool> cancelAdjustment(int id) {
    return _database.stockAdjustmentsDao.cancelAdjustment(id);
  }
}