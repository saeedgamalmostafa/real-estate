part of '../imports/presentaion_imports.dart';

class HomeCubit extends Cubit<HomeState> {
  final int? index;

  HomeCubit({required TickerProvider vsync, this.index})
      : tabController =
            TabController(length: 5, vsync: vsync, initialIndex: index ?? 0),
        super(HomeState.initial(index));

  late TabController tabController;

  void updateIndex(int index, BuildContext context) {
    final isUserLoggedIn = UserCubit.instance.isUserLoggedIn;
    // if (!isUserLoggedIn) {
    //   switch (index) {
    //     case 1:
    //       showCustomDialog(context, child: const VisitorLoginDialogWidget());
    //       break;
    //     case 2:
    //       showCustomDialog(context, child: const VisitorLoginDialogWidget());
    //   }
    // }
    if (index == 1) {
      context.showSheet(
          backgroundColor: AppColors.darkGreen,
          child: const AddPropertyBottomSheet());
      return;
    } else if (index == 3) {
      return;
    }
    tabController.animateTo(index);
    emit(state.copyWith(index: index));
  }

  List<NavBarItemModel> get items => [
        NavBarItemModel(
          activeIcon: AppAssets.svg.realState2.svg(
            width: AppSize.sH20,
            height: AppSize.sH20,
            // ignore: deprecated_member_use_from_same_package
            color: state.index == 0 ? AppColors.secondary : AppColors.white,
          ),
          title: LocaleKeys.realEstate,
          page: const RealEstateScreen(),
        ),
        NavBarItemModel(
          activeIcon: AppAssets.svg.add.svg(
            width: AppSize.sH20,
            height: AppSize.sH20,
            color: state.index == 1 ? AppColors.secondary : AppColors.white,
          ),
          title: LocaleKeys.addProperty,
        ),
        NavBarItemModel(page: const MapScreen()),
        NavBarItemModel(
          activeIcon: AppAssets.svg.termsFile.svg(
            width: AppSize.sH20,
            height: AppSize.sH20,
            color: state.index == 3 ? AppColors.secondary : AppColors.white,
          ),
          title: LocaleKeys.reports,
          page: Container(),
        ),
        NavBarItemModel(
          activeIcon: AppAssets.icons.perosnGreen.image(
            width: AppSize.sH20,
            height: AppSize.sH20,
            color: state.index == 4 ? AppColors.secondary : AppColors.white,
          ),
          title: LocaleKeys.myAccount.tr(),
          page: const MoreScreen(),
        ),
      ];
}

class NavBarItemModel {
  final String? title;
  final Widget? activeIcon;
  final Widget? page;

  NavBarItemModel({
    this.title,
    this.activeIcon,
    this.page,
  });
}
