import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/account.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_local_datasource.dart';
import '../mappers/account_mapper.dart';

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  final AccountLocalDataSource _local;

  AccountRepositoryImpl(this._local);

  @override
  TaskEither<String, int> insertAccount(Account account) {
    return TaskEither.tryCatch(
      () => _local.insertAccount(
        AccountMapper.toCompanion(account),
      ),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, bool> updateAccount(
    int id,
    Account account,
  ) {
    return TaskEither.tryCatch(
      () => _local.updateAccount(
        id,
        AccountMapper.toCompanion(account),
      ),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> deleteAccount(int id) {
    return TaskEither.tryCatch(
      () => _local.deleteAccount(id),
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<Account>> getAllAccounts() {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAllAccounts();
        return result.map(AccountMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  Stream<Either<String, List<Account>>> watchAllAccounts() {
    return _local.watchAllAccounts().transform(
          StreamTransformer.fromHandlers(
            handleData: (data, sink) {
              sink.add(
                Either.right(
                  data.map(AccountMapper.fromDb).toList(),
                ),
              );
            },
            handleError: (error, stackTrace, sink) {
              sink.add(Either.left(error.toString()));
            },
          ),
        );
  }

  @override
  TaskEither<String, Account?> getAccountById(int id) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAccountById(id);
        return result == null ? null : AccountMapper.fromDb(result);
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, Account?> getAccountByCode(String code) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getAccountByCode(code);
        return result == null ? null : AccountMapper.fromDb(result);
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<Account>> getChildAccounts(
    int parentId,
  ) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getChildAccounts(parentId);
        return result.map(AccountMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<Account>> getRootAccounts() {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getRootAccounts();
        return result.map(AccountMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<Account>> getPostingAccounts() {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.getPostingAccounts();
        return result.map(AccountMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, List<Account>> searchAccounts(String query) {
    return TaskEither.tryCatch(
      () async {
        final result = await _local.searchAccounts(query);
        return result.map(AccountMapper.fromDb).toList();
      },
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> setAccountActive(
    int id,
    bool active,
  ) {
    return TaskEither.tryCatch(
      () => _local.setAccountActive(id, active),
      (error, stackTrace) => error.toString(),
    );
  }
}
