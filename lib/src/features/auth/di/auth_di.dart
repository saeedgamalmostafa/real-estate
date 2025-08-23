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

  // cubits

  sl.registerFactory<LoginCubit>(
      () => LoginCubit(loginUseCase: sl<LoginUseCase>()));
}
