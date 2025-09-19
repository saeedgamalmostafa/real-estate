import 'package:get_it/get_it.dart';
import 'package:flutter_base/src/core/network/dio_service.dart';
import 'package:flutter_base/src/core/network/network_service.dart';
import 'package:flutter_base/src/core/notification/notification_service.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/features/auth/di/auth_di.dart';
import 'package:flutter_base/src/features/real_estate/di/di.dart';

import '../../../config/res/constants_manager.dart';
import '../../../features/converted_links/di/converted_links_injection.dart';
import '../../../features/home/di/home_di.dart';
import '../../../features/more/di/di.dart';
import '../../helpers/download_media_service.dart';

final GetIt sl = GetIt.instance;

void setUpServiceLocator() {
  setUpAuthDependencies();
  setUpHomeDependencies();
  setUpGeneralDependencies();
  setUpMoreDependencies();
  setUpPropertyDependencies();
  initConvertedLinksFeature();
}

void setUpGeneralDependencies() {
  sl.registerLazySingleton<NetworkService>(
    () => DioService(),
  );

  sl.registerLazySingleton<DownloadService>(
    () => DownloadService(),
  );

  sl.registerLazySingleton<UserCubit>(
    () => UserCubit(),
  );

  sl.registerFactory<NotificationService>(
    () => NotificationService(),
  );
}
