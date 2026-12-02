
class CashMovement {
  final int id;
  final int shiftId;
  final int registerId;
  final String movementNumber;
  final String movementType;
  final double amount;
  final String reason;
  final String? description;
  final String? referenceType;
  final int? referenceId;
  final String paymentMethod;
  final int? createdBy;
  final DateTime movementDate;
  final String status;
  final int? cancelledBy;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const CashMovement({
    required this.id,
    required this.shiftId,
    required this.registerId,
    required this.movementNumber,
    required this.movementType,
    required this.amount,
    required this.reason,
    this.description,
    this.referenceType,
    this.referenceId,
    required this.paymentMethod,
    this.createdBy,
    required this.movementDate,
    required this.status,
    this.cancelledBy,
    this.cancelledAt,
    this.cancellationReason,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isCompleted => status == 'completed';

  bool get isCancelled => status == 'cancelled';

  bool get isCashIn {
    return {
      'cash_in',
      'sale',
      'customer_payment',
    }.contains(movementType);
  }

  bool get isCashOut {
    return {
      'cash_out',
      'expense',
      'refund',
    }.contains(movementType);
  }

  double get signedAmount {
    if (isCashIn) return amount;
    if (isCashOut) return -amount;
    return 0;
  }
}