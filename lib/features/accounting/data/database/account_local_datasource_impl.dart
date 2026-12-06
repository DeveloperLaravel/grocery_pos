
import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/accounting/accounts_dao.dart';
import 'account_local_datasource.dart';

@LazySingleton(as: AccountLocalDataSource)
class AccountLocalDataSourceImpl
    implements AccountLocalDataSource {
  final AccountsDao _dao;

  AccountLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertAccount(AccountsCompanion account) {
    return _dao.insertAccount(account);
  }

  @override
  Future<bool> updateAccount(
    int id,
    AccountsCompanion account,
  ) {
    return _dao.updateAccount(id, account);
  }

  @override
  Future<int> deleteAccount(int id) {
    return _dao.deleteAccount(id);
  }

  @override
  Future<List<AccountDb>> getAllAccounts() {
    return _dao.getAllAccounts();
  }

  @override
  Stream<List<AccountDb>> watchAllAccounts() {
    return _dao.watchAllAccounts();
  }

  @override
  Future<AccountDb?> getAccountById(int id) {
    return _dao.getAccountById(id);
  }

  @override
  Future<AccountDb?> getAccountByCode(String code) {
    return _dao.getAccountByCode(code);
  }

  @override
  Future<List<AccountDb>> getChildAccounts(int parentId) {
    return _dao.getChildAccounts(parentId);
  }

  @override
  Future<List<AccountDb>> getRootAccounts() {
    return _dao.getRootAccounts();
  }

  @override
  Future<List<AccountDb>> getPostingAccounts() {
    return _dao.getPostingAccounts();
  }

  @override
  Future<List<AccountDb>> searchAccounts(String query) {
    return _dao.searchAccounts(query);
  }

  @override
  Future<int> setAccountActive(int id, bool active) {
    return _dao.setAccountActive(id, active);
  }
}
