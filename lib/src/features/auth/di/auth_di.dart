import 'package:flutter_base/src/features/auth/presentation/cubit/signup/cubit/sign_up_cubit.dart';
import 'package:flutter_base/src/features/auth/presentation/imports/presentaion_imports.dart';

import '../../../config/res/constants_manager.dart';
import '../data/imports/data_imports.dart';
import '../domain/imports/domain_imports.dart';

void setUpAuthDependencies() {
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

// use case

  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(authRepo: sl<AuthRepository>()),
  );

  sl.registerLazySingleton<GetCitiesUseCase>(
    () => GetCitiesUseCase(authRepo: sl<AuthRepository>()),
  );

  sl.registerLazySingleton<GetTermsUseCase>(
    () => GetTermsUseCase(authRepo: sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignUpUseCase>(
    () => SignUpUseCase(authRepo: sl<AuthRepository>()),
  );

  // cubits

  sl.registerFactory<LoginCubit>(
      () => LoginCubit(loginUseCase: sl<LoginUseCase>()));

  sl.registerFactory<SignUpCubit>(() => SignUpCubit(
      signUpUseCase: sl<SignUpUseCase>(),
      getTermsUseCase: sl<GetTermsUseCase>(),
      getCitiesUseCase: sl<GetCitiesUseCase>()));
}
