part of '../imports/presentaion_imports.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.watch<HomeCubit>();

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        context.locale;
        return Scaffold(
          backgroundColor: Colors.transparent,
          floatingActionButton: FloatingActionButton(
            elevation: 0,
            backgroundColor:
                state.index == 2 ? AppColors.secondary : AppColors.primary,
            // Outer ring color
            shape: const CircleBorder(),
            onPressed: () {
              homeCubit.updateIndex(2, context);
            },
            child: CircleAvatar(
              radius: 23.r,
              backgroundColor: AppColors.primary, // Inner circle color
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: Column(
                  children: [
                    AppAssets.svg.map.svg(
                      width: AppSize.sH16,
                      height: AppSize.sH16,
                      color: state.index == 2
                          ? AppColors.secondary
                          : AppColors.white,
                    ),
                    Text(
                      LocaleKeys.map,
                      style: const TextStyle().medium.s10.copyWith(
                            color: state.index == 2
                                ? AppColors.secondary
                                : AppColors.white,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: Container(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.r),
                topRight: Radius.circular(25.r),
              ),
              child: BottomAppBar(
                shape: const CircularNotchedRectangle(),
                notchMargin: 10.0,
                color: AppColors.primary,
                child: TabBar(
                  controller: homeCubit.tabController,
                  labelPadding: EdgeInsets.symmetric(
                    vertical: AppPadding.pH2,
                  ),
                  dividerColor: Colors.transparent,
                  indicatorColor: Colors.transparent,
                  // Removes the underline
                  onTap: (index) => homeCubit.updateIndex(index, context),
                  tabs: homeCubit.items.indexed
                      .map(
                        (item) => NavBarItemWidget(
                          item: item.$2, // item
                          index: item.$1, // index
                          currentIndex: state.index,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
          body: homeCubit.items[state.index].page,
        );
      },
    );
  }
}
