import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:flutter_base/src/features/real_estate/presentation/imports/presentaion_imports.dart';

import '../../../config/res/constants_manager.dart';
import '../data/imports/data_imports.dart';
import '../domain/imports/domain_imports.dart';

void setUpPropertyDependencies() {
  sl.registerLazySingleton<RealEstateRepository>(
    () => RealEstateRepositoryImpl(
      remoteDataSource: sl<RealEstateRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<RealEstateRemoteDataSource>(
    () => RealEstateRemoteDataSourceImpl(),
  );

// use case

  sl.registerLazySingleton<AddPropertyUseCase>(
    () => AddPropertyUseCase(realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetEstateUseCase>(
    () => GetEstateUseCase(realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetEstatTypeLookupUseCase>(
    () => GetEstatTypeLookupUseCase(
        realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetNeberhoodUseCase>(
    () => GetNeberhoodUseCase(realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetRegionsUseCase>(
    () => GetRegionsUseCase(realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetEntranceTypesUseCase>(
    () => GetEntranceTypesUseCase(
        realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetPropertyByLocationUseCase>(
    () => GetPropertyByLocationUseCase(
        realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetDeedTypesUseCase>(
    () => GetDeedTypesUseCase(realEstateRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<GetAllPropertiesUseCase>(
    () => GetAllPropertiesUseCase(
        getAllPropertiesRepository: sl<RealEstateRepository>()),
  );

  sl.registerLazySingleton<UpdateApartmentUseCase>(
    () => UpdateApartmentUseCase(
        realEstateRepository: sl<RealEstateRepository>()),
  );

// cubits

  sl.registerLazySingleton<AddPropertyCubit>(() => AddPropertyCubit(
      addPropertyUseCase: sl<AddPropertyUseCase>(),
      getDeedTypesUseCase: sl<GetDeedTypesUseCase>(),
      getEntranceTypesUseCase: sl<GetEntranceTypesUseCase>(),
      getEstatTypeLookupUseCase: sl<GetEstatTypeLookupUseCase>(),
      getEstateUseCase: sl<GetEstateUseCase>(),
      getRegionsUseCase: sl<GetRegionsUseCase>(),
      getNeberhoodUseCase: sl<GetNeberhoodUseCase>(),
      getPropertyByLocationUseCase: sl<GetPropertyByLocationUseCase>(),
      getCitiesUseCase: sl<GetCitiesUseCase>()));
  sl.registerLazySingleton<RealEstateCubit>(() => RealEstateCubit(
    addPropertyUseCase: sl<AddPropertyUseCase>(),
        getAllPropertiesUseCase: sl<GetAllPropertiesUseCase>(),
        getEstateUseCase: sl<GetEstateUseCase>(),
        getDeedTypesUseCase: sl<GetDeedTypesUseCase>(),
        getEntranceTypesUseCase: sl<GetEntranceTypesUseCase>(),
        getEstatTypeLookupUseCase: sl<GetEstatTypeLookupUseCase>(),
        getRegionsUseCase: sl<GetRegionsUseCase>(),
        getCitiesUseCase: sl<GetCitiesUseCase>(),
        getNeighborhoodsUseCase: sl<GetNeberhoodUseCase>(),
    updateApartmentUseCase: sl<UpdateApartmentUseCase>(),
      ));
}
