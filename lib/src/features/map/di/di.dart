import '../../../config/res/constants_manager.dart';
import '../data/imports/data_imports.dart';
import '../domain/imports/domain_imports.dart';

void setUpHomeDependencies() {
  sl.registerLazySingleton<GetBooksUseCase>(
    () => GetBooksUseCase(homeRepo: sl<MapRepository>()),
  );

  sl.registerLazySingleton<MapRepository>(
    () => MapRepositoryImpl(
      remoteDataSource: sl<MapRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<MapRemoteDataSource>(
    () => MapRemoteDataSourceImpl(),
  );
}
