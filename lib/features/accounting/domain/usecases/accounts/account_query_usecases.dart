
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../entities/account.dart';
import '../../repositories/account_repository.dart';

@lazySingleton
class GetAllAccounts {
  final AccountRepository _repository;

  GetAllAccounts(this._repository);

  TaskEither<String, List<Account>> call() {
    return _repository.getAllAccounts();
  }
}

@lazySingleton
class WatchAllAccounts {
  final AccountRepository _repository;

  WatchAllAccounts(this._repository);

  Stream<Either<String, List<Account>>> call() {
    return _repository.watchAllAccounts();
  }
}

@lazySingleton
class GetAccountById {
  final AccountRepository _repository;

  GetAccountById(this._repository);

  TaskEither<String, Account?> call(int id) {
    return _repository.getAccountById(id);
  }
}

@lazySingleton
class GetAccountByCode {
  final AccountRepository _repository;

  GetAccountByCode(this._repository);

  TaskEither<String, Account?> call(String code) {
    return _repository.getAccountByCode(code);
  }
}

@lazySingleton
class GetChildAccounts {
  final AccountRepository _repository;

  GetChildAccounts(this._repository);

  TaskEither<String, List<Account>> call(int parentId) {
    return _repository.getChildAccounts(parentId);
  }
}

@lazySingleton
class GetRootAccounts {
  final AccountRepository _repository;

  GetRootAccounts(this._repository);

  TaskEither<String, List<Account>> call() {
    return _repository.getRootAccounts();
  }
}

@lazySingleton
class GetPostingAccounts {
  final AccountRepository _repository;

  GetPostingAccounts(this._repository);

  TaskEither<String, List<Account>> call() {
    return _repository.getPostingAccounts();
  }
}

@lazySingleton
class SearchAccounts {
  final AccountRepository _repository;

  SearchAccounts(this._repository);

  TaskEither<String, List<Account>> call(String query) {
    return _repository.searchAccounts(query);
  }
}
