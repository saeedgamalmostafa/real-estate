import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/widgets/bottom_waves.dart';
import 'package:flutter_base/src/features/auth/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/home/presentation/imports/presentaion_imports.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _initApp();
    super.initState();
  }

  void _initApp() async {
    // NotificationNavigator(
    //   onRoutingMessage: (message) {
    //     NotificationRoutes.navigateByType(message.data);
    //   },
    //   onNoInitialMessage: () {
    //     Go.offAll(const HomeScreen()); // TODO Default Route when no notification
    //   },
    // ); // TODO add notification navigator
    // await ConstantManager.serviceLocator<NotificationService>()
    //     .setupNotifications(); //TODO add notification service
    await sl<UserCubit>().init();
    if (sl<UserCubit>().isUserLoggedIn) {
      Future.delayed(const Duration(seconds: 3), () {
        Go.offAll(const HomeScreen());
      });
    } else {
      Future.delayed(const Duration(seconds: 3), () {
        Go.offAll(const HomeScreen());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: 1.sh,
        width: 1.sw,
        child: AppAssets.images.splash.image(
          height: 1.sh,
          width: 1.sw,
        ),
      ),
    );
  }
}
