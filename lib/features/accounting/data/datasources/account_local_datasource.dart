import '../models/account_model.dart';

abstract class AccountLocalDataSource {
  Future<int> insertAccount(AccountModel account);

  Future<bool> updateAccount(int id, AccountModel account);

  Future<int> deleteAccount(int id);

  Future<List<AccountModel>> getAllAccounts();

  Stream<List<AccountModel>> watchAllAccounts();

  Future<AccountModel?> getAccountById(int id);

  Future<AccountModel?> getAccountByCode(String code);

  Future<List<AccountModel>> getChildAccounts(int parentId);

  Future<List<AccountModel>> getRootAccounts();

  Future<List<AccountModel>> getPostingAccounts();

  Future<List<AccountModel>> searchAccounts(String query);

  Future<int> setAccountActive(int id, bool active);
}
