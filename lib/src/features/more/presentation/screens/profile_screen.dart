part of '../imports/presentaion_imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>(),
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return const Scaffold(
            appBar: MainAppBar(
              canBack: true,
            ),
            body: ProfileScreenBody(),
          );
        },
      ),
    );
  }
}

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return BaseStatusBuilder(
            baseStatus: state.baseStatus,
            onSuccess: (_) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  spacing: 10.sp,
                  children: [
                    Stack(
                      alignment:Alignment.centerLeft,
                      children: [
                        HeaderContinerWidget(
                          icon: AppAssets.icons.perosnGreen.image(
                            color: Colors.white,
                            height: 14.h,
                          ),
                          titleSize: 16,
                          title: LocaleKeys.profile,
                        ),
                        IconButton(
                          color: AppColors.white,
                          icon: Icon(
                            Icons.edit,
                            color:
                                state.isEditMode ? Colors.green : Colors.grey,
                          ),
                          onPressed: () {
                            context
                                .read<ProfileCubit>()
                                .toggleEditMode(!state.isEditMode);
                          },
                        ),
                      ],
                    ),
                    AbsorbPointer(
                        absorbing: !state.isEditMode,
                        child: const ProfileForm()),
                    if (state.isEditMode)
                      LoadingButton(
                        onTap: () async {
                          await context.read<ProfileCubit>().editProfile();
                        },
                        title: LocaleKeys.save,
                      ),
                  ],
                ),
              );
            });
      },
    );
  }
}

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final state = context.watch<ProfileCubit>().state;
    context.locale;
    return Form(
      key: cubit.formKey,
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
                  validator: (val) => Validators.validateEmpty(val),
                  controller: cubit.phoneController,
                  inputType: TextInputType.phone,
                  title: LocaleKeys.phoneNumber,
                  prefixIcon: AppAssets.icons.phone.svg().paddingAll(10.w),
                ),
              ),
              Expanded(
                child: DefaultTextField(
                  borderColor: Colors.transparent,
                  title: '966',
                  readOnly: true,
                  suffixIcon: AppAssets.icons.flag.svg().paddingAll(10.w),
                ),
              )
            ],
          ),
          DefaultDropDownField<DataModel>(
            hint: LocaleKeys.city,
            dropDownType: DropDownType.menu,
            selectedItem:
                cubit.selectedCity(state.cities, state.selectedCityId),
            onChanged: (city) {
              if (city != null) {
                context.read<SignUpCubit>().updateSelectedCity(city.id);
              }
            },
            itemAsString: (city) => city?.localName ?? '',
            asyncItems: (_) async => state.cities,
            suffixIcon:
                Icon(Icons.arrow_drop_down, color: state.isEditMode ? AppColors.secondary:AppColors.white),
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
}
