
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account.freezed.dart';

@freezed
abstract class Account with _$Account {
  const factory Account({
    required int id,
    required String code,
    required String name,
    String? nameEn,
    String? description,
    required String accountType,
    required String normalBalance,
    int? parentId,
    required int level,
    required bool isGroup,
    required bool allowPosting,
    required bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Account;

  const Account._();

  bool get isRoot => parentId == null;

  bool get isPostingAccount =>
      !isGroup && allowPosting && isActive;

  bool get isDebitAccount => normalBalance == 'debit';

  bool get isCreditAccount => normalBalance == 'credit';
}
