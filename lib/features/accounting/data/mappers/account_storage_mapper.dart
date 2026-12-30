import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../models/account_model.dart';

abstract final class AccountStorageMapper {
  static AccountModel read(AccountDb row) => AccountModel(
    id: row.id,
    code: row.code,
    name: row.name,
    nameEn: row.nameEn,
    description: row.description,
    accountType: row.accountType,
    normalBalance: row.normalBalance,
    parentId: row.parentId,
    level: row.level,
    isGroup: row.isGroup,
    allowPosting: row.allowPosting,
    isActive: row.isActive,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
  static AccountsCompanion write(AccountModel model) {
    return AccountsCompanion(
      code: Value(model.code),
      name: Value(model.name),
      nameEn: Value(model.nameEn),
      description: Value(model.description),
      accountType: Value(model.accountType),
      normalBalance: Value(model.normalBalance),
      parentId: Value(model.parentId),
      level: Value(model.level),
      isGroup: Value(model.isGroup),
      allowPosting: Value(model.allowPosting),
      isActive: Value(model.isActive),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }
}
