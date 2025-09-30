part of '../imports/presentaion_imports.dart';

class RealEsateDetailsScreen extends StatelessWidget {
  const RealEsateDetailsScreen({super.key, required this.property});

  final PropertyDetailsModel property;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = RealEstateCubit(
          getAllPropertiesUseCase: sl(),
          getEstateUseCase: sl(),
          getDeedTypesUseCase: sl(),
          getEntranceTypesUseCase: sl(),
          getEstatTypeLookupUseCase: sl(),
          getRegionsUseCase: sl(),
          getCitiesUseCase: sl(),
          getNeighborhoodsUseCase: sl(),
          addPropertyUseCase: sl(),
          updateApartmentUseCase: sl(),
        );
        // Initialize cubit with property data
        cubit.init(property: property);
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          toolbarHeight: 200.h,
          iconTheme: const IconThemeData(color: Colors.black),
          flexibleSpace: Stack(
            children: [
              GalleryCollage(property: property),
              Positioned(
                top: MediaQuery.of(context).padding.top + 8, // below status bar
                child: Directionality(
                  textDirection: context.textDirectionReversed,
                  child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 25.w, vertical: 8.h),
                          child: AppAssets.svg.arrowBack
                              .svg(matchTextDirection: true))
                      .onClick(() => Go.back()),
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: RealEstateDetailsBody(property: property),
            ),
          ],
        ),
      ),
    );
  }
}

class GalleryCollage extends StatelessWidget {
  const GalleryCollage({super.key, required this.property});

  final PropertyDetailsModel property;

  @override
  Widget build(BuildContext context) {
    // 6 static images to match the mock
    final List<String> urls = property.imgList ?? [];

    return Directionality(
      textDirection: context.textDirectionReversed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            GridView.builder(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 2,
                crossAxisSpacing: 2,
              ),
              itemCount: urls.length,
              itemBuilder: (_, i) =>
                  CachedImage(url: urls[i % urls.length]).onClick(() {
                Go.to(FullScreenImageViewer(
                  imageUrls: urls,
                  imageIndex: i,
                ));
              }),
            ),

            // Left floating actions
            Positioned(
              left: 8,
              top: 150,
              bottom: 0,
              child: BlocBuilder<RealEstateCubit, RealEstateState>(
                  builder: (context, state) {
                return Row(
                  spacing: 8.sp,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SquareFab(
                      icon: Icons.share_outlined,
                      iconColor: const Color(0xFF4169E1),
                      onTap: () {
                        Go.to(ShareImagesScreen(
                          property: property,
                        ));
                      },
                    ),
                    SquareFab(
                      icon: Icons.delete_outline,
                      iconColor: const Color(0xFFDB3B2E),
                      onTap: () {}, // TODO: delete
                    ),
                    SquareFab(
                      icon: Icons.edit,
                      iconColor: state.isEditMode ? Colors.green : Colors.grey,
                      onTap: () {
                        context
                            .read<RealEstateCubit>()
                            .toggleEditMode(!state.isEditMode);
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                );
              }),
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: WatchImagesWidget(
                imagesLentgh: urls.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WatchImagesWidget extends StatelessWidget {
  final int imagesLentgh;

  const WatchImagesWidget({
    super.key,
    required this.imagesLentgh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(50),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        spacing: 6.sp,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.photo_library_outlined,
              color: Colors.white, size: 18),
          Text(
            LocaleKeys.watchImages,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w600),
          ),
          Text(
            imagesLentgh.toString(),
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class SquareFab extends StatelessWidget {
  const SquareFab({
    super.key,
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12.r),
      elevation: 3,
      shadowColor: Colors.black26,
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: SizedBox(
          width: 40.w,
          height: 40.h,
          child: Icon(icon, color: iconColor, size: 20),
        ),
      ),
    );
  }
}

class FullScreenImageViewer extends StatefulWidget {
  final List<String> imageUrls;
  final int imageIndex;

  const FullScreenImageViewer({
    super.key,
    required this.imageUrls,
    this.imageIndex = 0,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late int currentIndex;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.imageIndex.clamp(0, widget.imageUrls.length - 1);
    _pageController = PageController(initialPage: currentIndex);

    // Precache current + neighbors after first frame
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _precacheAround(currentIndex));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _precacheAround(int index) {
    for (final i in [index - 1, index, index + 1]) {
      if (i >= 0 && i < widget.imageUrls.length) {
        final provider = CachedNetworkImageProvider(widget.imageUrls[i]);
        precacheImage(provider, context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PhotoViewGallery.builder(
            itemCount: widget.imageUrls.length,
            pageController: _pageController,
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            onPageChanged: (val) {
              setState(() => currentIndex = val);
              _precacheAround(val); // keep neighbors warm
            },
            builder: (context, index) {
              final url = widget.imageUrls[index];

              // Optional: limit decoded size (saves memory/bandwidth on huge images)
              final provider = CachedNetworkImageProvider(url);
              // final provider = ResizeImage(CachedNetworkImageProvider(url), width: 1600);

              return PhotoViewGalleryPageOptions(
                imageProvider: provider,
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 2.5,
                errorBuilder: (ctx, error, stack) => const Center(
                  child:
                      Icon(Icons.broken_image, color: Colors.white70, size: 48),
                ),
              );
            },
            loadingBuilder: (context, event) => const Center(
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white),
            ),
          ),

          // Close button
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 12,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 28),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),

          // Index
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${currentIndex + 1}/${widget.imageUrls.length}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
