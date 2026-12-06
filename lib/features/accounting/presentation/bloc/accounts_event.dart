
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/account.dart';


part 'accounts_event.freezed.dart';

@freezed
sealed class AccountsEvent with _$AccountsEvent {
  const factory AccountsEvent.load() = AccountsLoadRequested;

  const factory AccountsEvent.watch() = AccountsWatchRequested;

  const factory AccountsEvent.getById(int id) = AccountGetByIdRequested;

  const factory AccountsEvent.getByCode(String code) =
      AccountGetByCodeRequested;

  const factory AccountsEvent.getChildren(int parentId) =
      AccountGetChildrenRequested;

  const factory AccountsEvent.getRoots() =
      AccountGetRootsRequested;

  const factory AccountsEvent.getPosting() =
      AccountGetPostingRequested;

  const factory AccountsEvent.search(String query) =
      AccountsSearchRequested;

  const factory AccountsEvent.insert(Account account) =
      AccountInsertRequested;

  const factory AccountsEvent.update({
    required int id,
    required Account account,
  }) = AccountUpdateRequested;

  const factory AccountsEvent.delete(int id) =
      AccountDeleteRequested;

      const factory AccountsEvent.watchData(
  List<Account> accounts,
) = AccountsWatchDataReceived;

const factory AccountsEvent.watchError(
  String message,
) = AccountsWatchErrorReceived;

  const factory AccountsEvent.setActive({
    required int id,
    required bool active,
  }) = AccountSetActiveRequested;
}
