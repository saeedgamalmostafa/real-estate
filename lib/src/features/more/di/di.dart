import '../../../config/res/constants_manager.dart';
import '../data/imports/data_imports.dart';
import '../domain/imports/domain_imports.dart';

void setUpMoreDependencies() {
  sl.registerLazySingleton<GetBooksUseCase>(
    () => GetBooksUseCase(homeRepo: sl<MoreRepository>()),
  );

  sl.registerLazySingleton<MoreRepository>(
    () => MoreRepositoryImpl(
      remoteDataSource: sl<MoreRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<MoreRemoteDataSource>(
    () => MoreRemoteDataSourceImpl(),
  );
}
