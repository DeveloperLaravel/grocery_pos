
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/tax.dart';
import '../repositories/taxes_repository.dart';

// =====================================================
// GET ALL TAXES
// =====================================================

@lazySingleton
class GetAllTaxes {
  final TaxesRepository _repository;

  GetAllTaxes(this._repository);

  TaskEither<Exception, List<Tax>> call() {
    return TaskEither(
      () => _repository.getAllTaxes(),
    );
  }
}

// =====================================================
// WATCH ALL TAXES
// =====================================================

@lazySingleton
class WatchAllTaxes {
  final TaxesRepository _repository;

  WatchAllTaxes(this._repository);

  Stream<List<Tax>> call() {
    return _repository.watchAllTaxes();
  }
}

// =====================================================
// GET ACTIVE TAXES
// =====================================================

@lazySingleton
class GetActiveTaxes {
  final TaxesRepository _repository;

  GetActiveTaxes(this._repository);

  TaskEither<Exception, List<Tax>> call() {
    return TaskEither(
      () => _repository.getActiveTaxes(),
    );
  }
}

// =====================================================
// WATCH ACTIVE TAXES
// =====================================================

@lazySingleton
class WatchActiveTaxes {
  final TaxesRepository _repository;

  WatchActiveTaxes(this._repository);

  Stream<List<Tax>> call() {
    return _repository.watchActiveTaxes();
  }
}

// =====================================================
// GET TAX BY ID
// =====================================================

@lazySingleton
class GetTaxById {
  final TaxesRepository _repository;

  GetTaxById(this._repository);

  TaskEither<Exception, Tax?> call(int id) {
    return TaskEither(
      () => _repository.getTaxById(id),
    );
  }
}

// =====================================================
// GET TAX BY CODE
// =====================================================

@lazySingleton
class GetTaxByCode {
  final TaxesRepository _repository;

  GetTaxByCode(this._repository);

  TaskEither<Exception, Tax?> call(String code) {
    return TaskEither(
      () => _repository.getTaxByCode(code),
    );
  }
}

// =====================================================
// GET DEFAULT TAX
// =====================================================

@lazySingleton
class GetDefaultTax {
  final TaxesRepository _repository;

  GetDefaultTax(this._repository);

  TaskEither<Exception, Tax?> call() {
    return TaskEither(
      () => _repository.getDefaultTax(),
    );
  }
}

// =====================================================
// SEARCH TAXES
// =====================================================

@lazySingleton
class SearchTaxes {
  final TaxesRepository _repository;

  SearchTaxes(this._repository);

  TaskEither<Exception, List<Tax>> call(String query) {
    return TaskEither(
      () => _repository.searchTaxes(query),
    );
  }
}