part of '../imports/presentaion_imports.dart';

class MoreBody extends StatelessWidget {
  const MoreBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: const Column(
            children: [
              SettingContainerWidget(),
              MoreItemsList(),
              MoreActions(),
            ],
          ),
        ));
  }
}

class SettingContainerWidget extends StatelessWidget {
  const SettingContainerWidget(
      {super.key, this.subTitle, this.showLine = false});

  final bool showLine;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocBuilder<LangCubit, LangState>(
      builder: (context, state) {
        final cubit = context.read<LangCubit>();
        return Directionality(
          textDirection: mat.TextDirection.rtl, // Arabic is on right side
          child: Container(
            height: 50.h,
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary, width: 1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        Row(
                          children: [
                            UnderLineTextWidget(
                                showLine: showLine, text: LocaleKeys.settings),
                            if (subTitle != null)
                              const Icon(Icons.keyboard_arrow_left_outlined,
                                  size: 20, color: AppColors.primary),
                          ],
                        ).onClick(() {
                          if (subTitle != null) {
                            Go.back();
                          }
                        }),
                        SizedBox(width: 120.w, child: Text(subTitle ?? ''))
                      ],
                    )),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      cubit.updateLang('en');
                      cubit.updateAppLang(context);
                    },
                    child: Container(
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: !context.isArabic
                            ? AppColors.primary
                            : AppColors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10.r),
                          bottomRight: Radius.circular(10.r),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'EN',
                          style: TextStyle(
                            color: !context.isArabic
                                ? Colors.white
                                : AppColors.grey,
                          ).medium,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      cubit.updateLang('ar');
                      cubit.updateAppLang(context);
                    },
                    child: Container(
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: context.isArabic
                            ? AppColors.primary
                            : AppColors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10.r),
                          bottomLeft: Radius.circular(10.r),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'العربية',
                          style: TextStyle(
                            color: context.isArabic
                                ? Colors.white
                                : AppColors.grey,
                          ).medium,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MoreItem extends StatelessWidget {
  final Function() onTap;
  final String title;
  final Widget icon;

  const MoreItem(
      {super.key,
      required this.onTap,
      required this.title,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    context.locale;

    return SizedBox(
      height: 50.h,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 2,
        color: AppColors.white,
        child: ListTile(
          minLeadingWidth: 6.w,
          splashColor: AppColors.primary.withAlpha(40),
          leading: icon,
          title: Text(title, style: const TextStyle().medium.setBlackColor.s14),
          onTap: onTap,
        ),
      ),
    );
  }
}

class MoreItemsList extends StatelessWidget {
  const MoreItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MoreItem> items = [
      MoreItem(
        onTap: () {
          if (UserCubit.instance.isUserLoggedIn) {
            Go.to(const ProfileScreen());
          } else {
            loginRequiredDialog(context);
          }
        },
        title: LocaleKeys.profile,
        icon: AppAssets.icons.perosnGreen
            .image(scale: 5, height: 20.h, color: AppColors.primary),
      ),
      MoreItem(
        onTap: () {
          if (UserCubit.instance.isUserLoggedIn) {
            Go.to(const AddedAdminScreen());
          } else {
            loginRequiredDialog(context);
          }
        },
        title: LocaleKeys.addAdmin,
        icon: AppAssets.svg.addPerson.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      ),
      MoreItem(
        onTap: () {
          if (UserCubit.instance.isUserLoggedIn) {
            Go.to(const SubscriptionScreen());
          } else {
            loginRequiredDialog(context);
          }
        },
        title: LocaleKeys.subscriptions,
        icon: AppAssets.svg.cart.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      ),
      MoreItem(
        onTap: () => Go.to(const AboutScreen()),
        title: LocaleKeys.aboutUs,
        icon: AppAssets.svg.about.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      ),
      MoreItem(
        onTap: () => Go.to(const ContactUsScreen()),
        title: LocaleKeys.contactUs,
        icon: AppAssets.icons.phone.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      ),
      MoreItem(
        onTap: () => Go.to(const PrivacyScreen()),
        title: LocaleKeys.privacyPolicy,
        icon: AppAssets.svg.lock.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      ),
      MoreItem(
        onTap: () => Go.to(const TermsScreen()),
        title: LocaleKeys.termsAndConditions,
        icon: AppAssets.svg.terms.svg(
            colorFilter:
                const ColorFilter.mode(AppColors.primary, BlendMode.srcIn)),
      )
    ];
    context.locale;

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 10.h),
      shrinkWrap: true,
      children: items,
    );
  }
}

class MoreActions extends StatelessWidget {
  const MoreActions({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Visibility(
          visible: UserCubit.instance.isUserLoggedIn,
          child: LoadingButton(
              color: AppColors.error,
              width: 150.w,
              customChild: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8.sp,
                children: [
                  AppAssets.svg.lougOut.svg(),
                  Text(LocaleKeys.logout,
                      style: const TextStyle(color: AppColors.white).medium),
                ],
              ),
              onTap: () {
                UserCubit.instance.logout();
                Go.offAll(const LoginScreen());
              }),
        ),
        Visibility(
          visible: !UserCubit.instance.isUserLoggedIn,
          child: LoadingButton(
              width: 150.w,
              customChild: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8.sp,
                children: [
                  Text(LocaleKeys.signIn,
                      style: const TextStyle(color: AppColors.white).medium),
                ],
              ),
              onTap: () {
                Go.offAll(const LoginScreen());
              }),
        )
      ],
    );
  }
}
