
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/expense.dart';
import '../models/expense_model.dart';

class ExpenseMapper {
  // =====================================================
  // DATABASE TO MODEL
  // =====================================================

  static ExpenseModel fromDb(ExpenseDb db) {
    return ExpenseModel(
      id: db.id,
      expenseCategoryId: db.expenseCategoryId,
      paymentMethodId: db.paymentMethodId,
      expenseNumber: db.expenseNumber,
      title: db.title,
      description: db.description,
      amount: db.amount,
      taxAmount: db.taxAmount,
      discountAmount: db.discountAmount,
      totalAmount: db.totalAmount,
      status: db.status,
      expenseDate: db.expenseDate,
      paidAt: db.paidAt,
      referenceNumber: db.referenceNumber,
      recipientName: db.recipientName,
      recipientPhone: db.recipientPhone,
      attachmentPath: db.attachmentPath,
      notes: db.notes,
      createdBy: db.createdBy,
      updatedBy: db.updatedBy,
      cancelledBy: db.cancelledBy,
      cancelledAt: db.cancelledAt,
      cancellationReason: db.cancellationReason,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // =====================================================
  // MODEL TO DOMAIN
  // =====================================================

  static Expense toEntity(ExpenseModel model) {
    return Expense(
      id: model.id,
      expenseCategoryId: model.expenseCategoryId,
      paymentMethodId: model.paymentMethodId,
      expenseNumber: model.expenseNumber,
      title: model.title,
      description: model.description,
      amount: model.amount,
      taxAmount: model.taxAmount,
      discountAmount: model.discountAmount,
      totalAmount: model.totalAmount,
      status: model.status,
      expenseDate: model.expenseDate,
      paidAt: model.paidAt,
      referenceNumber: model.referenceNumber,
      recipientName: model.recipientName,
      recipientPhone: model.recipientPhone,
      attachmentPath: model.attachmentPath,
      notes: model.notes,
      createdBy: model.createdBy,
      updatedBy: model.updatedBy,
      cancelledBy: model.cancelledBy,
      cancelledAt: model.cancelledAt,
      cancellationReason: model.cancellationReason,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // =====================================================
  // DOMAIN TO MODEL
  // =====================================================

  static ExpenseModel fromEntity(Expense entity) {
    return ExpenseModel(
      id: entity.id,
      expenseCategoryId: entity.expenseCategoryId,
      paymentMethodId: entity.paymentMethodId,
      expenseNumber: entity.expenseNumber,
      title: entity.title,
      description: entity.description,
      amount: entity.amount,
      taxAmount: entity.taxAmount,
      discountAmount: entity.discountAmount,
      totalAmount: entity.totalAmount,
      status: entity.status,
      expenseDate: entity.expenseDate,
      paidAt: entity.paidAt,
      referenceNumber: entity.referenceNumber,
      recipientName: entity.recipientName,
      recipientPhone: entity.recipientPhone,
      attachmentPath: entity.attachmentPath,
      notes: entity.notes,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      cancelledBy: entity.cancelledBy,
      cancelledAt: entity.cancelledAt,
      cancellationReason: entity.cancellationReason,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // =====================================================
  // MODEL TO COMPANION
  // =====================================================

  static ExpensesCompanion toCompanion(
    ExpenseModel model, {
    bool forUpdate = false,
  }) {
    return ExpensesCompanion(
      id: model.id == null
          ? const Value.absent()
          : Value(model.id!),

      expenseCategoryId: Value(model.expenseCategoryId),
      paymentMethodId: Value(model.paymentMethodId),

      expenseNumber: Value(model.expenseNumber),
      title: Value(model.title),
      description: Value(model.description),

      amount: Value(model.amount),
      taxAmount: Value(model.taxAmount),
      discountAmount: Value(model.discountAmount),
      totalAmount: Value(model.totalAmount),

      status: Value(model.status),
      expenseDate: Value(model.expenseDate),
      paidAt: Value(model.paidAt),

      referenceNumber: Value(model.referenceNumber),
      recipientName: Value(model.recipientName),
      recipientPhone: Value(model.recipientPhone),
      attachmentPath: Value(model.attachmentPath),
      notes: Value(model.notes),

      createdBy: Value(model.createdBy),
      updatedBy: Value(model.updatedBy),
      cancelledBy: Value(model.cancelledBy),

      cancelledAt: Value(model.cancelledAt),
      cancellationReason: Value(model.cancellationReason),
      createdAt: model.createdAt == null
          ? const Value.absent()
          : Value(model.createdAt!),
      updatedAt: forUpdate
          ? Value(DateTime.now())
          : Value(model.updatedAt),
    );
  }
}