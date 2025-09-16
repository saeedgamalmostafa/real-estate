part of '../imports/presentaion_imports.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(canBack: true,),
      body: BlocProvider(
        create: (context) => sl<MoreCubit>()..getTerms(5),
        child: const TermsScreenBody(),
      ),
    );
  }
}

class TermsScreenBody extends StatelessWidget {
  const TermsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocBuilder<MoreCubit, MoreState>(
      builder: (context, state) {
        return BaseStatusBuilder(
            baseStatus: state.baseStatus,
            onSuccess: (_) {
              return Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16.r)),
                child: Column(
                  spacing: 16.sp,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SettingContainerWidget(
                    //     showLine: true,
                    //     subTitle: LocaleKeys.termsAndConditions),
                    HeaderContinerWidget(
                        icon: AppAssets.svg.terms.svg(color: Colors.white),
                        titleSize: 16,
                        title: LocaleKeys.termsAndConditions),
                    SizedBox(
                      height: context.mediaQuery.size.height - 250.h,
                      child: Scrollbar(
                        thumbVisibility: true,
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(16.sp),
                          child: Text(state.terms!.localName),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(
        canBack: true,
      ),
      body: BlocProvider(
        create: (context) => sl<MoreCubit>()..getTerms(7),
        child: const AboutScreenBody(),
      ),
    );
  }
}

class AboutScreenBody extends StatelessWidget {
  const AboutScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocBuilder<MoreCubit, MoreState>(
      builder: (context, state) {
        return BaseStatusBuilder(
            baseStatus: state.baseStatus,
            onSuccess: (_) {
              return Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16.r)),
                child: Column(
                  spacing: 16.sp,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SettingContainerWidget(
                    //     showLine: true, subTitle: LocaleKeys.aboutUs),
                    HeaderContinerWidget(
                        icon: AppAssets.svg.about.svg(color: Colors.white),
                        titleSize: 16,
                        title: LocaleKeys.aboutUs),
                    SizedBox(
                      height: context.mediaQuery.size.height - 250.h,
                      child: Scrollbar(
                        thumbVisibility: true,
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(16.sp),
                          child: Text(state.terms!.localName),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(canBack: true,),
      body: BlocProvider(
        create: (context) => sl<MoreCubit>()..getTerms(6),
        child: const PivacyScreenBody(),
      ),
    );
  }
}

class PivacyScreenBody extends StatelessWidget {
  const PivacyScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocBuilder<MoreCubit, MoreState>(
      builder: (context, state) {
        return BaseStatusBuilder(
            baseStatus: state.baseStatus,
            onSuccess: (_) {
              return Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16.r)),
                child: Column(
                  spacing: 16.sp,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SettingContainerWidget(
                    //     showLine: true, subTitle: LocaleKeys.privacyPolicy),
                    HeaderContinerWidget(
                        icon: AppAssets.svg.lock.svg(color: Colors.white),
                        titleSize: 16,
                        title: LocaleKeys.privacyPolicy),
                    SizedBox(
                      height: context.mediaQuery.size.height - 250.h,
                      child: Scrollbar(
                        thumbVisibility: true,
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(16.sp),
                          child: Text(state.terms!.localName),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}
