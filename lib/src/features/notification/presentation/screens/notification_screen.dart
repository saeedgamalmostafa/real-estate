part of '../imports/presentaion_imports.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationBodyWidget();
  }
}

class NotificationBodyWidget extends StatelessWidget {
  const NotificationBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CustomAppBar(),
        body: Stack(
          children: [
            ListView(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
              children:
                  List.generate(10, (index) => const NotificationItemWidget()),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 60.h),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: 50.w,
                  height: 50.h,
                  child: FloatingActionButton(
                    elevation: 1,
                    shape: const CircleBorder(),
                    onPressed: () {},
                    backgroundColor: AppColors.error,
                    child: Icon(
                      Icons.close,
                      color: AppColors.white,
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}

class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14.r,
              backgroundColor: AppColors.white,
              child: const Icon(
                Icons.notifications_rounded,
                color: AppColors.primary,
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(10.sp),
                child: SizedBox(
                  width: context.mediaQuery.size.width - 120.w,
                  child: Text(
                    maxLines: 3,
                    'This is a notification message',
                    style: const TextStyle().medium.ellipsis,
                  ),
                ),
              ),
            ),
            const Icon(
              Icons.delete,
              color: AppColors.error,
            )
          ],
        ),
      ),
    );
  }
}
