import '../../../../core/utils/return_plan.dart';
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
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  }) {
    return repository.recordRefund(
      returnId: returnId,
      amount: amount,
      operationKey: operationKey,
      method: method,
      shiftId: shiftId,
      expectedRefundedMillimes: expectedRefundedMillimes,
    );
  }
}

@lazySingleton
class DraftInvoiceReturn {
  final ReturnsRepository repository;
  DraftInvoiceReturn(this.repository);

  TaskEither<String, int> call(
    String invoice,
    String number,
    String disposition,
  ) => repository.draftFromInvoice(invoice.trim(), number.trim(), disposition);

  TaskEither<String, List<InvoiceOption>> recent() =>
      repository.recentInvoices();
  TaskEither<String, ReturnPlan> preview(String invoice) =>
      repository.previewInvoice(invoice.trim());
  TaskEither<String, int> save(
    ReturnPlan plan,
    Map<int, ReturnChoice> choices,
    String reason,
  ) {
    final amounts = plan.summary(choices);
    return repository.saveSelection(
      plan.invoice,
      choices,
      reason,
      amounts.total,
      amounts.offset,
    );
  }
}
