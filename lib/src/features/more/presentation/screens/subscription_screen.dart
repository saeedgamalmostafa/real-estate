part of '../../../auth/presentation/imports/presentaion_imports.dart';

enum ComingFrom { signUp, settings }

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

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
      appBar: const MainAppBar(),
      body: BlocProvider(
        create: (context) => sl<SubscriptionCubit>(),
        child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
          builder: (context, state) {
            return BaseStatusBuilder(
              baseStatus: state.status,
              onSuccess: (_) {
                if (state.subsList.isEmpty) {
                  return const Center(child: Text('لا توجد باقات متاحة الآن'));
                }

                final visibleCount =
                    math.min(state.subsList.length, PlanType.values.length);

                final selectedIdxRaw = PlanType.values.indexOf(selectedPlan);
                final selectedIdx = (selectedIdxRaw >= 0 &&
                        selectedIdxRaw < state.subsList.length)
                    ? selectedIdxRaw
                    : 0;
                final selectedSub = state.subsList[selectedIdx];

                return Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 40),
                      child: Column(
                        spacing: 10.sp,
                        children: [
                          // SettingContainerWidget(
                          //   showLine: true,
                          //   subTitle: LocaleKeys.subscriptions,
                          // ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final width = constraints.maxWidth;

                                // how many to draw safely
                                final visibleCount = math.min(
                                    state.subsList.length,
                                    PlanType.values.length);

                                // widths
                                final singleWidth =
                                    width; // 1 item → full width
                                final selectedWidth = visibleCount == 1
                                    ? singleWidth
                                    : width * 0.6;
                                final unselectedWidth = visibleCount <= 1
                                    ? 0
                                    : (width - selectedWidth) /
                                        (visibleCount -
                                            1); // fill remaining space

                                return Row(
                                  children: List.generate(visibleCount, (i) {
                                    final type = PlanType.values[i];
                                    final isSelected = (visibleCount == 1)
                                        ? true
                                        : (selectedPlan == type);
                                    final sub = state.subsList[i];

                                    final cardWidth = (visibleCount == 1)
                                        ? singleWidth
                                        : (isSelected
                                            ? selectedWidth
                                            : unselectedWidth);

                                    return SizedBox(
                                      width: cardWidth.toDouble(),
                                      child: GestureDetector(
                                        onTap: () =>
                                            setState(() => selectedPlan = type),
                                        child: AnimatedContainer(
                                          curve: Curves.linearToEaseOut,
                                          height: 150.h,
                                          // width is driven by the SizedBox above
                                          duration:
                                              const Duration(milliseconds: 200),
                                          color: getPlanColor(type),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: Colors.white,
                                                child: getPlanIcon(type),
                                              ),
                                              SizedBox(height: 4.h),
                                              Text(
                                                sub.localName,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16)
                                                    .medium
                                                    .bold,
                                              ),
                                              Text(
                                                '${sub.dayDuration} يوم',
                                                style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16)
                                                    .medium
                                                    .bold,
                                              ),
                                              SizedBox(height: 8.h),
                                              if (isSelected)
                                                Container(
                                                  padding: EdgeInsets.all(6.h),
                                                  decoration: BoxDecoration(
                                                    color: const Color.fromARGB(
                                                        96, 0, 0, 0),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.r),
                                                  ),
                                                  child: Row(
                                                    spacing: 6.sp,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      AppAssets.icons.price
                                                          .svg(height: 10.h),
                                                      Text(
                                                        sub.price.toString(),
                                                        style: const TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 16)
                                                            .medium
                                                            .bold,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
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
                                          color:
                                              const Color.fromARGB(53, 0, 0, 0),
                                          borderRadius:
                                              BorderRadius.circular(4.r),
                                        ),
                                        child: AppAssets.icons.check.svg(),
                                      ),
                                      Text(
                                        'انت اخترت ${selectedSub.localName}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ).medium.bold,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // features of the selected plan
                                ..._buildPlanFeatures(
                                    selectedSub.subscriptionsFeatures),

                                const SizedBox(height: 16),
                                LoadingButton(
                                  width: 150.w,
                                  title: LocaleKeys.subscribeNow,
                                  color: getPlanColor(selectedPlan),
                                  onTap: () {
                                    // Go.to(PaymentScreen(...));
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SecBottomWaves(),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildPlanFeatures(List<SubscriptionFeature> features) {
    return List.generate(
      features.length,
      (i) => Container(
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
                features[i].localName,
                style: TextStyle(color: getPlanColor(selectedPlan)).bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
