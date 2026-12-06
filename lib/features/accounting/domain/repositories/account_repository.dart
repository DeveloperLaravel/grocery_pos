
import 'package:fpdart/fpdart.dart';

import '../entities/account.dart';

abstract class AccountRepository {
  // CRUD
  TaskEither<String, int> insertAccount(Account account);

  TaskEither<String, bool> updateAccount(
    int id,
    Account account,
  );

  TaskEither<String, int> deleteAccount(int id);

  // Queries
  TaskEither<String, List<Account>> getAllAccounts();

  Stream<Either<String, List<Account>>> watchAllAccounts();

  TaskEither<String, Account?> getAccountById(int id);

  TaskEither<String, Account?> getAccountByCode(String code);

  TaskEither<String, List<Account>> getChildAccounts(
    int parentId,
  );

  TaskEither<String, List<Account>> getRootAccounts();

  TaskEither<String, List<Account>> getPostingAccounts();

  TaskEither<String, List<Account>> searchAccounts(
    String query,
  );

  // Status
  TaskEither<String, int> setAccountActive(
    int id,
    bool active,
  );
}
