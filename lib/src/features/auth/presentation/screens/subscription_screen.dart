part of '../imports/presentaion_imports.dart';

enum ComingFrom { signUp, settings }

class SubscriptionScreen extends StatefulWidget {
  final ComingFrom comingFrom;
  const SubscriptionScreen({super.key, required this.comingFrom});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

enum PlanType { free, monthly, premium }

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  PlanType selectedPlan = PlanType.free;

  Color getPlanColor(PlanType type) {
    switch (type) {
      case PlanType.free:
        return AppColors.primary;
      case PlanType.monthly:
        return const Color(0xFF83A1E4);
      case PlanType.premium:
        return Colors.cyan;
    }
  }

  String getPlanTitle(PlanType type) {
    switch (type) {
      case PlanType.free:
        return 'الباقة المجانية';
      case PlanType.monthly:
        return 'الباقة الشهرية';
      case PlanType.premium:
        return 'الباقة المميزة';
    }
  }

  int getPlanDays(PlanType type) {
    switch (type) {
      case PlanType.free:
        return 7;
      case PlanType.monthly:
        return 30;
      case PlanType.premium:
        return 90;
    }
  }

  int getPlanPrice(PlanType type) {
    switch (type) {
      case PlanType.free:
        return 150;
      case PlanType.monthly:
        return 350;
      case PlanType.premium:
        return 350;
    }
  }

  Widget getPlanIcon(PlanType type) {
    switch (type) {
      case PlanType.free:
        return AppAssets.icons.doublCheck.svg();
      case PlanType.monthly:
        return AppAssets.icons.doc.svg();
      case PlanType.premium:
        return AppAssets.icons.star.svg();
    }
  }

  @override
  Widget build(BuildContext context) {
    context.locale;

    return Scaffold(
      appBar: widget.comingFrom == ComingFrom.signUp
          ? const CustomAppBar()
          : const MainAppBar(),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
            child: Column(
              spacing: 10.sp,
              children: [
                Visibility(
                    visible: widget.comingFrom == ComingFrom.settings,
                    child: SettingContainerWidget(
                      showLine: true,
                      subTitle: LocaleKeys.subscriptions,
                    )),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final selectedWidth = width * 0.6;
                      final unselectedWidth = width * 0.2;

                      return Row(
                        children: List.generate(
                          PlanType.values.length,
                          (index) {
                            final type = PlanType.values[index];
                            final isSelected = selectedPlan == type;

                            return GestureDetector(
                              onTap: () {
                                setState(() => selectedPlan = type);
                              },
                              child: AnimatedContainer(
                                curve: Curves.linearToEaseOut,
                                height: 150.h,
                                width: isSelected
                                    ? selectedWidth
                                    : unselectedWidth,
                                duration: const Duration(milliseconds: 200),
                                color: getPlanColor(type),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.white,
                                      child: getPlanIcon(type),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      textAlign: TextAlign.center,
                                      getPlanTitle(type),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ).medium.bold,
                                    ),
                                    Text(
                                      '${getPlanDays(type)} يوم',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ).medium.bold,
                                    ),
                                    SizedBox(height: 8.h),
                                    if (isSelected)
                                      Container(
                                        padding: EdgeInsets.all(6.h),
                                        decoration: BoxDecoration(
                                          color:
                                              const Color.fromARGB(96, 0, 0, 0),
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                        ),
                                        child: Row(
                                          spacing: 6.sp,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            AppAssets.icons.price
                                                .svg(height: 10.h),
                                            Text(
                                              '${getPlanPrice(type)}',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                              ).medium.bold,
                                            ),
                                          ],
                                        ),
                                      )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                // Plan Content
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: getPlanColor(selectedPlan),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r),
                          ),
                        ),
                        child: Row(
                          spacing: 6.sp,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(6.h),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(53, 0, 0, 0),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: AppAssets.icons.check.svg(),
                            ),
                            Text(
                              textAlign: TextAlign.center,
                              'انت اخترت ${getPlanTitle(selectedPlan)}',
                              style: const TextStyle(
                                color: Colors.white,
                              ).medium.bold,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._buildPlanFeatures(),
                      const SizedBox(height: 16),
                      LoadingButton(
                          width: 150.w,
                          title: LocaleKeys.subscribeNow,
                          color: getPlanColor(selectedPlan),
                          onTap: () {
                            Go.to(PaymentScreen(
                              comingFrom: widget.comingFrom,
                            ));
                          }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SecBottomWaves()
        ],
      ),
    );
  }

  List<Widget> _buildPlanFeatures() {
    final features = [
      'خطط الاشتراك',
      'مرت بجانبه، ألقت له طعماً',
      'يسطر بالأحمر جمل في مخيلته',
      'ابتسامتها شمس مشرقة',
    ];

    return List.generate(
      features.length,
      (index) => Container(
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 8.w),
        height: 30.h,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Icon(Icons.check, color: getPlanColor(selectedPlan)),
            const SizedBox(width: 8),
            Expanded(
                child: Text(
              features[index],
              style: TextStyle(color: getPlanColor(selectedPlan)).bold,
            )),
          ],
        ),
      ),
    );
  }
}
