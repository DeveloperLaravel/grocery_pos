
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/account.dart';


part 'accounts_state.freezed.dart';

@freezed
sealed class AccountsState with _$AccountsState {
  const factory AccountsState.initial() = AccountsInitial;

  const factory AccountsState.loading() = AccountsLoading;

  const factory AccountsState.loaded(
    List<Account> accounts,
  ) = AccountsLoaded;

  const factory AccountsState.accountLoaded(
    Account? account,
  ) = AccountDetailsLoaded;

  const factory AccountsState.success({
    required String message,
  }) = AccountsSuccess;

  const factory AccountsState.error(
    String message,
  ) = AccountsError;
}
