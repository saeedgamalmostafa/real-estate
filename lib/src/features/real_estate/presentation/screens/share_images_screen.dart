part of '../imports/presentaion_imports.dart';

class ShareImagesScreen extends StatefulWidget {
  const ShareImagesScreen({super.key});

  @override
  State<ShareImagesScreen> createState() => _ShareImagesScreenState();
}

class _ShareImagesScreenState extends State<ShareImagesScreen> {
  final List<String> _urls = const [
    'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?q=80&w=1200',
    'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?q=80&w=1200',
    'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?q=80&w=1200',
    'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?q=80&w=1200',
    'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?q=80&w=1200',
    'https://images.unsplash.com/photo-1519710164239-da123dc03ef4?q=80&w=1200',
  ];

  bool _selectMode = true;
  final Set<int> _selected = {};

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.textDirectionReversed,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          toolbarHeight: 200.h,
          automaticallyImplyLeading: false,
          flexibleSpace: Stack(
            fit: StackFit.expand,
            children: [
              // Header image
              ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                ),
                child: CachedImage(url: _urls.first),
              ),

              Positioned(
                top: MediaQuery.of(context).padding.top + 10,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => setState(() => _selectMode = !_selectMode),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(18.r),
                        ),
                        child: Text(
                            _selectMode
                                ? LocaleKeys.cancel
                                : LocaleKeys.selecet,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.w, vertical: 8.h),
                            child: AppAssets.svg.arrowBack
                                .svg(matchTextDirection: true))
                        .onClick(() => Go.back()),
                  ],
                ),
              ),

              Positioned(
                right: 12,
                bottom: 10,
                child: WatchImagesWidget(imagesLentgh: _urls.length),
              ),
            ],
          ),
        ),

        body: Stack(
          children: [
            // Scrollable content
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
              child: _buildGrid(),
            ),
          ],
        ),

        // Bottom share button
        bottomNavigationBar: SafeArea(
          child: LoadingButton(onTap: () {}, title: LocaleKeys.share),
        ),
      ),
    );
  }

  Widget _buildGrid() {
    // two columns
    return GridView.builder(
      itemCount: _urls.length - 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 16 / 10,
      ),
      itemBuilder: (context, i) {
        final index = i + 1; // shift because 0 used for header
        final selected = _selected.contains(index);

        return Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedImage(
                url: _urls[index],
                fit: BoxFit.cover,
              ),
            ).onClick(() {
              Go.to(FullScreenImageViewer(imageUrls: _urls, imageIndex: index));
            }),

            // top-left check
            if (selected)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 6)
                    ],
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 18),
                ).onClick(() {
                  if (!_selectMode) return;
                  setState(() {
                    selected ? _selected.remove(index) : _selected.add(index);
                  });
                }),
              ),
            if (!selected && _selectMode)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ).onClick(() {
                  if (!_selectMode) return;
                  setState(() {
                    selected ? _selected.remove(index) : _selected.add(index);
                  });
                }),
              )
          ],
        );
      },
    );
  }
}
