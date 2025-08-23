import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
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
        Go.offAll(const LoginScreen());
      });
    } else {
      Future.delayed(const Duration(seconds: 3), () {
        Go.offAll(const LoginScreen());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFC0EECE),
        child: Column(
          children: [
            AppAssets.images.map.image(),
            const Spacer(),
            Align(
              alignment: Alignment.center,
              child: Column(
                spacing: 20.sp,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAssets.svg.realState.svg(
                    height: 0.30.sh,
                  ), // your logo SVG

                  Text(
                    "احفظ عقارك",
                    style: const TextStyle().bold.s20,
                  ),
                ],
              ),
            ),
            const Spacer(),
            const BottomWaves(),
          ],
        ),
      ),
    );
  }
}
