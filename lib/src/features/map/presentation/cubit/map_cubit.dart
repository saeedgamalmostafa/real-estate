part of '../imports/presentaion_imports.dart';

class MapCubit extends Cubit<MapState> {
  MapCubit(
      {required this.getAllPropertiesUseCase, required this.getEstateUseCase})
      : super(MapState.initial());

  GoogleMapController? controller;
  final GetAllPropertiesUseCase getAllPropertiesUseCase;
  final GetEstateUseCase getEstateUseCase;

  init() async {
    await getAllProperties().then(
      (value) {
        load();
      },
    );
    loadEstates();
  }

  Future<void> getAllProperties() async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await getAllPropertiesUseCase(
        GetAllPropertiesUseCaseWithFilter(typeId: null));

    result.when(
      (data) {
        emit(state.copyWith(
          properties: data.data ?? [],
          status: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          status: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadEstates() async {
    emit(state.copyWith(estatesStatus: BaseStatus.loading));
    final result = await getEstateUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estateTypes: data.data ?? [],
          estatesStatus: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          estatesStatus: BaseStatus.error,
        ));
      },
    );
  }

  final initialCamera = const CameraPosition(
    target: LatLng(21.543333, 39.172779), // Jeddah-ish
    zoom: 8,
  );

  LatLng? _selectedLocation;
  LatLng? get selectedLocation => _selectedLocation;

  void handleMapDoubleTap(LatLng position) {
    _selectedLocation = position;
    
    // Create a custom marker ID
    final markerId = MarkerId('selected_location_${position.latitude}_${position.longitude}');
    
    // Create a new marker
    final marker = Marker(
      markerId: markerId,
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      infoWindow: InfoWindow(
        title: 'Selected Location',
        snippet: '${position.latitude.toStringAsFixed(6)}, ${position.longitude.toStringAsFixed(6)}',
        onTap: () {
          // Handle marker tap if needed
        },
      ),
    );
    
    // Update state with the new marker
    emit(state.copyWith(
      markers: {marker},
    ));
  }

  Future<void> load() async {
    emit(state.copyWith(status: BaseStatus.loading));

    try {
      // Example seed data (Jeddah/Makkah area)
      // final testItems = <MapListing>[
      //   const MapListing(
      //     id: '1',
      //     lat: 21.543333,
      //     lng: 39.172779,
      //     price: 95450,
      //     color: Color(0xFF2BB673),
      //     icon: Icons.weekend_rounded, // green
      //   ),
      //   const MapListing(
      //     id: '2',
      //     lat: 21.489,
      //     lng: 39.182,
      //     price: 95450,
      //     color: Color(0xFFE74C3C),
      //     icon: Icons.weekend_rounded, // red
      //   ),
      //   const MapListing(
      //     id: '3',
      //     lat: 21.425,
      //     lng: 39.825,
      //     price: 95450,
      //     color: Color(0xFF3498DB),
      //     icon: Icons.weekend_rounded, // blue
      //   ),
      //   const MapListing(
      //     id: '4',
      //     lat: 21.35,
      //     lng: 39.85,
      //     price: 95450,
      //     color: Color(0xFFF1C40F),
      //     icon: Icons.weekend_rounded, // yellow
      //   ),
      //   const MapListing(
      //     id: '5',
      //     lat: 21.6,
      //     lng: 39.6,
      //     price: 95450,
      //     color: Color(0xFF8E44AD),
      //     icon: Icons.weekend_rounded, // purple
      //   ),
      //   const MapListing(
      //     id: '6',
      //     lat: 21.42,
      //     lng: 39.48,
      //     price: 95450,
      //     color: Color(0xFF7F8C8D),
      //     icon: Icons.weekend_rounded, // grey
      //   ),
      // ];
      if (kDebugMode) {
        print("state.properties?.length ${state.properties?.length}");
      }
      final items = List.generate(
        state.properties?.length ?? 0,
        (index) => MapListing(
          id: state.properties?[index].id.toString() ?? '',
          lat: state.properties?[index].lat?.toDouble() ?? 0,
          lng: state.properties?[index].lng?.toDouble() ?? 0,
          title: state.properties?[index].title ?? "",
          color: hexToColor(state.properties?[index].colorCode ?? "#000000"),
          icon: Icons.weekend_rounded, // green
        ),
      );

      final markers = <Marker>{};

      // Generate bitmap for each item
      for (final item in items) {
        final bmp = await buildPriceMarkerBitmap(
          title: item.title,
          color: item.color,
          icon: item.icon,
          pricePrefix: '', // SAR sign (or 'ر.س')
        );

        markers.add(
          Marker(
            markerId: MarkerId(item.id),
            position: LatLng(item.lat, item.lng),
            // ignore: deprecated_member_use
            icon: BitmapDescriptor.fromBytes(bmp),
            anchor: const Offset(0.5, 1.0),
            // tip of bubble points to LatLng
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

  final List<Color> markerColors = const [
    Color(0xFF2BB673), // green
    Color(0xFFE74C3C), // red
    Color(0xFF3498DB), // blue
    Color(0xFFF1C40F), // yellow
    Color(0xFF8E44AD), // purple
    Color(0xFF7F8C8D), // grey
  ];

  Color getRandomColor() {
    final random = Random();
    return markerColors[random.nextInt(markerColors.length)];
  }
}

class MapListing {
  final String id;
  final double lat;
  final double lng;
  final String title; // e.g., 95450
  final Color color; // marker color
  final IconData icon; // e.g., Icons.weekend_rounded

  const MapListing({
    required this.id,
    required this.lat,
    required this.lng,
    required this.title,
    required this.color,
    required this.icon,
  });
}
Color hexToColor(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) {
    buffer.write('ff'); // Add full opacity if not present
  }
  buffer.write(hexString.replaceFirst('#', ''));

  return Color(int.parse(buffer.toString(), radix: 16));
}

// Extension method for easier usage
extension HexColor on String {
  Color toColor() {
    return hexToColor(this);
  }
}