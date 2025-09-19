part of '../imports/presentaion_imports.dart';

class AddedAdminScreen extends StatelessWidget {
  const AddedAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: BlocProvider(
        create: (context) => AddAdminCubit(),
        child: const AddedAdminScreenBody(),
      ),
    );
  }
}

class AddedAdminScreenBody extends StatelessWidget {
  const AddedAdminScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddAdminCubit>();
    context.locale;
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        spacing: 14.sp,
        children: [
          // SettingContainerWidget(
          //   showLine: true,
          //   subTitle: LocaleKeys.addAdmin,
          // ),
          AdminContainer(
              formKey: cubit.firstAdminFormKey,
              color: AppColors.appBarBackground,
              title: LocaleKeys.firstAdmin,
              nameController: cubit.nameController,
              phone: cubit.phoneController),
          AdminContainer(
              formKey: cubit.secAdminFormKey,
              color: AppColors.secondary,
              title: LocaleKeys.secondAdmin,
              nameController: cubit.secNameController,
              phone: cubit.secPhoneController),
          AdminContainer(
              formKey: cubit.thirdAdminFormKey,
              color: AppColors.lightBlue,
              title: LocaleKeys.thirdAdmin,
              nameController: cubit.thirdNameController,
              phone: cubit.thirdPhoneController),
          LoadingButton(onTap: () {}, title: LocaleKeys.save)
        ],
      ),
    );
  }
}

class AdminContainer extends StatelessWidget {
  final Color color;
  final String title;
  final TextEditingController nameController;
  final TextEditingController phone;
  final GlobalKey<FormState> formKey;

  const AdminContainer(
      {super.key,
      required this.color,
      required this.title,
      required this.formKey,
      required this.nameController,
      required this.phone});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.sp,
      children: [
        Container(
          height: 40.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
              spacing: 6.sp,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppAssets.svg.addPerson.svg(
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                        AppColors.primary, BlendMode.srcIn)),
                Text(title,
                    style: const TextStyle(color: AppColors.primary).bold),
              ]),
        ),
        AdminForm(
            nameController: nameController, phone: phone, formKey: formKey)
      ],
    );
  }
}

class AdminForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phone;
  final GlobalKey<FormState> formKey;

  const AdminForm(
      {super.key,
      required this.nameController,
      required this.phone,
      required this.formKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.sp,
      children: [
        DefaultTextField(
          inputType: TextInputType.name,
          title: LocaleKeys.name,
          prefixIcon: Icon(
            Icons.person,
            color: AppColors.primary,
            size: 24.r,
          ),
        ),
        Row(
          spacing: 10.sp,
          children: [
            Expanded(
              flex: 3,
              child: DefaultTextField(
                inputType: TextInputType.phone,
                title: LocaleKeys.phoneNumber,
                prefixIcon: AppAssets.icons.phone
                    .svg(
                        colorFilter: const ColorFilter.mode(
                            AppColors.primary, BlendMode.srcIn))
                    .paddingAll(10.w),
              ),
            ),
            Expanded(
              child: DefaultTextField(
                title: '966',
                readOnly: true,
                suffixIcon: AppAssets.icons.flag.svg().paddingAll(10.w),
              ),
            )
          ],
        ),
      ],
    );
  }
}
