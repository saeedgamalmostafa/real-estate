part of '../imports/presentaion_imports.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return LoginBodyWidget();
  }
}

class LoginBodyWidget extends StatelessWidget {
  const LoginBodyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.appBarBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Header(),
                  SizedBox(height: 40.h),
                  LoginForm(),
                ],
              ),
            ),
            const BottomWaves(),
          ],
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PopupMenuButton<String>(
            color: Colors.white,
            position: PopupMenuPosition.under,
            onSelected: (value) {
              if (value == 'ar' && context.locale.languageCode != 'ar') {
                Languages.setLocaleWithContext(context, Languages.arabic);
              } else if (value == 'en' && context.locale.languageCode != 'en') {
                Languages.setLocaleWithContext(context, Languages.english);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'ar',
                child: Text(
                  'العربية',
                  style: context.locale.languageCode == 'ar'
                      ? const TextStyle(
                          color: AppColors.primary, fontWeight: FontWeight.bold)
                      : const TextStyle(color: Colors.grey),
                ),
              ),
              PopupMenuItem(
                value: 'en',
                child: Text(
                  'English',
                  style: context.locale.languageCode == 'en'
                      ? const TextStyle(
                          color: AppColors.primary, fontWeight: FontWeight.bold)
                      : const TextStyle(color: Colors.grey),
                ),
              ),
            ],
            child: Container(
              padding: EdgeInsets.all(4.sp),
              decoration: BoxDecoration(
                color: AppColors.darkGreen,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Icons.language,
                size: 25,
                color: AppColors.primary,
              ),
            ),
          ),
          AppAssets.images.logo2.image(height: 40.h, width: 70.w),
        ],
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F6EA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 50.h,
            decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 1),
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6.sp,
              children: [
                Text(
                  LocaleKeys.signIn,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                AppAssets.icons.personWhite.image(height: 20.h, width: 20.w)
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: EdgeInsets.all(12.sp),
            child: DefaultTextField(
              title: LocaleKeys.enterYourEmailOrMobileNumber,
              prefixIcon: AppAssets.icons.perosnGreen.image(scale: 4),
            ),
          ),
          Actions(),
        ],
      ),
    );
  }
}

class Actions extends StatelessWidget {
  const Actions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 6.sp,
          children: [
            Text(LocaleKeys.doNotHaveAnAccount.tr(),
                style: const TextStyle().setPrimaryColor.bold.s16),
            UnderLineTextWidget(
                    text: LocaleKeys.createAccount,
                    lineColor: Colors.grey,
                    textColor: Colors.grey)
                .onClick(() {
              Go.to(const SubscriptionScreen());
            }),
            // Text(
            //   LocaleKeys.createAccount,
            //   style: const TextStyle(
            //     color: Colors.grey,
            //     fontWeight: FontWeight.bold,
            //   ).underline,
            // ).onClick(() {
            //   Go.to(SubscriptionScreen());
            // }),
          ],
        ),
        LoadingButton(
            title: LocaleKeys.log,
            onTap: () {
              showCustomDialog(context,
                  color: const Color(0xFFE2E5EF),
                  padding: EdgeInsets.zero,
                  borderRadius: BorderRadius.circular(12.r),
                  child: const CheckCodeWidget());
            })
      ],
    ).padding(EdgeInsets.all(12.sp));
  }
}

class CheckCodeWidget extends StatelessWidget {
  const CheckCodeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.sp,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10.sp,
            children: [
              Container(
                width: 30.w,
                height: 30.h,
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: AppAssets.icons.key.svg().paddingAll(6.sp),
              ),
              Text(
                LocaleKeys.enterTheCode,
                style: const TextStyle(fontWeight: FontWeight.bold),
              )
            ],
          ).paddingAll(8.sp),
        ),
        Text(
          LocaleKeys.enterThe4DigitCodeSentByMail,
          style: const TextStyle(
            color: Colors.grey,
          ).medium,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: PinCodeTextField(
            length: 4,
            obscureText: false,
            keyboardType: TextInputType.number,
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(12.r),
              fieldHeight: 40.h,
              fieldWidth: 50.w,
              inactiveFillColor: Colors.white,
              inactiveColor: Colors.white,
              activeFillColor: Colors.white,
              selectedColor: Colors.white,
              selectedFillColor: Colors.white,
              activeColor: AppColors.lightGreen,
            ),
            animationDuration: const Duration(milliseconds: 300),
            enableActiveFill: true,
            // errorAnimationController: errorController,
            // controller: textEditingController,
            onCompleted: (v) {
              print("Completed");
            },

            appContext: context,
          ),
        ),
        LoadingButton(
          onTap: () {},
          title: LocaleKeys.send,
        ),
        AppSize.sH2.szH
      ],
    );
  }
}
