part of '../imports/presentaion_imports.dart';

class MapCubit extends Cubit<MapState> {
  MapCubit() : super(MapState.initial()) {
    load();
  }

  GoogleMapController? controller;

  final initialCamera = const CameraPosition(
    target: LatLng(21.543333, 39.172779), // Jeddah-ish
    zoom: 8,
  );

  Future<void> load() async {
    emit(state.copyWith(status: BaseStatus.loading));

    try {
      // Example seed data (Jeddah/Makkah area)
      final items = <MapListing>[
        const MapListing(
          id: '1',
          lat: 21.543333, lng: 39.172779, price: 95450,
          color: Color(0xFF2BB673), icon: Icons.weekend_rounded, // green
        ),
        const MapListing(
          id: '2',
          lat: 21.489, lng: 39.182, price: 95450,
          color: Color(0xFFE74C3C), icon: Icons.weekend_rounded, // red
        ),
        const MapListing(
          id: '3',
          lat: 21.425, lng: 39.825, price: 95450,
          color: Color(0xFF3498DB), icon: Icons.weekend_rounded, // blue
        ),
        const MapListing(
          id: '4',
          lat: 21.35, lng: 39.85, price: 95450,
          color: Color(0xFFF1C40F), icon: Icons.weekend_rounded, // yellow
        ),
        const MapListing(
          id: '5',
          lat: 21.6, lng: 39.6, price: 95450,
          color: Color(0xFF8E44AD), icon: Icons.weekend_rounded, // purple
        ),
        const MapListing(
          id: '6',
          lat: 21.42, lng: 39.48, price: 95450,
          color: Color(0xFF7F8C8D), icon: Icons.weekend_rounded, // grey
        ),
      ];

      final markers = <Marker>{};

      // Generate bitmap for each item
      for (final item in items) {
        final bmp = await buildPriceMarkerBitmap(
          price: item.price,
          color: item.color,
          icon: item.icon,
          pricePrefix: '﷼', // SAR sign (or 'ر.س')
        );

        markers.add(
          Marker(
            markerId: MarkerId(item.id),
            position: LatLng(item.lat, item.lng),
            // ignore: deprecated_member_use
            icon: BitmapDescriptor.fromBytes(bmp),
            anchor: const Offset(0.5, 1.0), // tip of bubble points to LatLng
            onTap: () {
              // TODO: show bottom sheet/details if needed
            },
          ),
        );
      }

      emit(state.copyWith(status: BaseStatus.success, markers: markers));
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.error, error: e.toString()));
    }
  }
}

class MapListing {
  final String id;
  final double lat;
  final double lng;
  final int price; // e.g., 95450
  final Color color; // marker color
  final IconData icon; // e.g., Icons.weekend_rounded

  const MapListing({
    required this.id,
    required this.lat,
    required this.lng,
    required this.price,
    required this.color,
    required this.icon,
  });
}
