part of '../imports/presentaion_imports.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;

  static const _initialCamera = CameraPosition(
    target: LatLng(21.543333, 39.172779), // Jeddah-ish
    zoom: 8,
  );

  @override
  void initState() {
    super.initState();

    // Kick off loading once
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MapCubit(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: const MapAppBar(),
        body: BlocBuilder<MapCubit, MapState>(
          builder: (context, state) {
            return Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: _initialCamera,
                  myLocationEnabled: false,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  onMapCreated: (c) => _controller = c,
                  markers: state.markers,
                ),
                const LeftDock(
                    // Hook actions here if needed
                    ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Generate a custom speech-bubble price marker as bytes for BitmapDescriptor.
Future<Uint8List> buildPriceMarkerBitmap({
  required int price,
  required Color color,
  required IconData icon,
  String pricePrefix = '',
  bool rtl = false,
}) async {
  const double padding = 16;
  const double textSize = 40; // bigger text
  const double iconSize = 40; // bigger icon
  const double radius = 12;

  final textPainter = TextPainter(
    textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
    text: TextSpan(
      text: '$pricePrefix $price',
      style: TextStyle(
        fontSize: textSize,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  )..layout();

  final double width = textPainter.width + iconSize + (padding * 2);
  final double height = textPainter.height + (padding * 1.5);

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  // Draw bubble background
  final paint = Paint()..color = color;
  final rRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(0, 0, width, height),
    Radius.circular(radius),
  );
  canvas.drawRRect(rRect, paint);

  // Draw price text
  textPainter.paint(canvas, Offset(padding, (height - textPainter.height) / 2));

  // Draw icon
  final iconPainter = TextPainter(
    textDirection: TextDirection.ltr,
    text: TextSpan(
      text: String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontSize: iconSize,
        fontFamily: icon.fontFamily,
        color: Colors.white,
      ),
    ),
  )..layout();
  iconPainter.paint(
      canvas, Offset(width - iconSize - padding / 2, (height - iconSize) / 2));

  final picture = recorder.endRecording();
  final img = await picture.toImage(width.toInt(), height.toInt());
  final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
  return byteData!.buffer.asUint8List();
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
        margin: const EdgeInsets.only(left: 8, top: 24, bottom: 24),
        width: 46,
        decoration: BoxDecoration(
          color: const Color(0xFF193A7A),
          borderRadius: BorderRadius.circular(12),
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
            _dockBtn(Icons.add, onAdd),
            const SizedBox(height: 12),
            _dockBtn(Icons.notifications, onBell),
            const SizedBox(height: 12),
            _dockBtn(Icons.calculate, onCalculator),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _dockBtn(IconData icon, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 36,
        width: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF193A7A), size: 20),
      ),
    );
  }
}

class MapAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MapAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      color: AppColors.appBarBackground,
      child: const MapAppBarBody(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(200.h);
}

class MapAppBarBody extends StatelessWidget {
  const MapAppBarBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
                AppAssets.images.logo2.image(height: 40.h, width: 70.w),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    child: Text(
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      'Abdo',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ).clip,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 25.r,
                  child: CachedImage(
                    borderColor: AppColors.primary,
                    borderWidth: 2,
                    borderRadius: BorderRadius.circular(30.r),
                    url:
                        'https://t3.ftcdn.net/jpg/02/99/04/20/360_F_299042079_vGBD7wIlSeNl7vOevWHiL93G4koMM967.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              textDirection: mat.TextDirection.rtl,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 42.h,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10.r),
                        bottomRight: Radius.circular(10.r),
                      ),
                    ),
                    child: DefaultTextField(
                      title: LocaleKeys.search,
                      hasBorderRadius: false,
                      borderColor: Colors.transparent,
                      controller: TextEditingController(),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.r),
                        bottomLeft: Radius.circular(10.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.search,
                          color: AppColors.white,
                          size: 20,
                        ),
                        Text(
                          'ابحث',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ).clip,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          const FilterChipsBar(),
          AppSize.sH4.szH,
        ],
      ),
    );
  }
}

class FilterChipsBar extends StatefulWidget {
  const FilterChipsBar({super.key});

  @override
  State<FilterChipsBar> createState() => _FilterChipsBarState();
}

class _FilterChipsBarState extends State<FilterChipsBar> {
  int selectedIndex = 0;

  final List<String> filters = [
    'فلل',
    'شقق',
    'شقق',
    'ابراج سكنية',
    'اراضي زراعية',
    'شقق',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                border: Border.all(color: AppColors.primary),
                borderRadius: BorderRadius.circular(20.r),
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
    );
  }
}
