
import '../../domain/entities/purchase_payment.dart';

class PurchasePaymentModel {
  final int id;
  final int purchaseOrderId;
  final String paymentNumber;
  final double amount;
  final DateTime paymentDate;
  final String paymentMethod;
  final String? referenceNumber;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PurchasePaymentModel({
    required this.id,
    required this.purchaseOrderId,
    required this.paymentNumber,
    required this.amount,
    required this.paymentDate,
    required this.paymentMethod,
    this.referenceNumber,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PurchasePaymentModel.fromEntity(
    PurchasePayment entity,
  ) {
    return PurchasePaymentModel(
      id: entity.id,
      purchaseOrderId: entity.purchaseOrderId,
      paymentNumber: entity.paymentNumber,
      amount: entity.amount,
      paymentDate: entity.paymentDate,
      paymentMethod: entity.paymentMethod,
      referenceNumber: entity.referenceNumber,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  PurchasePayment toEntity() {
    return PurchasePayment(
      id: id,
      purchaseOrderId: purchaseOrderId,
      paymentNumber: paymentNumber,
      amount: amount,
      paymentDate: paymentDate,
      paymentMethod: paymentMethod,
      referenceNumber: referenceNumber,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
