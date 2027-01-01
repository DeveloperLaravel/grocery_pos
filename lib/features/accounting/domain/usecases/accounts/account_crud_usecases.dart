import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/account.dart';
import '../../repositories/account_repository.dart';

String? validateLedgerAccount(Account account, {int? editingId}) {
  if (account.name.trim().isEmpty || account.code.trim().isEmpty) {
    return 'أدخل اسم الحساب ورمزه';
  }
  if (editingId != null && (editingId <= 0 || editingId == account.parentId)) {
    return 'راجع الحساب الأب';
  }
  if (account.level < 1 || (account.parentId != null && account.parentId! <= 0)) {
    return 'راجع مستوى الحساب والحساب الأب';
  }
  if (!const {
        'asset',
        'liability',
        'equity',
        'revenue',
        'expense',
      }.contains(account.accountType) ||
      !(account.isDebitAccount || account.isCreditAccount)) {
    return 'راجع نوع الحساب وطبيعة الرصيد';
  }
  return null;
}

@lazySingleton
class InsertAccount {
  final AccountRepository _repository;

  InsertAccount(this._repository);

  TaskEither<String, int> call(Account account) {
    final issue = validateLedgerAccount(account);
    if (issue != null) return TaskEither<String, int>.left(issue);
    return _repository.insertAccount(account);
  }
}

@lazySingleton
class UpdateAccount {
  final AccountRepository _repository;

  UpdateAccount(this._repository);

  TaskEither<String, bool> call({required int id, required Account account}) {
    final issue = validateLedgerAccount(account, editingId: id);
    if (issue != null) return TaskEither<String, bool>.left(issue);
    return _repository.updateAccount(id, account);
  }
}

@lazySingleton
class DeleteAccount {
  final AccountRepository _repository;

  DeleteAccount(this._repository);

  TaskEither<String, int> call(int id) {
    return _repository.deleteAccount(id);
  }
}

@lazySingleton
class SetAccountActive {
  final AccountRepository _repository;

  SetAccountActive(this._repository);

  TaskEither<String, int> call({required int id, required bool active}) {
    return _repository.setAccountActive(id, active);
  }
}
