import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_tax.dart';
import '../../domain/repositories/product_taxes_repository.dart';
import '../database/product_taxes_local_data_source.dart';


@LazySingleton(as: ProductTaxesRepository)
class ProductTaxesRepositoryImpl
    implements ProductTaxesRepository {
  final ProductTaxesLocalDataSource _local;

  ProductTaxesRepositoryImpl(this._local);

  Future<Either<Exception, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Exception catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  // ignore: unused_element
  List<ProductTax> _toEntities(
    List<dynamic> models,
  ) {
    return models
        .map((e) => (e as dynamic).toEntity() as ProductTax)
        .toList();
  }

  @override
  Future<Either<Exception, List<ProductTax>>> getAll() {
    return _guard(() async {
      final rows = await _local.getAll();
      return rows.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Stream<List<ProductTax>> watchAll() {
    return _local.watchAll().map(
      (rows) => rows.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<Exception, List<ProductTax>>> getByProduct(
    int productId,
  ) {
    return _guard(() async {
      final rows = await _local.getByProduct(productId);
      return rows.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Stream<List<ProductTax>> watchByProduct(int productId) {
    return _local.watchByProduct(productId).map(
      (rows) => rows.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Future<Either<Exception, List<ProductTax>>> getByTax(int taxId) {
    return _guard(() async {
      final rows = await _local.getByTax(taxId);
      return rows.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<Exception, bool>> hasTax(
    int productId,
    int taxId,
  ) {
    return _guard(() => _local.hasTax(productId, taxId));
  }

  @override
  Future<Either<Exception, int>> assignTax({
    required int productId,
    required int taxId,
  }) {
    return _guard(
      () => _local.assignTax(
        productId: productId,
        taxId: taxId,
      ),
    );
  }

  @override
  Future<Either<Exception, Unit>> assignTaxes({
    required int productId,
    required List<int> taxIds,
  }) {
    return _guard(() async {
      await _local.assignTaxes(
        productId: productId,
        taxIds: taxIds,
      );
      return unit;
    });
  }

  @override
  Future<Either<Exception, int>> removeTax({
    required int productId,
    required int taxId,
  }) {
    return _guard(
      () => _local.removeTax(
        productId: productId,
        taxId: taxId,
      ),
    );
  }

  @override
  Future<Either<Exception, int>> removeAllByProduct(
    int productId,
  ) {
    return _guard(
      () => _local.removeAllByProduct(productId),
    );
  }

  @override
  Future<Either<Exception, bool>> setActive(
    int id,
    bool active,
  ) {
    return _guard(
      () => _local.setActive(id, active),
    );
  }
}