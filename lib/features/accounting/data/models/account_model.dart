final class AccountModel {
  final int id;
  final String code;
  final String name;
  final String? nameEn;
  final String? description;
  final String accountType;
  final String normalBalance;
  final int? parentId;
  final int level;
  final bool isGroup;
  final bool allowPosting;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const AccountModel({
    required this.id,
    required this.code,
    required this.name,
    required this.nameEn,
    required this.description,
    required this.accountType,
    required this.normalBalance,
    required this.parentId,
    required this.level,
    required this.isGroup,
    required this.allowPosting,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}
