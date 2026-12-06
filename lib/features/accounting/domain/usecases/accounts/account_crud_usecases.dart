
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/account.dart';
import '../../repositories/account_repository.dart';

@lazySingleton
class InsertAccount {
  final AccountRepository _repository;

  InsertAccount(this._repository);

  TaskEither<String, int> call(Account account) {
    return _repository.insertAccount(account);
  }
}

@lazySingleton
class UpdateAccount {
  final AccountRepository _repository;

  UpdateAccount(this._repository);

  TaskEither<String, bool> call({
    required int id,
    required Account account,
  }) {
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

  TaskEither<String, int> call({
    required int id,
    required bool active,
  }) {
    return _repository.setAccountActive(id, active);
  }
}
