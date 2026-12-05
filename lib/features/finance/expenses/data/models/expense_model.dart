class ExpenseModel {
  final int? id;
  final int expenseCategoryId;
  final int paymentMethodId;
  final String expenseNumber;
  final String title;
  final String? description;
  final double amount;
  final double taxAmount;
  final double discountAmount;
  final double totalAmount;
  final String status;
  final DateTime expenseDate;
  final DateTime? paidAt;
  final String? referenceNumber;
  final String? recipientName;
  final String? recipientPhone;
  final String? attachmentPath;
  final String? notes;
  final int? createdBy;
  final int? updatedBy;
  final int? cancelledBy;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ExpenseModel({
    this.id,
    required this.expenseCategoryId,
    required this.paymentMethodId,
    required this.expenseNumber,
    required this.title,
    this.description,
    required this.amount,
    this.taxAmount = 0.0,
    this.discountAmount = 0.0,
    required this.totalAmount,
    this.status = 'paid',
    required this.expenseDate,
    this.paidAt,
    this.referenceNumber,
    this.recipientName,
    this.recipientPhone,
    this.attachmentPath,
    this.notes,
    this.createdBy,
    this.updatedBy,
    this.cancelledBy,
    this.cancelledAt,
    this.cancellationReason,
    this.createdAt,
    this.updatedAt,
  });
}
