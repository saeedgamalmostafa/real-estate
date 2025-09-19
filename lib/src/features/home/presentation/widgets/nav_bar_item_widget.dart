part of '../imports/presentaion_imports.dart';

class NavBarItemWidget extends StatelessWidget {
  const NavBarItemWidget({
    super.key,
    this.padding,
    required this.item,
    required this.index,
    required this.currentIndex,
  });

  final EdgeInsetsGeometry? padding;
  final NavBarItemModel item;
  final int index;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    context.locale;

    if (padding != null) {
      return Padding(
        padding: padding!,
        child: _buildItem(context),
      );
    }
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Column(
          spacing: AppSize.sH4,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            item.activeIcon ?? const SizedBox.shrink(),
            Flexible(
              child: Text(
                item.title ?? '',
                style: const TextStyle().medium.s10.copyWith(
                      color: index == currentIndex
                          ? AppColors.secondary
                          : AppColors.white,
                    ),
              ),
            ),
          ],
        );
      },
    );
  }
}
