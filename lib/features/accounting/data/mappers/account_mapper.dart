
import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/account.dart';

class AccountMapper {
  static Account fromDb(AccountDb db) {
    return Account(
      id: db.id,
      code: db.code,
      name: db.name,
      nameEn: db.nameEn,
      description: db.description,
      accountType: db.accountType,
      normalBalance: db.normalBalance,
      parentId: db.parentId,
      level: db.level,
      isGroup: db.isGroup,
      allowPosting: db.allowPosting,
      isActive: db.isActive,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static AccountsCompanion toCompanion(Account entity) {
    return AccountsCompanion(
      code: Value(entity.code),
      name: Value(entity.name),
      nameEn: Value(entity.nameEn),
      description: Value(entity.description),
      accountType: Value(entity.accountType),
      normalBalance: Value(entity.normalBalance),
      parentId: Value(entity.parentId),
      level: Value(entity.level),
      isGroup: Value(entity.isGroup),
      allowPosting: Value(entity.allowPosting),
      isActive: Value(entity.isActive),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}
