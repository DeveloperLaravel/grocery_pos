
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/returns_repository.dart';

@lazySingleton
class RecalculateReturn {
  final ReturnsRepository repository;
  RecalculateReturn(this.repository);

  TaskEither<String, Unit> call(int returnId) {
    return repository.recalculateReturn(returnId);
  }
}

@lazySingleton
class ConfirmReturn {
  final ReturnsRepository repository;
  ConfirmReturn(this.repository);

  TaskEither<String, Unit> call({
    required int returnId,
    required int confirmedBy,
  }) {
    return repository.confirmReturn(
      returnId: returnId,
      confirmedBy: confirmedBy,
    );
  }
}

@lazySingleton
class CancelReturn {
  final ReturnsRepository repository;
  CancelReturn(this.repository);

  TaskEither<String, Unit> call({
    required int returnId,
    required int cancelledBy,
  }) {
    return repository.cancelReturn(
      returnId: returnId,
      cancelledBy: cancelledBy,
    );
  }
}

@lazySingleton
class RecordRefund {
  final ReturnsRepository repository;
  RecordRefund(this.repository);

  TaskEither<String, Unit> call({
    required int returnId,
    required double amount,
  }) {
    return repository.recordRefund(
      returnId: returnId,
      amount: amount,
    );
  }
}
