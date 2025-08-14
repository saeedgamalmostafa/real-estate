part of '../imports/presentaion_imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: MainAppBar(),
      body: ProfileScreenBody(),
    );
  }
}

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        spacing: 10.sp,
        children: [
          SettingContainerWidget(
            showLine: true,
            subTitle: LocaleKeys.profile,
          ),
          const ProfileForm(),
          LoadingButton(onTap: () {}, title: LocaleKeys.save),
        ],
      ),
    );
  }
}

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Column(
      spacing: 10.sp,
      children: [
        DefaultTextField(
          inputType: TextInputType.name,
          title: LocaleKeys.name,
          prefixIcon: AppAssets.icons.perosnGreen.image(scale: 5, height: 20.h),
        ),
        DefaultTextField(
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
                inputType: TextInputType.phone,
                title: LocaleKeys.phoneNumber,
                prefixIcon: AppAssets.icons.phone.svg().paddingAll(10.w),
              ),
            ),
            Expanded(
              child: DefaultTextField(
                title: '00966',
                readOnly: true,
                suffixIcon: AppAssets.icons.flag.svg().paddingAll(10.w),
              ),
            )
          ],
        ),
        Row(
          spacing: 10.sp,
          children: [
            Expanded(
              child: DefaultTextField(
                title: LocaleKeys.region,
                prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
              ),
            ),
            Expanded(
              child: DefaultTextField(
                inputType: TextInputType.name,
                title: LocaleKeys.city,
                prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
              ),
            ),
          ],
        ),
        DefaultTextField(
          inputType: TextInputType.name,
          title: LocaleKeys.entityName,
          prefixIcon: AppAssets.svg.house.svg().paddingAll(10.w),
        ),
      ],
    );
  }
}
