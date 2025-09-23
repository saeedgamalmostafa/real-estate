part of '../imports/presentaion_imports.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: const LoginBodyWidget(),
    );
  }
}

class LoginBodyWidget extends StatelessWidget {
  const LoginBodyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const LangWidget(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  const LoginForm(),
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

class LangWidget extends StatelessWidget {
  const LangWidget({super.key});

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
          AppAssets.images.logo2
              .image(height: 35.h, width: 70.w, color: AppColors.primary),
        ],
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.black12,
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
                color: AppColors.primary,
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
            child: Form(
              key: context.read<LoginCubit>().formKey,
              child: DefaultTextField(
                controller: context.read<LoginCubit>().emailOrPhoneController,
                title: LocaleKeys.enterYourEmailOrMobileNumber,
                prefixIcon: AppAssets.icons.perosnGreen.image(scale: 4,color: AppColors.primary),
                validator: (val) => Validators.validateEmpty(val),
              ),
            ),
          ),
          const Actions(),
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
    context.locale;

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
              Go.to(const SignUpScreen());
            }),
          ],
        ),
        LoadingButton(
            title: LocaleKeys.log,
            onTap: () async {
              if (!context.read<LoginCubit>().formKey.currentState!.validate())
                return;

              showCustomDialog(context,
                  color: const Color(0xFFE2E5EF),
                  padding: EdgeInsets.zero,
                  borderRadius: BorderRadius.circular(12.r),
                  child: BlocProvider.value(
                    value: context.read<LoginCubit>(),
                    child: const CheckCodeWidget(),
                  ));
            }),
        SizedBox(height: AppSize.sH10),
        TextButton(
            onPressed: () {
              Go.offAll(const HomeScreen());
            },
            child: Text(
              LocaleKeys.loginAsGuest,
              style: const TextStyle(color: Colors.black).medium.s14,
            ))
      ],
    ).padding(EdgeInsets.all(12.sp));
  }
}

class CheckCodeWidget extends StatefulWidget {
  const CheckCodeWidget({super.key});

  @override
  State<CheckCodeWidget> createState() => _CheckCodeWidgetState();
}

class _CheckCodeWidgetState extends State<CheckCodeWidget> {
  late final TextEditingController _codeCtrl;

  @override
  void initState() {
    super.initState();
    _codeCtrl = TextEditingController(); // local, not from Cubit
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final cubit = context.read<LoginCubit>();
    return Column(
      spacing: 16.sp,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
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
                  color: Colors.grey.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: AppAssets.icons.key.svg().paddingAll(6.sp),
              ),
              Text(
                LocaleKeys.enterTheCode,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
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
          child: Form(
            key: cubit.codeFormKey,
            child: PinCodeTextField(
              length: 5,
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
                activeColor: AppColors.primary,
              ),
              validator: (v) => Validators.validateCode(v),
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true,
              // errorAnimationController: errorController,
              controller: _codeCtrl,
              onCompleted: (v) {
                print("Completed");
              },

              appContext: context,
            ),
          ),
        ),
        LoadingButton(
          onTap: () async {
            await context.read<LoginCubit>().login(
                  emailOrPhone: cubit.emailOrPhoneController.text,
                  code: _codeCtrl.text,
                );
          },
          title: LocaleKeys.send,
        ),
        AppSize.sH2.szH
      ],
    );
  }
}
