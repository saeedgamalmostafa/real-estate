part of '../imports/presentaion_imports.dart';

class PropertiesAppBarFilterMap extends StatelessWidget
    implements PreferredSizeWidget {
  const PropertiesAppBarFilterMap({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      color: AppColors.appBarBackground,
      child: const MapAppBarBodyMap(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(0.17.sh);
}

class MapAppBarBodyMap extends StatelessWidget {
  const MapAppBarBodyMap({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Column(
            spacing: 10.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppSize.sH20.szH,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                        radius: 25.r,
                        backgroundColor: Colors.transparent,
                        child: AppAssets.images.logo2.image(
                            height: 50.h,
                            width: 80.w,
                            color: AppColors.primary)),
                    Expanded(
                      child: Text(
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        UserCubit.instance.user.name ?? '',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ).clip,
                      ),
                    ),
                    CircleAvatar(
                      radius: 25.r,
                      child: CachedImage(
                        borderColor: AppColors.primary,
                        borderWidth: 2,
                        borderRadius: BorderRadius.circular(30.r),
                        url: UserCubit.instance.user.imgUrl ?? ConstantManager.userAvatar,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 20.w),
              //   child: Row(
              //     textDirection: mat.TextDirection.rtl,
              //     children: [
              //       Expanded(
              //         flex: 3,
              //         child: Container(
              //           height: 42.h,
              //           decoration: BoxDecoration(
              //             color: AppColors.white,
              //             borderRadius: BorderRadius.only(
              //               topRight: Radius.circular(10.r),
              //               bottomRight: Radius.circular(10.r),
              //             ),
              //           ),
              //           child: DefaultTextField(
              //             title: LocaleKeys.search,
              //             hasBorderRadius: false,
              //             borderColor: Colors.transparent,
              //             controller: TextEditingController(),
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         child: Container(
              //           height: 40.h,
              //           decoration: BoxDecoration(
              //             color: AppColors.primary,
              //             borderRadius: BorderRadius.only(
              //               topLeft: Radius.circular(10.r),
              //               bottomLeft: Radius.circular(10.r),
              //             ),
              //           ),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               Icon(
              //                 Icons.search,
              //                 color: AppColors.white,
              //                 size: 20.r,
              //               ),
              //               Text(
              //                 LocaleKeys.search,
              //                 style: TextStyle(
              //                   fontSize: 12.sp,
              //                   fontWeight: FontWeight.bold,
              //                   color: AppColors.white,
              //                 ).clip,
              //               ),
              //             ],
              //           ),
              //         ),
              //       )
              //     ],
              //   ),
              // ),
              const FilterChipsBarMap(),
              AppSize.sH4.szH,
            ],
          ),
        );
      },
    );
  }
}

class FilterChipsBarMap extends StatefulWidget {
  const FilterChipsBarMap({super.key});

  @override
  State<FilterChipsBarMap> createState() => _FilterChipsBarMapState();
}

class _FilterChipsBarMapState extends State<FilterChipsBarMap> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        final List<String> filters =
            state.estateTypes.map((e) => e.localName).toList();
        return BaseStatusBuilder(
          baseStatus: state.estatesStatus,
          onSuccess: (context) => SizedBox(
            height: 40.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              separatorBuilder: (_, __) => SizedBox(width: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    print("state.estateTypes[index].id");
                    print(state.estateTypes[index].id);
                    context
                        .read<MapCubit>()
                        .state
                        .copyWith(typeId: state.estateTypes[index].id);
                    context.read<MapCubit>().getAllProperties();
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : hexToColor(
                              state.estateTypes[index].colorCode ?? "#000000"),
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        filters[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.primary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
