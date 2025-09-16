import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:flutter_base/src/features/more/domain/use_case/get_social_media_use_case.dart';
import 'package:flutter_base/src/features/more/presentation/cubit/more/cubit/more_cubit.dart';
import 'package:flutter_base/src/features/more/presentation/cubit/profile/cubit/profile_cubit.dart';
import 'package:flutter_base/src/features/more/presentation/cubit/subscription/subscription_cubit.dart';

import '../../../config/res/constants_manager.dart';
import '../data/imports/data_imports.dart';
import '../domain/imports/domain_imports.dart';

void setUpMoreDependencies() {
  sl.registerLazySingleton<MoreRepository>(
    () => MoreRepositoryImpl(
      remoteDataSource: sl<MoreRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<MoreRemoteDataSource>(
    () => MoreRemoteDataSourceImpl(),
  );

// use case

  sl.registerLazySingleton<EditProifleUseCase>(
    () => EditProifleUseCase(moreRep: sl<MoreRepository>()),
  );

  sl.registerLazySingleton<GetSubsUseCase>(
    () => GetSubsUseCase(moreRep: sl<MoreRepository>()),
  );

  sl.registerLazySingleton<GetSocialMediaUseCase>(
    () => GetSocialMediaUseCase(repository: sl<MoreRepository>()),
  );

// cubit
  sl.registerFactory<MoreCubit>(() => MoreCubit(
      getTermsUseCase: sl<GetTermsUseCase>(),
      getSocialMediaUseCase: sl<GetSocialMediaUseCase>()));

  sl.registerFactory<ProfileCubit>(() => ProfileCubit(
      getCitiesUseCase: sl<GetCitiesUseCase>(),
      editProfileUseCase: sl<EditProifleUseCase>()));

  sl.registerFactory<SubscriptionCubit>(
      () => SubscriptionCubit(getSubsUseCase: sl<GetSubsUseCase>()));
}
