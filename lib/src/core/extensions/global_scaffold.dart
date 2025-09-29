import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/config/res/app_sizes.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/core/extensions/context_extension.dart';
import 'package:flutter_base/src/core/extensions/padding_extension.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/widgets/image_widgets/cached_image.dart';
import 'package:flutter_base/src/core/widgets/text_fields/default_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart' as mat;

import '../../config/res/constants_manager.dart';

class GeneralScaffold extends StatelessWidget {
  final String? title;
  final Widget child;
  final bool back;
  final Widget? bottomNavigationBar;
  final Widget? leading;
  final Color? color;
  final Widget? alterTitle;
  final double? leadingWidth;
  final double? toolbarHeight;
  final List<Widget>? actions;
  final double? titleSpacing;
  final bool? resizeToAvoidBottomInset;
  final Color? appBarBGColor;
  final bool needAuthBg;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? floatingActionButton;
  final dynamic backArguments;

  const GeneralScaffold({
    super.key,
    required this.child,
    this.title,
    this.back = true,
    this.bottomNavigationBar,
    this.color,
    this.alterTitle,
    this.leadingWidth,
    this.actions,
    this.titleSpacing,
    this.leading,
    this.appBarBGColor,
    this.toolbarHeight,
    this.resizeToAvoidBottomInset,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.needAuthBg = false,
    this.backArguments,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        bottomNavigationBar: bottomNavigationBar,
        // extendBody: true,
        // extendBodyBehindAppBar: true,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        body: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              GlobalAppBarWidget(
                title: title,
                alterTitle: alterTitle,
                back: back,
                actions: actions,
                leadingWidth: leadingWidth,
                titleSpacing: titleSpacing,
                leading: leading,
                toolbarHeight: toolbarHeight,
                appBarBGColor: appBarBGColor,
                backArguments: backArguments,
              ),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

class GlobalAppBarWidget extends StatelessWidget {
  const GlobalAppBarWidget({
    super.key,
    this.title,
    this.back,
    this.alterTitle,
    this.leadingWidth,
    this.actions,
    this.titleSpacing,
    this.leading,
    this.toolbarHeight,
    this.appBarBGColor,
    this.backArguments,
  });

  final String? title;
  final Widget? alterTitle;
  final Widget? leading;
  final bool? back;
  final double? leadingWidth;
  final double? toolbarHeight;
  final List<Widget>? actions;
  final double? titleSpacing;
  final Color? appBarBGColor;
  final dynamic backArguments;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return AppBar(
      title: alterTitle ??
          Text(
            title ?? '',
            style: const TextStyle().medium.setBlackColor.s16,
          ),
      centerTitle: true,
      toolbarHeight: toolbarHeight,
      backgroundColor: appBarBGColor ?? Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      actions: actions,
      leading: leading ??
          (back == true
              ? BackBtnAppBarWidget(
                  backArguments: backArguments,
                )
              : const SizedBox.shrink()),
      titleSpacing: titleSpacing ?? 0,
      leadingWidth: leadingWidth ?? (back == true ? 120.w : AppSize.sH10),
    );
  }
}

class BackBtnAppBarWidget extends StatelessWidget {
  final dynamic backArguments;

  const BackBtnAppBarWidget({
    super.key,
    this.backArguments,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Go.back(backArguments);
        FocusScope.of(context).unfocus();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Directionality(
          textDirection: context.textDirectionReversed,
          child: AppAssets.svg.arrowBack.svg(
            color: AppColors.primary,
            matchTextDirection: true,
          ),
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      decoration: BoxDecoration(
        color: AppColors.appBarBackground, // light greenish background
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(30.r),
          bottomLeft: Radius.circular(30.r),
        ),
      ),
      child: const CustomAppBarBody(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100.h);
}

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({super.key, this.canBack = false});

  final bool canBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      decoration: BoxDecoration(
        color: AppColors.appBarBackground, // light greenish background
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(30.r),
          bottomLeft: Radius.circular(30.r),
        ),
      ),
      child: MainAppBarBody(
        canBack: canBack,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(90.h);
}

class CustomAppBarBody extends StatelessWidget {
  const CustomAppBarBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 4.h).copyWith(bottom: 15.h),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 6.sp,
              children: [
                InkWell(
                    onTap: () {
                      Go.back();
                    },
                    child: Directionality(
                        textDirection: context.textDirectionReversed,
                        child: AppAssets.svg.arrowBack
                            .svg(matchTextDirection: true)
                            .paddingSymmetric(horizontal: 10.w))),
              ],
            ),
            AppAssets.images.logo2
                .image(height: 35.h, width: 70.w, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class MainAppBarBody extends StatelessWidget {
  const MainAppBarBody({
    super.key,
    this.canBack = false,
  });

  final bool canBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
                radius: 25.r,
                backgroundColor: Colors.transparent,
                child: AppAssets.images.logo2.image(
                    height: 50.h, width: 80.w, color: AppColors.primary)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: Text(
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  UserCubit.instance.user.name,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ).clip,
                ),
              ),
            ),
            canBack
                ? InkWell(
                    onTap: () {
                      Go.back();
                    },
                    child: AppAssets.svg.arrowBack
                        .svg(matchTextDirection: true)
                        .paddingSymmetric(horizontal: 10.w))
                : CircleAvatar(
                    radius: 25.r,
                    child: CachedImage(
                      borderColor: AppColors.primary,
                      borderWidth: 2,
                      borderRadius: BorderRadius.circular(30.r),
                      url: UserCubit.instance.user.imgUrl ?? ConstantManager.userAvatar,
                      fit: BoxFit.cover,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
