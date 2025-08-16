part of '../imports/presentaion_imports.dart';

class RealEstateBody extends StatelessWidget {
  const RealEstateBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(bottom: 20.h),
      children: List.generate(10, (index) => const PropertyCardWidget()),
    );
  }
}

class PropertyCardWidget extends StatelessWidget {
  const PropertyCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
              color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Stack(
            children: [
              CachedImage(
                  height: 120.h,
                  url:
                      'https://images.unsplash.com/photo-1600585154526-990dced4db0d?q=80&w=1200'),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    spacing: 6,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.maps_home_work_rounded,
                          color: Colors.white, size: 16),
                      Text('فلل',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Row(
                      spacing: 4,
                      children: [
                        Text(
                          'عمارة سكنية',
                          style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 16),
                        ),
                        Icon(Icons.home_work_outlined,
                            color: AppColors.primary, size: 20)
                      ],
                    ),
                    const Spacer(),
                    Row(
                      spacing: 4.sp,
                      children: [
                        Text('4.3',
                            style: TextStyle(
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w600)),
                        const Icon(Icons.star,
                            color: Color(0xFFFFC107), size: 16),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // Price
                Row(
                  spacing: 4.sp,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('﷼',
                        style: const TextStyle(
                          color: AppColors.primary,
                        ).s16),
                    Text('953.365.21',
                        style: const TextStyle(
                          color: AppColors.primary,
                        ).medium.s18.bold),
                  ],
                ),

                const SizedBox(height: 10),

                // Specs
                Row(
                  spacing: 10.sp,
                  children: [
                    _Spec(icon: Icons.square_foot, text: '350 متر'),
                    _Spec(icon: Icons.weekend, text: 'صالة 1'),
                    _Spec(icon: Icons.bed, text: 'غرف 5'),
                  ],
                ),

                const SizedBox(height: 12),

                // Details button (left) + address (right)
                Row(
                  children: [
                    LoadingButton(
                      borderRadius: 20.r,
                      height: 35.h,
                      width: 100.w,
                      onTap: () {
                        Go.to(const RealEsateDetailsScreen());
                      },
                      title: LocaleKeys.details,
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.place, size: 18, color: Colors.grey),
                          Expanded(
                            child: Text(
                                textAlign: TextAlign.right,
                                'شارع اsdkfjl;sajdf;ljsldjfلمدينة المنورة',
                                style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Spec extends StatelessWidget {
  const _Spec({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade500),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(color: Colors.grey.shade500).medium),
      ],
    );
  }
}
