// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/data_source/transaction/transaction_remote_data_source.dart'
    as _i637;
import '../../data/repository_impl/transaction/transaction_repository_impl.dart'
    as _i723;
import '../../domain/repository/transaction/transaction_repository.dart'
    as _i578;
import '../../domain/use_cases/transaction/get_transaction_list_use_case.dart'
    as _i129;
import '../../presentation/route/app_router.dart' as _i615;
import '../../presentation/route/auth_guard.dart' as _i774;
import '../../presentation/screen/auth/cubits/auth_cubit.dart' as _i656;
import '../../presentation/screen/transaction/cubits/transaction_cubit.dart'
    as _i44;
import 'module.dart' as _i946;

const String _staging = 'staging';
const String _development = 'development';
const String _production = 'production';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.factory<String>(() => networkModule.baseURL);
    gh.singleton<_i558.FlutterSecureStorage>(() => networkModule.secureStorage);
    gh.singleton<_i361.Dio>(
      () => networkModule.unAuthenticatedStgDio,
      instanceName: 'unauthenticated',
      registerFor: {_staging},
    );
    gh.factory<_i774.AuthGuard>(
      () => _i774.AuthGuard(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i656.AuthCubit>(
      () => _i656.AuthCubit(gh<_i558.FlutterSecureStorage>()),
    );
    gh.singleton<_i361.Dio>(
      () => networkModule.authenticatedDio,
      instanceName: 'authenticated',
    );
    gh.factory<_i615.AppRouter>(() => _i615.AppRouter(gh<_i774.AuthGuard>()));
    gh.singleton<_i361.Dio>(
      () => networkModule.unAuthenticatedDevDio,
      instanceName: 'unauthenticated',
      registerFor: {_development},
    );
    gh.singleton<_i361.Dio>(
      () => networkModule.unAuthenticatedProdDio,
      instanceName: 'unauthenticated',
      registerFor: {_production},
    );
    gh.singleton<_i637.TransactionRemoteDataSource>(
      () => _i637.TransactionRemoteDataSource.new(
        gh<_i361.Dio>(instanceName: 'unauthenticated'),
      ),
    );
    gh.singleton<_i578.TransactionRepository>(
      () => _i723.TransactionRepositoryImpl(
        gh<_i637.TransactionRemoteDataSource>(),
      ),
    );
    gh.singleton<_i129.GetTransactionListUseCase>(
      () => _i129.GetTransactionListUseCase(gh<_i578.TransactionRepository>()),
    );
    gh.factory<_i44.TransactionCubit>(
      () => _i44.TransactionCubit(gh<_i129.GetTransactionListUseCase>()),
    );
    return this;
  }
}

class _$NetworkModule extends _i946.NetworkModule {}
