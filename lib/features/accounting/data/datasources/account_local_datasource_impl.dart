import '../mappers/account_storage_mapper.dart';
import 'package:injectable/injectable.dart';

import '../models/account_model.dart';
import '../../../../core/database/daos/accounting/accounts_dao.dart';
import 'account_local_datasource.dart';

@LazySingleton(as: AccountLocalDataSource)
class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  final AccountsDao _dao;

  AccountLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertAccount(AccountModel account) {
    return _dao.insertAccount(AccountStorageMapper.write(account));
  }

  @override
  Future<bool> updateAccount(int id, AccountModel account) {
    return _dao.updateAccount(id, AccountStorageMapper.write(account));
  }

  @override
  Future<int> deleteAccount(int id) {
    return _dao.deleteAccount(id);
  }

  @override
  Future<List<AccountModel>> getAllAccounts() {
    return _dao.getAllAccounts().then(
      (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Stream<List<AccountModel>> watchAllAccounts() {
    return _dao.watchAllAccounts().map(
      (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Future<AccountModel?> getAccountById(int id) {
    return _dao
        .getAccountById(id)
        .then((rows) => rows == null ? null : AccountStorageMapper.read(rows));
  }

  @override
  Future<AccountModel?> getAccountByCode(String code) {
    return _dao
        .getAccountByCode(code)
        .then((rows) => rows == null ? null : AccountStorageMapper.read(rows));
  }

  @override
  Future<List<AccountModel>> getChildAccounts(int parentId) {
    return _dao
        .getChildAccounts(parentId)
        .then(
          (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
        );
  }

  @override
  Future<List<AccountModel>> getRootAccounts() {
    return _dao.getRootAccounts().then(
      (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Future<List<AccountModel>> getPostingAccounts() {
    return _dao.getPostingAccounts().then(
      (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
    );
  }

  @override
  Future<List<AccountModel>> searchAccounts(String query) {
    return _dao
        .searchAccounts(query)
        .then(
          (rows) => rows.map(AccountStorageMapper.read).toList(growable: false),
        );
  }

  @override
  Future<int> setAccountActive(int id, bool active) {
    return _dao.setAccountActive(id, active);
  }
}
