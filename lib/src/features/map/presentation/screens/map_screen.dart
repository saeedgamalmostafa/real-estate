part of '../imports/presentaion_imports.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MapCubit(getAllPropertiesUseCase: sl(), getEstateUseCase: sl())
            ..init(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: const PropertiesAppBarFilterMap(),
        body: BlocBuilder<MapCubit, MapState>(
          builder: (context, state) {
            final cubit = context.read<MapCubit>();
            return Stack(
              children: [
                Stack(
                  children: [
                    GoogleMap(
                      initialCameraPosition: cubit.initialCamera,
                      myLocationEnabled: false,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      onMapCreated: (c) => cubit.controller = c,
                      markers: state.markers,
                      onTap: (_) {
                        // Handle single tap if needed
                      },
                      onLongPress: (latLng) {
                        cubit.handleMapDoubleTap(latLng);
                      },
                    ),
                    if (cubit.selectedLocation != null)
                      Positioned(
                        bottom: 40,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Text(
                                //   '${cubit.selectedLocation!.latitude.toStringAsFixed(6)}, ${cubit.selectedLocation!.longitude.toStringAsFixed(6)}',
                                //   style: const TextStyle(
                                //     fontSize: 14,
                                //     fontWeight: FontWeight.w500,
                                //   ),
                                // ),
                                // const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () => Go.to(AddPropertyScreen(
                                      location: cubit.selectedLocation)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                  ),
                                  child: Text(LocaleKeys.addProperty,
                                      style: const TextStyle()
                                          .medium
                                          .setBlackColor
                                          .s14
                                          .copyWith(color: AppColors.white)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                LeftDock(
                  onBell: () {
                    Go.to(const NotificationScreen());
                  },
                  onAdd: () {
                    context.showSheet(
                        backgroundColor: AppColors.darkGreen,
                        child: const AddPropertyBottomSheet());
                  },
                  onCalculator: () async {
                    if (Platform.isAndroid) {
                      await _launchAndroidCalculator(context);
                    } else if (Platform.isIOS) {
                      await _launchIOSCalculator(context);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _launchAndroidCalculator(BuildContext context) async {
    // A list of common calculator package names
    const List<String> packageNames = [
      'com.google.android.calculator', // Google Calculator
      'com.sec.android.app.popupcalculator', // Samsung Calculator
      'com.oneplus.calculator', // OnePlus Calculator
      'com.miui.calculator', // Xiaomi Calculator
      'com.coloros.calculator', // Oppo/Realme Calculator
      'com.vivo.calculator', // Vivo Calculator
      'com.motorola.calculator', // Motorola Calculator
      'com.asus.calculator', // ASUS Calculator
      'com.android.calculator2', // AOSP/Older Android
      // Add any others you find
    ];

    for (final packageName in packageNames) {
      try {
        final intent = AndroidIntent(
          action: 'action_main',
          category: 'android.intent.category.LAUNCHER',
          package: packageName,
        );
        await intent.launch();
        // If launch is successful, exit the function
        return;
      } catch (e) {
        // This package is not installed, continue to the next one
        print('Could not launch $packageName: $e');
      }
    }

    // If the loop completes without returning, no calculator was found
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocaleKeys.couldNotFindACalculatorApp)),
    );
  }

  Future<void> _launchIOSCalculator(BuildContext context) async {
    // For iOS, try the 'calshow:' scheme
    final Uri url = Uri(scheme: 'calshow');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleKeys.couldNotFindACalculatorApp)),
      );
    }
  }
}

/// Generate a custom speech-bubble price marker as bytes for BitmapDescriptor.

Future<Uint8List> buildPriceMarkerBitmap({
  required String title,
  required Color color, // fill (green)
  required IconData icon, // e.g. Icons.weekend_rounded
  Color borderColor = const Color(0xFF2C3E99), // dark blue stroke
  String pricePrefix = '',
}) async {
  // ---- Layout constants (tweak if you want it bigger/smaller) ----
  const double fontSize = 38;
  const double iconSize = 40;
  const double padX = 24;
  const double padY = 14;
  const double gap = 16;
  const double radius = 18;
  const double tailWidth = 26;
  const double tailHeight = 22;
  const double strokeWidth = 3;

  // Price text
  final textPainter = TextPainter(
    text: TextSpan(
      text: '$pricePrefix $title',
      style: const TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    textDirection: TextDirection.ltr,
    maxLines: 1,
  )..layout();

  // Size of the bubble (without tail)
  final double contentWidth = textPainter.width + gap + iconSize;
  final double bubbleWidth = contentWidth + padX * 2;
  final double bubbleHeight = textPainter.height + padY * 2;

  // Canvas size (include tail)
  final double w = bubbleWidth + strokeWidth; // a bit of room for the stroke
  final double h = bubbleHeight + tailHeight + strokeWidth;

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, w, h));

  // Bubble rect (leave half stroke inside)
  final Rect bubbleRect = Rect.fromLTWH(
    strokeWidth / 2,
    strokeWidth / 2,
    bubbleWidth,
    bubbleHeight,
  );

  // Path = rounded bubble + tail
  final path = Path()
    ..addRRect(
        RRect.fromRectAndRadius(bubbleRect, const Radius.circular(radius)));

  // Tail centered a bit to the left (like screenshot)
  final double tailCenterX =
      bubbleRect.left + 70; // move this if you want the tail elsewhere
  path
    ..moveTo(tailCenterX - tailWidth / 2, bubbleRect.bottom)
    ..lineTo(tailCenterX, bubbleRect.bottom + tailHeight)
    ..lineTo(tailCenterX + tailWidth / 2, bubbleRect.bottom)
    ..close();

  // Fill
  final fill = Paint()
    ..isAntiAlias = true
    ..color = color;
  canvas.drawPath(path, fill);

  // Stroke/outline
  final stroke = Paint()
    ..isAntiAlias = true
    ..style = PaintingStyle.stroke
    ..strokeWidth = strokeWidth
    ..color = borderColor
    ..strokeJoin = StrokeJoin.round;
  canvas.drawPath(path, stroke);

  // ---- Content: price (left) + icon (right) ----
  final double contentStartX = bubbleRect.left + padX;
  final double centerY = bubbleRect.top + bubbleHeight / 2;

  // Price
  final priceOffset = Offset(
    contentStartX,
    centerY - textPainter.height / 2,
  );
  textPainter.paint(canvas, priceOffset);

  // Icon
  final iconPainter = TextPainter(
    text: TextSpan(
      text: String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontSize: iconSize,
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        color: Colors.white,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  final iconOffset = Offset(
    contentStartX + textPainter.width + gap,
    centerY - iconPainter.height / 2,
  );
  iconPainter.paint(canvas, iconOffset);

  // Finish
  final picture = recorder.endRecording();
  final image = await picture.toImage(w.ceil(), h.ceil());
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  return bytes!.buffer.asUint8List();
}

class LeftDock extends StatelessWidget {
  const LeftDock({
    super.key,
    this.onAdd,
    this.onBell,
    this.onCalculator,
  });

  final VoidCallback? onAdd;
  final VoidCallback? onBell;
  final VoidCallback? onCalculator;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 0, top: 0, bottom: 24),
        width: 46.w,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            _dockBtn(AppAssets.svg.add.svg(), onAdd),
            const SizedBox(height: 12),
            _dockBtn(AppAssets.icons.notfy.image(), onBell),
            const SizedBox(height: 12),
            _dockBtn(AppAssets.svg.calc.svg(), onCalculator),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _dockBtn(Widget icon, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 30.h,
        width: 36.w,
        child: icon,
      ),
    );
  }
}
//
// class MapAppBar extends StatelessWidget implements PreferredSizeWidget {
//   const MapAppBar({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 200.h,
//       color: AppColors.appBarBackground,
//       child: const MapAppBarBody(),
//     );
//   }
//
//   @override
//   Size get preferredSize => Size.fromHeight(200.h);
// }
//
// class MapAppBarBody extends StatelessWidget {
//   const MapAppBarBody({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.bottomCenter,
//       child: Column(
//         spacing: 10.h,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           AppSize.sH20.szH,
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 AppAssets.images.logo2.image(height: 50.h, width: 80.w,color: AppColors.primary),
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 14.w),
//                     child: Text(
//                       maxLines: 1,
//                       textAlign: TextAlign.center,
//                       UserCubit.instance.user.name ?? '',
//                       style: TextStyle(
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.primary,
//                       ).clip,
//                     ),
//                   ),
//                 ),
//                 CircleAvatar(
//                   radius: 25.r,
//                   child: CachedImage(
//                     borderColor: AppColors.primary,
//                     borderWidth: 2,
//                     borderRadius: BorderRadius.circular(30.r),
//                     url: UserCubit.instance.user.imgUrl ?? '',
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             child: Row(
//               textDirection: mat.TextDirection.rtl,
//               children: [
//                 Expanded(
//                   flex: 3,
//                   child: Container(
//                     height: 42.h,
//                     decoration: BoxDecoration(
//                       color: AppColors.white,
//                       borderRadius: BorderRadius.only(
//                         topRight: Radius.circular(10.r),
//                         bottomRight: Radius.circular(10.r),
//                       ),
//                     ),
//                     child: DefaultTextField(
//                       title: LocaleKeys.search,
//                       hasBorderRadius: false,
//                       borderColor: Colors.transparent,
//                       controller: TextEditingController(),
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: Container(
//                     height: 40.h,
//                     decoration: BoxDecoration(
//                       color: AppColors.primary,
//                       borderRadius: BorderRadius.only(
//                         topLeft: Radius.circular(10.r),
//                         bottomLeft: Radius.circular(10.r),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Icon(
//                           Icons.search,
//                           color: AppColors.white,
//                           size: 20,
//                         ),
//                         Text(
//                           LocaleKeys.search,
//                           style: TextStyle(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.bold,
//                             color: AppColors.white,
//                           ).clip,
//                         ),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//           const FilterChipsBar(),
//           AppSize.sH4.szH,
//         ],
//       ),
//     );
//   }
// }
//
// class FilterChipsBar extends StatefulWidget {
//   const FilterChipsBar({super.key});
//
//   @override
//   State<FilterChipsBar> createState() => _FilterChipsBarState();
// }
//
// class _FilterChipsBarState extends State<FilterChipsBar> {
//   int selectedIndex = 0;
//
//   final List<String> filters = [
//     'فلل',
//     'شقق',
//     'شقق',
//     'ابراج سكنية',
//     'اراضي زراعية',
//     'شقق',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 34.h,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: filters.length,
//         separatorBuilder: (_, __) => SizedBox(width: 8.w),
//         padding: EdgeInsets.symmetric(horizontal: 8.w),
//         itemBuilder: (context, index) {
//           final isSelected = selectedIndex == index;
//           return GestureDetector(
//             onTap: () {
//               setState(() {
//                 selectedIndex = index;
//               });
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//               decoration: BoxDecoration(
//                 color: isSelected ? AppColors.primary : Colors.white,
//                 border: Border.all(color: AppColors.primary),
//                 borderRadius: BorderRadius.circular(10.r),
//               ),
//               child: Center(
//                 child: Text(
//                   filters[index],
//                   style: TextStyle(
//                     color: isSelected ? Colors.white : AppColors.primary,
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
