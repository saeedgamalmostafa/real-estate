part of '../imports/presentaion_imports.dart';

class AddPropertyBottomSheet extends StatelessWidget {
  const AddPropertyBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.sp),
      child: Column(
        spacing: 14.sp,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            height: 40.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.primary),
            child: Center(
              child: Text(
                LocaleKeys.addProperty,
                style: const TextStyle(color: AppColors.white).medium,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20.sp,
            children: [
              ToolWidget(
                icon: AppAssets.svg.copy.svg(
                    colorFilter: const ColorFilter.mode(
                        AppColors.primary, BlendMode.srcIn)),
                title: LocaleKeys.pasteLink,
                onTap: () => showModalBottomSheet(
                  context: context,
                  builder: (context) => UrlPasteBottomSheet(
                      onLocationSelected: (passedLocation) =>
                          Go.to(AddPropertyScreen(location: passedLocation))),
                ),
              ),
              ToolWidget(
                icon: AppAssets.svg.phone.svg(
                    colorFilter: const ColorFilter.mode(
                        AppColors.primary, BlendMode.srcIn)),
                title: LocaleKeys.manualAddition,
                onTap: () {
                  if (UserCubit.instance.isUserLoggedIn) {
                    Go.back();
                    Go.to(const AddPropertyScreen());
                  } else {
                    loginRequiredDialog(context);
                  }
                },
              ),
              ToolWidget(
                icon: AppAssets.svg.share.svg(
                    colorFilter: const ColorFilter.mode(
                        AppColors.primary, BlendMode.srcIn)),
                title: LocaleKeys.redirectedLink,
                onTap: () => Go.to(const ConvertedLinksScreen()),
              ),
            ],
          ),
          CircleAvatar(
            backgroundColor: AppColors.primary,
            radius: 26.r,
            child: Icon(
              Icons.close,
              color: AppColors.white,
              size: 20.sp,
            ),
          ).onClick(() => Go.back())
        ],
      ),
    );
  }
}

class ToolWidget extends StatelessWidget {
  final Function() onTap;
  final Widget icon;
  final String title;

  const ToolWidget(
      {super.key,
      required this.icon,
      required this.title,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(10.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r), color: Colors.white),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 16.sp,
          children: [
            icon,
            Text(
              textAlign: TextAlign.center,
              title,
              style: const TextStyle().bold.setPrimaryColor,
            )
          ],
        ),
      ).onClick(onTap),
    );
  }
}
