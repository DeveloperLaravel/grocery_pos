part of 'catalog_dao.dart';

extension RepackStock on CatalogDao {
  Future<int> convert(Repack r) => db.transaction(() async {
    void guard() {
      if (!getIt.isRegistered<StaffSession>()) {
        throw StateError('permission');
      }
      final s = getIt<StaffSession>();
      if (!s.admin || s.id != r.actor || s.revision != r.revision) {
        throw StateError('permission');
      }
    }

    guard();
    final p = await db.productsDao.getProductById(r.id);
    if (p == null || !p.isActive || !r.matches(await options(r.id))) {
      throw StateError('changed');
    }
    final pending = await db
        .customSelect(
          '''
SELECT 1 FROM stock_count_items i JOIN stock_counts h ON h.id=i.count_id WHERE i.product_id=?1 AND h.status not in ('applied','cancelled')
 UNION ALL
SELECT 1 FROM stock_adjustment_items i JOIN stock_adjustments h ON h.id=i.adjustment_id WHERE i.product_id=?1 AND h.status not in ('applied','cancelled')
 UNION ALL
SELECT 1 FROM stock_transfer_items i JOIN stock_transfers h ON h.id=i.transfer_id WHERE i.product_id=?1 AND h.status not in ('received','cancelled')
 UNION ALL
SELECT 1 FROM purchase_items i JOIN purchase_orders h ON h.id=i.purchase_order_id WHERE i.product_id=?1 AND h.status not in ('received','cancelled')
 UNION ALL
SELECT 1 FROM pos_held_sale_items i JOIN pos_held_sales h ON h.id=i.held_sale_id WHERE i.product_id=?1 AND h.status = 'held'
 UNION ALL
SELECT 1 FROM sale_items i JOIN sales h ON h.id=i.sale_id WHERE i.product_id=?1 AND h.status in ('held','draft','pending') LIMIT 1
''',
          variables: [Variable.withInt(r.id)],
        )
        .get();
    if (pending.isNotEmpty) {
      throw StateError('pending');
    }
    final stocks = await (db.select(
      db.productStocks,
    )..where((x) => x.productId.equals(r.id))).get();
    for (final st in stocks) {
      if (st.reservedQuantity != 0 ||
          st.quantity != st.availableQuantity ||
          !st.isActive ||
          (st.averageCost * st.quantity - st.totalCost).abs() > 0.000001) {
        throw StateError('reserved');
      }
    }
    if (p.baseUnit != r.source.name) {
      throw StateError('changed');
    }
    final now = DateTime.now();
    final id = await db
        .into(db.products)
        .insert(
          ProductsCompanion.insert(
            name: p.name,
            description: Value(p.description),
            categoryId: Value(p.categoryId),
            brandId: Value(p.brandId),
            productType: Value(p.productType),
            allowDecimalQuantity: Value(p.allowDecimalQuantity),
            baseUnit: Value(r.name),
            salePrice: Value(r.sale),
            costPrice: Value(r.cost),
          ),
        );
    final newIds = <String, int>{};
    for (final u in r.packs) {
      newIds[u.name] = await db
          .into(db.productUnits)
          .insert(
            ProductUnitsCompanion.insert(
              productId: id,
              unitName: u.name,
              conversionFactor: Value(u.factor),
              costPrice: Value(u.cost),
              salePrice: Value(u.sale),
              isActive: Value(u.active),
              sortOrder: Value(u.order),
              isBaseUnit: Value(u.base),
              isDefault: Value(u.preferred),
            ),
          );
    }
    final codes = await (db.select(
      db.productBarcodes,
    )..where((b) => b.productId.equals(r.id) & b.isActive.equals(true))).get();
    for (final b in codes) {
      final original = b.productUnitId == null
          ? r.snapshot.units.singleWhere((u) => u.preferred)
          : r.snapshot.units.singleWhere((u) => u.id == b.productUnitId);
      if (!original.active) throw StateError('changed');
      await (db.update(
        db.productBarcodes,
      )..where((x) => x.id.equals(b.id))).write(
        ProductBarcodesCompanion(
          productId: Value(id),
          productUnitId: Value(newIds[original.name]!),
          isDefault: const Value(false),
          updatedAt: Value(now),
        ),
      );
    }
    for (final st in stocks) {
      final store = st.storeId;
      if (st.quantity > 0) {
        for (final incoming in [false, true]) {
          final action = incoming ? 'in' : 'out';
          await db.stockMovementsDao.recordMovementInTransaction(
            storeId: store,
            productId: incoming ? id : r.id,
            movementNumber: 'UC-$id-$store-$action',
            movementType: action,
            referenceType: 'unit_conversion',
            referenceId: incoming ? r.id : id,
            enteredQuantity: incoming ? r.after[store]! : st.quantity,
            conversionFactor: 1,
            unitCost: incoming ? st.averageCost / r.ratio : st.averageCost,
            createdBy: r.actor,
            movementDate: now,
            note:
                '1 ${r.source.name} = ${r.ratio} ${r.name} (#${r.id} -> #$id)',
          );
        }
        final next =
            await (db.select(db.productStocks)..where(
                  (x) => x.productId.equals(id) & x.storeId.equals(store),
                ))
                .getSingle();
        if ((next.totalCost - st.totalCost).abs() > 0.000001 ||
            next.quantity != r.after[store]) {
          throw StateError('reserved');
        }
      } else {
        await db
            .into(db.productStocks)
            .insert(
              ProductStocksCompanion.insert(storeId: store, productId: id),
            );
      }
      await (db.update(
        db.productStocks,
      )..where((x) => x.productId.equals(id) & x.storeId.equals(store))).write(
        ProductStocksCompanion(
          minStock: Value(st.minStock * r.ratio),
          maxStock: Value(st.maxStock == null ? null : st.maxStock! * r.ratio),
        ),
      );
    }
    await (db.update(db.products)..where((x) => x.id.equals(r.id))).write(
      ProductsCompanion(isActive: const Value(false), updatedAt: Value(now)),
    );
    guard();
    return id;
  });
}
