import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../data/database/taxes_local_data_source.dart';
import '../../domain/entities/tax.dart';
import '../../domain/repositories/taxes_repository.dart';
import '../mappers/tax_mapper.dart';

@LazySingleton(as: TaxesRepository)
class TaxesRepositoryImpl implements TaxesRepository {
  final TaxesLocalDataSource _local;

  TaxesRepositoryImpl(this._local);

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

  @override
  Future<Either<Exception, List<Tax>>> getAllTaxes() {
    return _guard(() async {
      final models = await _local.getAllTaxes();
      return models.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Stream<List<Tax>> watchAllTaxes() {
    return _local.watchAllTaxes().map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<Either<Exception, List<Tax>>> getActiveTaxes() {
    return _guard(() async {
      final models = await _local.getActiveTaxes();
      return models.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Stream<List<Tax>> watchActiveTaxes() {
    return _local.watchActiveTaxes().map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<Either<Exception, Tax?>> getTaxById(int id) {
    return _guard(() async {
      final model = await _local.getTaxById(id);
      return model?.toEntity();
    });
  }

  @override
  Future<Either<Exception, Tax?>> getTaxByCode(String code) {
    return _guard(() async {
      final model = await _local.getTaxByCode(code);
      return model?.toEntity();
    });
  }

  @override
  Future<Either<Exception, Tax?>> getDefaultTax() {
    return _guard(() async {
      final model = await _local.getDefaultTax();
      return model?.toEntity();
    });
  }

  @override
  Future<Either<Exception, List<Tax>>> searchTaxes(String query) {
    return _guard(() async {
      final models = await _local.searchTaxes(query);
      return models.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<Exception, int>> createTax(Tax tax) {
    return _guard(() async {
      final model = TaxMapper.fromEntity(tax);
      return _local.createTax(model);
    });
  }

  @override
  Future<Either<Exception, bool>> updateTax(
    int id,
    Tax tax,
  ) {
    return _guard(() async {
      final model = TaxMapper.fromEntity(tax);
      return _local.updateTax(id, model);
    });
  }

  @override
  Future<Either<Exception, bool>> setTaxActive(
    int id,
    bool active,
  ) {
    return _guard(() => _local.setTaxActive(id, active));
  }

  @override
  Future<Either<Exception, int>> deleteTax(int id) {
    return _guard(() => _local.deleteTax(id));
  }
}
