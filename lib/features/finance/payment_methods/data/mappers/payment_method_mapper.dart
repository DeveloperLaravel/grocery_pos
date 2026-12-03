
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/entities/payment_method.dart' show PaymentMethodType;
import '../models/payment_method_model.dart';

class PaymentMethodMapper {
  PaymentMethodMapper._();

  static PaymentMethodType typeFromString(String value) {
    switch (value) {
      case 'cash':
        return PaymentMethodType.cash;
      case 'card':
        return PaymentMethodType.card;
      case 'bank_transfer':
        return PaymentMethodType.bankTransfer;
      case 'cheque':
        return PaymentMethodType.cheque;
      case 'wallet':
        return PaymentMethodType.wallet;
      default:
        return PaymentMethodType.other;
    }
  }

  static String typeToString(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.cash:
        return 'cash';
      case PaymentMethodType.card:
        return 'card';
      case PaymentMethodType.bankTransfer:
        return 'bank_transfer';
      case PaymentMethodType.cheque:
        return 'cheque';
      case PaymentMethodType.wallet:
        return 'wallet';
      case PaymentMethodType.other:
        return 'other';
    }
  }

  static PaymentMethodModel fromDb(PaymentMethodDb db) {
    return PaymentMethodModel(
      id: db.id,
      name: db.name,
      code: db.code,
      description: db.description,
      type: db.type,
      accountName: db.accountName,
      accountNumber: db.accountNumber,
      bankName: db.bankName,
      isDefault: db.isDefault,
      isActive: db.isActive,
      sortOrder: db.sortOrder,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static PaymentMethod toEntity(PaymentMethodModel model) {
    return PaymentMethod(
      id: model.id,
      name: model.name,
      code: model.code,
      description: model.description,
      type: typeFromString(model.type),
      accountName: model.accountName,
      accountNumber: model.accountNumber,
      bankName: model.bankName,
      isDefault: model.isDefault,
      isActive: model.isActive,
      sortOrder: model.sortOrder,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  static PaymentMethodModel toModel(PaymentMethod entity) {
    return PaymentMethodModel(
      id: entity.id,
      name: entity.name,
      code: entity.code,
      description: entity.description,
      type: typeToString(entity.type),
      accountName: entity.accountName,
      accountNumber: entity.accountNumber,
      bankName: entity.bankName,
      isDefault: entity.isDefault,
      isActive: entity.isActive,
      sortOrder: entity.sortOrder,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static PaymentMethodDb toDb(PaymentMethodModel model) {
    return PaymentMethodDb(
      id: model.id,
      name: model.name,
      code: model.code,
      description: model.description,
      type: model.type,
      accountName: model.accountName,
      accountNumber: model.accountNumber,
      bankName: model.bankName,
      isDefault: model.isDefault,
      isActive: model.isActive,
      sortOrder: model.sortOrder,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}
