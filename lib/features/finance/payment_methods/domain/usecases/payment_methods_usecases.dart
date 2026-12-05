
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/payment_method.dart';
import '../repositories/payment_method_repository.dart';

// =====================================================
// CREATE
// =====================================================

@lazySingleton
class CreatePaymentMethod {
  final PaymentMethodsRepository _repository;

  CreatePaymentMethod(this._repository);

  Future<Either<String, int>> call(PaymentMethod method) {
    return _repository.createPaymentMethod(method);
  }
}

// =====================================================
// UPDATE
// =====================================================

@lazySingleton
class UpdatePaymentMethod {
  final PaymentMethodsRepository _repository;

  UpdatePaymentMethod(this._repository);

  Future<Either<String, bool>> call(PaymentMethod method) {
    return _repository.updatePaymentMethod(method);
  }
}

// =====================================================
// GET ALL
// =====================================================

@lazySingleton
class GetAllPaymentMethods {
  final PaymentMethodsRepository _repository;

  GetAllPaymentMethods(this._repository);

  Future<Either<String, List<PaymentMethod>>> call() {
    return _repository.getAllPaymentMethods();
  }
}

// =====================================================
// GET BY ID
// =====================================================

@lazySingleton
class GetPaymentMethodById {
  final PaymentMethodsRepository _repository;

  GetPaymentMethodById(this._repository);

  Future<Either<String, PaymentMethod?>> call(int id) {
    return _repository.getPaymentMethodById(id);
  }
}

// =====================================================
// GET DEFAULT
// =====================================================

@lazySingleton
class GetDefaultPaymentMethod {
  final PaymentMethodsRepository _repository;

  GetDefaultPaymentMethod(this._repository);

  Future<Either<String, PaymentMethod?>> call() {
    return _repository.getDefaultPaymentMethod();
  }
}

// =====================================================
// WATCH ALL
// =====================================================

@lazySingleton
class WatchAllPaymentMethods {
  final PaymentMethodsRepository _repository;

  WatchAllPaymentMethods(this._repository);

  Stream<Either<String, List<PaymentMethod>>> call() {
    return _repository.watchAllPaymentMethods();
  }
}

// =====================================================
// WATCH ACTIVE
// =====================================================

@lazySingleton
class WatchActivePaymentMethods {
  final PaymentMethodsRepository _repository;

  WatchActivePaymentMethods(this._repository);

  Stream<Either<String, List<PaymentMethod>>> call() {
    return _repository.watchActivePaymentMethods();
  }
}

// =====================================================
// SEARCH
// =====================================================

@lazySingleton
class SearchPaymentMethods {
  final PaymentMethodsRepository _repository;

  SearchPaymentMethods(this._repository);

  Future<Either<String, List<PaymentMethod>>> call(String query) {
    return _repository.searchPaymentMethods(query);
  }
}

// =====================================================
// SET DEFAULT
// =====================================================

@lazySingleton
class SetDefaultPaymentMethod {
  final PaymentMethodsRepository _repository;

  SetDefaultPaymentMethod(this._repository);

  Future<Either<String, Unit>> call(int id) {
    return _repository.setDefaultPaymentMethod(id);
  }
}

// =====================================================
// ACTIVATE
// =====================================================

@lazySingleton
class ActivatePaymentMethod {
  final PaymentMethodsRepository _repository;

  ActivatePaymentMethod(this._repository);

  Future<Either<String, Unit>> call(int id) {
    return _repository.activatePaymentMethod(id);
  }
}

// =====================================================
// DEACTIVATE
// =====================================================

@lazySingleton
class DeactivatePaymentMethod {
  final PaymentMethodsRepository _repository;

  DeactivatePaymentMethod(this._repository);

  Future<Either<String, Unit>> call(int id) {
    return _repository.deactivatePaymentMethod(id);
  }
}

// =====================================================
// DELETE
// =====================================================

@lazySingleton
class DeletePaymentMethod {
  final PaymentMethodsRepository _repository;

  DeletePaymentMethod(this._repository);

  Future<Either<String, Unit>> call(int id) {
    return _repository.deletePaymentMethod(id);
  }
}

// =====================================================
// CHECK CODE EXISTS
// =====================================================

@lazySingleton
class IsPaymentMethodCodeExists {
  final PaymentMethodsRepository _repository;

  IsPaymentMethodCodeExists(this._repository);

  Future<Either<String, bool>> call(
    String code, {
    int? excludeId,
  }) {
    return _repository.isCodeExists(
      code,
      excludeId: excludeId,
    );
  }
}

// =====================================================
// COUNT
// =====================================================

@lazySingleton
class CountPaymentMethods {
  final PaymentMethodsRepository _repository;

  CountPaymentMethods(this._repository);

  Future<Either<String, int>> call() {
    return _repository.countPaymentMethods();
  }
}