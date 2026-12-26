// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:io' as _i497;

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:license_manager/app/di/injection.dart' as _i283;
import 'package:license_manager/history.dart' as _i1053;
import 'package:license_manager/manager_bloc.dart' as _i484;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    gh.lazySingleton<_i497.File>(() => storageModule.ledgerFile);
    gh.factory<_i1053.History>(() => storageModule.history(gh<_i497.File>()));
    gh.factory<_i484.ManagerBloc>(
      () => _i484.ManagerBloc(gh<_i1053.History>()),
    );
    return this;
  }
}

class _$StorageModule extends _i283.StorageModule {}
