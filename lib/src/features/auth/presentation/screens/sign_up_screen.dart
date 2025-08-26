part of '../imports/presentaion_imports.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpCubit>(),
      child: const Scaffold(
          appBar: CustomAppBar(),
          backgroundColor: AppColors.scaffoldBackground,
          body: SignUpBodyWidget()),
    );
  }
}

class SignUpBodyWidget extends StatelessWidget {
  const SignUpBodyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (context, state) {
        return BaseStatusBuilder(
            baseStatus: state.baseStatus,
            onSuccess: (_) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColors.appBarBackground,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: cubit.formKey,
                    child: Column(
                      spacing: 10.sp,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HeaderContinerWidget(
                          icon: AppAssets.icons.key.svg(),
                          title: LocaleKeys.createAccount,
                        ),
                        const SignUpForm(),
                        PickFilesWidget<SignUpCubit, SignUpState>(
                          margin: EdgeInsets.symmetric(horizontal: 18.sp),
                          title: LocaleKeys.files,
                          buttonTitle: LocaleKeys.attachFiles,
                          multiFileSelector: (state) => state.files,
                          onTap: () => context.read<SignUpCubit>().pickFiles(),
                          onRemoveFile: (file) =>
                              context.read<SignUpCubit>().removeFile(file),
                        ),
                        const TermsWidget(),
                        LoadingButton(
                            title: LocaleKeys.register,
                            color: AppColors.primary,
                            onTap: () async {
                              await cubit.signUp();
                            }),
                      ],
                    ),
                  ),
                ),
              );
            });
      },
    );
  }
}

class TermsWidget extends StatelessWidget {
  const TermsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SignUpCubit>().state;
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.white, borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeaderContinerWidget(
              icon: AppAssets.svg.termsFile.svg(),
              titleSize: 16,
              title: LocaleKeys.termsAndConditions),
          SizedBox(
            height: 200.h,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.sp),
              child: Text(
                state.terms!.localName,
                style: const TextStyle(color: Colors.grey).medium.s14,
              ),
            ),
          ),
          Row(
            spacing: 4.sp,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Transform.scale(
                scale: 1.4,
                child: CupertinoCheckbox(
                  activeColor: AppColors.primary,
                  side: BorderSide(color: AppColors.primary, width: 0.5.w),
                  value: context.watch<SignUpCubit>().state.aggredToTerms,
                  onChanged: (val) {
                    context.read<SignUpCubit>().updateCheckTerms(val ?? false);
                  },
                ),
              ),
              Expanded(
                child: Text(
                  LocaleKeys.iAgreeToTheTermsAndConditions,
                  style: const TextStyle().medium.setPrimaryColor.bold,
                ),
              ),
            ],
          ).padding(EdgeInsets.symmetric(horizontal: 16.sp))
        ],
      ),
    );
  }
}

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final state = context.watch<SignUpCubit>().state;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        spacing: 10.sp,
        children: [
          DefaultTextField(
            controller: cubit.nameController,
            validator: (val) => Validators.validateEmpty(val),
            inputType: TextInputType.name,
            title: LocaleKeys.name,
            prefixIcon:
                AppAssets.icons.perosnGreen.image(scale: 5, height: 20.h),
          ),
          DefaultTextField(
            controller: cubit.emailController,
            validator: (val) => Validators.validateEmail(val),
            inputType: TextInputType.emailAddress,
            title: LocaleKeys.email,
            prefixIcon: AppAssets.icons.email.svg().paddingAll(8.w),
          ),
          Row(
            spacing: 10.sp,
            children: [
              Expanded(
                flex: 2,
                child: DefaultTextField(
                  validator: (val) => Validators.validatePhone(val),
                  controller: cubit.phoneController,
                  inputType: TextInputType.phone,
                  title: LocaleKeys.phoneNumber,
                  prefixIcon: AppAssets.icons.phone.svg().paddingAll(10.w),
                ),
              ),
              Expanded(
                child: DefaultTextField(
                  borderColor: Colors.transparent,
                  title: '00966',
                  readOnly: true,
                  suffixIcon: AppAssets.icons.flag.svg().paddingAll(10.w),
                ),
              )
            ],
          ),
          DefaultDropDownField<DataModel>(
            hint: LocaleKeys.city,
            dropDownType: DropDownType.menu,
            selectedItem: _selectedCity(state.cities, state.selectedCityId),
            onChanged: (city) {
              if (city != null) {
                context.read<SignUpCubit>().updateSelectedCity(city.id);
              }
            },
            itemAsString: (city) => city?.localName ?? '',
            asyncItems: (_) async => state.cities,
            suffixIcon:
                const Icon(Icons.arrow_drop_down, color: AppColors.secondary),
            validator: (v) => Validators.validateDropDown(v),
          ),
          DefaultTextField(
            validator: (val) => Validators.validateEmpty(val),
            controller: cubit.entityNameController,
            title: LocaleKeys.entityName,
            prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
          ),
        ],
      ),
    );
  }

  DataModel? _selectedCity(List<DataModel> list, int id) {
    if (id == 0) return null;
    final i = list.indexWhere((c) => c.id == id);
    return i == -1 ? null : list[i];
  }
}

class HeaderContinerWidget extends StatelessWidget {
  final Color? color;
  final String? title;
  final Widget icon;
  final double? titleSize;
  const HeaderContinerWidget(
      {super.key,
      required this.icon,
      this.titleSize = 20,
      this.color = AppColors.primary,
      this.title = ''});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      width: double.infinity,
      height: 40.h,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        spacing: 6.sp,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(6.h),
            decoration: BoxDecoration(
              color: const Color.fromARGB(107, 208, 207, 207),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: icon,
          ),
          Text(title!,
              style: TextStyle(color: Colors.white, fontSize: titleSize).bold)
        ],
      ),
    );
  }
}



     // Row(
              //   spacing: 10.sp,
              //   children: [
              //     Expanded(
              //       child: DefaultTextField(
              //         title: LocaleKeys.region,
              //         prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
              //       ),
              //     ),
              //     Expanded(
              //       child: DefaultTextField(
              //         inputType: TextInputType.name,
              //         title: LocaleKeys.city,
              //         prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
              //       ),
              //     ),
              //   ],
              // ),