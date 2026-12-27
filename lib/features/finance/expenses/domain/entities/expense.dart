class Expense {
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

  const Expense({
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

  Expense copyWith({
    int? expenseCategoryId,
    int? paymentMethodId,
    String? title,
    double? amount,
    double? totalAmount,
    int? updatedBy,
    DateTime? updatedAt,
    DateTime? paidAt,
    String? status,
    int? cancelledBy,
    DateTime? cancelledAt,
    String? cancellationReason,
  }) {
    return Expense(
      id: id,
      expenseCategoryId: expenseCategoryId ?? this.expenseCategoryId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      expenseNumber: expenseNumber,
      title: title ?? this.title,
      description: description,
      amount: amount ?? this.amount,
      taxAmount: taxAmount,
      discountAmount: discountAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      expenseDate: expenseDate,
      paidAt: paidAt ?? this.paidAt,
      referenceNumber: referenceNumber,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
      attachmentPath: attachmentPath,
      notes: notes,
      createdBy: createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      cancelledBy: cancelledBy ?? this.cancelledBy,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
