
import '../../../../core/database/app_database.dart';

abstract class AccountLocalDataSource {
  Future<int> insertAccount(AccountsCompanion account);

  Future<bool> updateAccount(
    int id,
    AccountsCompanion account,
  );

  Future<int> deleteAccount(int id);

  Future<List<AccountDb>> getAllAccounts();

  Stream<List<AccountDb>> watchAllAccounts();

  Future<AccountDb?> getAccountById(int id);

  Future<AccountDb?> getAccountByCode(String code);

  Future<List<AccountDb>> getChildAccounts(int parentId);

  Future<List<AccountDb>> getRootAccounts();

  Future<List<AccountDb>> getPostingAccounts();

  Future<List<AccountDb>> searchAccounts(String query);

  Future<int> setAccountActive(int id, bool active);
}
