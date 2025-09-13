part of '../imports/presentaion_imports.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: MainAppBar(canBack: true,),
      body: ContactUsScreenBody(),
    );
  }
}

class ContactUsScreenBody extends StatelessWidget {
  const ContactUsScreenBody({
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
            subTitle: LocaleKeys.contactUs,
          ),
          const ContactUsForm(),
          LoadingButton(onTap: () {}, title: LocaleKeys.send),
        ],
      ),
    );
  }
}

class ContactUsForm extends StatelessWidget {
  const ContactUsForm({super.key});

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
        DefaultTextField(
          title: LocaleKeys.message,
          inputType: TextInputType.multiline,
          maxLines: 4,
        ),
      ],
    );
  }
}
