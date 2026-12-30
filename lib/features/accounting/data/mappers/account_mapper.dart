import '../../domain/entities/account.dart';
import '../models/account_model.dart';

abstract final class AccountMapper {
  static AccountModel toModel(Account entity) => AccountModel(
    id: entity.id,
    code: entity.code,
    name: entity.name,
    nameEn: entity.nameEn,
    description: entity.description,
    accountType: entity.accountType,
    normalBalance: entity.normalBalance,
    parentId: entity.parentId,
    level: entity.level,
    isGroup: entity.isGroup,
    allowPosting: entity.allowPosting,
    isActive: entity.isActive,
    createdAt: entity.createdAt,
    updatedAt: entity.updatedAt,
  );
  static Account toEntity(AccountModel model) => Account(
    id: model.id,
    code: model.code,
    name: model.name,
    nameEn: model.nameEn,
    description: model.description,
    accountType: model.accountType,
    normalBalance: model.normalBalance,
    parentId: model.parentId,
    level: model.level,
    isGroup: model.isGroup,
    allowPosting: model.allowPosting,
    isActive: model.isActive,
    createdAt: model.createdAt,
    updatedAt: model.updatedAt,
  );
}
