part of '../imports/presentaion_imports.dart';

class RealEstateBody extends StatelessWidget {
  const RealEstateBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RealEstateCubit, RealEstateState>(
      builder: (context, state) {
        return BaseStatusBuilder(
          baseStatus: state.status,
          onSuccess: (context) => state.properties.isNotEmpty ?? false
              ? ListView(
                  padding: EdgeInsets.only(bottom: 20.h),
                  children: List.generate(
                      state.properties.length,
                      (index) => PropertyCardWidget(
                            onDetailsTap: () {
                              Go.to(RealEsateDetailsScreen(property: state.properties[index]));
                            },
                            name: state.properties[index].title ?? "",
                            address: state.properties[index].regionLocalName ?? "",
                            area: state.properties[index].area.toString(),
                            // rating: state.properties[index].rating.toString(),
                            rooms: state.properties[index].apartmentCount
                                    ?.toInt() ??
                                0,
                            price: state.properties[index].price.toString(),
                            type: state.properties[index]
                                    .eStatTypeLookupLatinName ??
                                "",
                            image:
                                state.properties[index].stateImgsCollection ??
                                    "",
                          )),
                )
              : Center(
                  child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(
                      "assets/lottie/not_found.json",
                      height: 100.h,
                      repeat: false,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      LocaleKeys.noProperties,
                      style: const TextStyle(color: AppColors.black).medium.s18,
                    ),
                  ],
                )),
        );
      },
    );
  }
}

class PropertyCardWidget extends StatelessWidget {
  const PropertyCardWidget(
      {super.key,
      required this.image,
      required this.type,
      required this.price,
      required this.address,
      required this.name,
      // required this.rating,
      required this.rooms,
      required this.area,
      required this.onDetailsTap});

  final String image;
  final String type;
  final String price;
  final String address;
  final String name;
  // final String rating;
  final int rooms;
  final String area;
  final VoidCallback onDetailsTap;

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
              CachedImage(height: 120.h, url: image),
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
                  child: Row(
                    spacing: 6,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.maps_home_work_rounded,
                          color: Colors.white, size: 16),
                      Text(type,
                          style: const TextStyle(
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
                    Row(
                      spacing: 4,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 16),
                        ),
                        const Icon(Icons.home_work_outlined,
                            color: AppColors.primary, size: 20)
                      ],
                    ),
                    const Spacer(),
                    // Row(
                    //   spacing: 4.sp,
                    //   children: [
                    //     Text(rating.toString(),
                    //         style: TextStyle(
                    //             color: Colors.grey.shade700,
                    //             fontWeight: FontWeight.w600)),
                    //     const Icon(Icons.star,
                    //         color: Color(0xFFFFC107), size: 16),
                    //   ],
                    // ),
                  ],
                ),

                const SizedBox(height: 6),

                // Price
                Row(
                  spacing: 4.sp,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(price,
                        style: const TextStyle(
                          color: AppColors.primary,
                        ).medium.s18.bold),
                    Text(' ﷼',
                        style: const TextStyle(
                          color: AppColors.primary,
                        ).s16),
                  ],
                ),

                const SizedBox(height: 10),

                // Specs
                Row(
                  spacing: 10.sp,
                  children: [
                    _Spec(icon: Icons.square_foot, text: area.toString()),
                    // _Spec(icon: Icons.weekend, text: livingRooms.toString()),
                    _Spec(icon: Icons.bed, text: rooms.toString()),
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
                      onTap: onDetailsTap,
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
                                address,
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
