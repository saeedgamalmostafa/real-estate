import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/language/locale_keys.g.dart';
import '../../config/res/app_sizes.dart';
import '../../features/auth/presentation/imports/presentaion_imports.dart';
import '../navigation/navigator.dart';
import '../shared/cubits/user_cubit/user_cubit.dart';

loginRequiredDialog(BuildContext context) async {
  return showDialog(
    context: context,
    barrierDismissible: true, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: AppColors.white,
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: Text(
          LocaleKeys.pleaseLoginFirst,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black).medium.s14,
        ),
        content: ElevatedButton(
          onPressed: () {
            UserCubit.instance.logout();
            Go.offAll(const LoginScreen());
          },
          style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(
            AppColors.primary,
          )),
          child: Text(
            LocaleKeys.log,
            style: const TextStyle(color: Colors.white).medium.s14,
          ),
        ),
      );
    },
  );
}
