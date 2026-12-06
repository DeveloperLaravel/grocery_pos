
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/returns_repository.dart';

@lazySingleton
class CreateReturn {
  final ReturnsRepository repository;
  CreateReturn(this.repository);

  TaskEither<String, int> call({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType = 'partial',
    String refundStatus = 'pending',
    String? reason,
    String? notes,
    int? createdBy,
  }) {
    return repository.createReturn(
      returnNumber: returnNumber,
      saleId: saleId,
      customerId: customerId,
      returnType: returnType,
      refundStatus: refundStatus,
      reason: reason,
      notes: notes,
      createdBy: createdBy,
    );
  }
}

@lazySingleton
class DeleteDraftReturn {
  final ReturnsRepository repository;
  DeleteDraftReturn(this.repository);

  TaskEither<String, int> call(int returnId) {
    return repository.deleteDraftReturn(returnId);
  }
}

@lazySingleton
class UpdateReturnNotes {
  final ReturnsRepository repository;
  UpdateReturnNotes(this.repository);

  TaskEither<String, bool> call({
    required int returnId,
    String? reason,
    String? notes,
  }) {
    return repository.updateReturnNotes(
      returnId: returnId,
      reason: reason,
      notes: notes,
    );
  }
}
