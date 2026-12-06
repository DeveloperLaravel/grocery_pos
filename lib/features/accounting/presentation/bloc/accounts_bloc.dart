
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';


import '../../domain/entities/account.dart';
import '../../domain/usecases/accounts/account_crud_usecases.dart';
import '../../domain/usecases/accounts/account_query_usecases.dart';
import 'accounts_event.dart';
import 'accounts_state.dart';

@lazySingleton
class AccountsBloc extends Bloc<AccountsEvent, AccountsState> {
  final GetAllAccounts _getAllAccounts;
  final WatchAllAccounts _watchAllAccounts;
  final GetAccountById _getAccountById;
  final GetAccountByCode _getAccountByCode;
  final GetChildAccounts _getChildAccounts;
  final GetRootAccounts _getRootAccounts;
  final GetPostingAccounts _getPostingAccounts;
  final SearchAccounts _searchAccounts;

  final InsertAccount _insertAccount;
  final UpdateAccount _updateAccount;
  final DeleteAccount _deleteAccount;
  final SetAccountActive _setAccountActive;

  StreamSubscription<Either<String, List<Account>>>? _subscription;

  AccountsBloc(
    this._getAllAccounts,
    this._watchAllAccounts,
    this._getAccountById,
    this._getAccountByCode,
    this._getChildAccounts,
    this._getRootAccounts,
    this._getPostingAccounts,
    this._searchAccounts,
    this._insertAccount,
    this._updateAccount,
    this._deleteAccount,
    this._setAccountActive,
  ) : super(const AccountsState.initial()) {
    on<AccountsLoadRequested>(_onLoad);
    on<AccountsWatchRequested>(_onWatch);
    on<AccountGetByIdRequested>(_onGetById);
    on<AccountGetByCodeRequested>(_onGetByCode);
    on<AccountGetChildrenRequested>(_onGetChildren);
    on<AccountGetRootsRequested>(_onGetRoots);
    on<AccountGetPostingRequested>(_onGetPosting);
    on<AccountsSearchRequested>(_onSearch);
    on<AccountInsertRequested>(_onInsert);
    on<AccountUpdateRequested>(_onUpdate);
    on<AccountDeleteRequested>(_onDelete);
    on<AccountSetActiveRequested>(_onSetActive);
    on<AccountsWatchDataReceived>((event, emit) {
  emit(AccountsState.loaded(event.accounts));
});

on<AccountsWatchErrorReceived>((event, emit) {
  emit(AccountsState.error(event.message));
});
  }

  Future<void> _onLoad(
    AccountsLoadRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getAllAccounts().run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  Future<void> _onWatch(
    AccountsWatchRequested  event,
    Emitter<AccountsState> emit,
  ) async {
    await _subscription?.cancel();

    emit(const AccountsState.loading());

    _subscription = _watchAllAccounts().listen(
      (result) {
        result.fold(
        (error) => add(
          AccountsEvent.watchError(error),
        ),
          (accounts) => add(
            AccountsEvent.load(),
          ),
        );
      },
      onError: (Object error, StackTrace stackTrace) {
        addError(error, stackTrace);
      },
    );

    // الاشتراك الحقيقي يعرض البيانات من Stream مباشرة.
    await _subscription?.cancel();

    _subscription = _watchAllAccounts().listen(
      (result) {
        result.fold(
          (error) => addError(
            Exception(error),
            StackTrace.current,
          ),
          (accounts) => _emitWatchedAccounts(accounts),
        );
      },
    );
  }

  void _emitWatchedAccounts(List<Account> accounts) {
    if (!isClosed) {
      add(AccountsEvent.load());
    }
  }

  Future<void> _onGetById(
    AccountGetByIdRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getAccountById(event.id).run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (account) => emit(
        AccountsState.accountLoaded(account),
      ),
    );
  }

  Future<void> _onGetByCode(
    AccountGetByCodeRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getAccountByCode(event.code).run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (account) => emit(
        AccountsState.accountLoaded(account),
      ),
    );
  }

  Future<void> _onGetChildren(
    AccountGetChildrenRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getChildAccounts(event.parentId).run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  Future<void> _onGetRoots(
    AccountGetRootsRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getRootAccounts().run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  Future<void> _onGetPosting(
    AccountGetPostingRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _getPostingAccounts().run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  Future<void> _onSearch(
    AccountsSearchRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _searchAccounts(event.query).run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  Future<void> _onInsert(
    AccountInsertRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _insertAccount(event.account).run();

    await result.fold(
      (error) async => emit(AccountsState.error(error)),
      (id) async {
        emit(
          const AccountsState.success(
            message: 'تم إضافة الحساب بنجاح',
          ),
        );

        await _reloadAccounts(emit);
      },
    );
  }

  Future<void> _onUpdate(
    AccountUpdateRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _updateAccount(
      id: event.id,
      account: event.account,
    ).run();

    await result.fold(
      (error) async => emit(AccountsState.error(error)),
      (success) async {
        if (!success) {
          emit(
            const AccountsState.error(
              'لم يتم العثور على الحساب المطلوب',
            ),
          );
          return;
        }

        emit(
          const AccountsState.success(
            message: 'تم تعديل الحساب بنجاح',
          ),
        );

        await _reloadAccounts(emit);
      },
    );
  }

  Future<void> _onDelete(
    AccountDeleteRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _deleteAccount(event.id).run();

    await result.fold(
      (error) async => emit(AccountsState.error(error)),
      (rows) async {
        if (rows == 0) {
          emit(
            const AccountsState.error(
              'الحساب غير موجود',
            ),
          );
          return;
        }

        emit(
          const AccountsState.success(
            message: 'تم حذف الحساب بنجاح',
          ),
        );

        await _reloadAccounts(emit);
      },
    );
  }

  Future<void> _onSetActive(
    AccountSetActiveRequested event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());

    final result = await _setAccountActive(
      id: event.id,
      active: event.active,
    ).run();

    await result.fold(
      (error) async => emit(AccountsState.error(error)),
      (rows) async {
        if (rows == 0) {
          emit(
            const AccountsState.error(
              'الحساب غير موجود',
            ),
          );
          return;
        }

        emit(
          AccountsState.success(
            message: event.active
                ? 'تم تفعيل الحساب'
                : 'تم تعطيل الحساب',
          ),
        );

        await _reloadAccounts(emit);
      },
    );
  }

  Future<void> _reloadAccounts(
    Emitter<AccountsState> emit,
  ) async {
    final result = await _getAllAccounts().run();

    result.fold(
      (error) => emit(AccountsState.error(error)),
      (accounts) => emit(AccountsState.loaded(accounts)),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
