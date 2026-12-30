import 'tax_rules.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/tax.dart';
import '../repositories/taxes_repository.dart';

// =====================================================
// CREATE TAX
// =====================================================

@lazySingleton
class CreateTax {
  final TaxesRepository _repository;

  CreateTax(this._repository);

  TaskEither<Exception, int> call(Tax tax) {
    final error =
        TaxRules.nameError(tax.name) ??
        TaxRules.rateError(tax.rate.toString(), tax.taxType);
    if (error != null) {
      return TaskEither(() async => left(Exception(error)));
    }
    return TaskEither(() => _repository.createTax(tax));
  }
}

// =====================================================
// UPDATE TAX
// =====================================================

@lazySingleton
class UpdateTax {
  final TaxesRepository _repository;

  UpdateTax(this._repository);

  TaskEither<Exception, bool> call({required int id, required Tax tax}) {
    final error =
        TaxRules.nameError(tax.name) ??
        TaxRules.rateError(tax.rate.toString(), tax.taxType);
    if (error != null) {
      return TaskEither(() async => left(Exception(error)));
    }
    return TaskEither(() => _repository.updateTax(id, tax));
  }
}

// =====================================================
// SET TAX ACTIVE
// =====================================================

@lazySingleton
class SetTaxActive {
  final TaxesRepository _repository;

  SetTaxActive(this._repository);

  TaskEither<Exception, bool> call({required int id, required bool active}) {
    return TaskEither(() => _repository.setTaxActive(id, active));
  }
}

// =====================================================
// DELETE TAX
// =====================================================

@lazySingleton
class DeleteTax {
  final TaxesRepository _repository;

  DeleteTax(this._repository);

  TaskEither<Exception, int> call(int id) {
    return TaskEither(() => _repository.deleteTax(id));
  }
}
