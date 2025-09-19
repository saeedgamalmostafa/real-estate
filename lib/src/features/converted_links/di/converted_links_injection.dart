import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../config/res/constants_manager.dart';
import '../data/data_sources/converted_links_remote_data_source.dart';
import '../data/repositories/converted_links_repository_impl.dart';
import '../domain/repositories/converted_links_repository.dart';
import '../domain/usecases/get_converted_links.dart';
import '../presentation/cubit/converted_links_cubit.dart';

void initConvertedLinksFeature() {
  // Cubit
  sl.registerFactory(
    () => ConvertedLinksCubit(
      getConvertedLinks: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetConvertedLinks(sl()));

  // Repository
  sl.registerLazySingleton<ConvertedLinksRepository>(
    () => ConvertedLinksRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<ConvertedLinksRemoteDataSource>(
    () => ConvertedLinksRemoteDataSourceImpl(),
  );
}
