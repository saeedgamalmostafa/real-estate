part of '../imports/presentaion_imports.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: const SignUpBodyWidget(),
    );
  }
}

class SignUpBodyWidget extends StatelessWidget {
  const SignUpBodyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: AppColors.scaffoldBackground,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.appBarBackground,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: SingleChildScrollView(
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
                title: LocaleKeys.files,
                buttonTitle: 'Add files',
                selector: (state) => state.files,
                onTap: () => context.read<SignUpCubit>().pickFiles(),
                onRemove: (file) =>
                    context.read<SignUpCubit>().removeFile(file),
              ),
              const TermsWidget(),
              LoadingButton(
                  width: 150.w,
                  title: LocaleKeys.register,
                  color: AppColors.primary,
                  onTap: () {
                  }),
            ],
          ),
        ),
      ),
    );
  }
}

class TermsWidget extends StatelessWidget {
  const TermsWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
                ConstantManager.fakeText,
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
                  value: true,
                  onChanged: (val) {},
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

class PickFilesWidget<T extends Cubit<U>, U> extends StatelessWidget {
  final String title;
  final String buttonTitle;
  final List<File> Function(U state) selector;
  final VoidCallback onTap;
  final void Function(File file)? onRemove;

  const PickFilesWidget({
    super.key,
    required this.title,
    required this.buttonTitle,
    required this.onTap,
    required this.selector,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<T, U>(
      builder: (context, state) {
        final files = selector(state);

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: const TextStyle().setPrimaryColor.medium,
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 231, 229, 229),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        width: 1.5,
                        color: const Color.fromARGB(255, 130, 129, 129),
                      ),
                    ),
                    child: Text(buttonTitle,
                            style: const TextStyle().setBlackColor.medium)
                        .onClick(onTap),
                  ),
                ],
              ),

              // Divider if files exist
              if (files.isNotEmpty) ...[
                const Divider(height: 16),
                SizedBox(
                  height: 50.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: files.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final file = files[index];
                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.insert_drive_file,
                                color: Colors.grey),
                            const SizedBox(width: 6),
                            Text(
                              file.path.split('/').last,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12.sp),
                            ),
                            if (onRemove != null)
                              IconButton(
                                icon: const Icon(Icons.close,
                                    size: 18, color: Colors.red),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                onPressed: () => onRemove!(file),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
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
    ).paddingSymmetric(
      horizontal: 16.w,
    );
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
              color: const Color.fromARGB(15, 0, 0, 0),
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
