part of '../imports/presentaion_imports.dart';

class MapState extends Equatable {
  final BaseStatus status;
  final Set<Marker> markers;
  final String? error;
  List<PropertyDetailsModel>? properties;
  final List<DataModel> estateTypes;
  final BaseStatus estatesStatus;
  final int? typeId;

  MapState({
    this.status = BaseStatus.initial,
    this.markers = const {},
    this.error,
    this.properties,
    this.estatesStatus = BaseStatus.initial,
    this.typeId,
    this.estateTypes = const [],
  });

  MapState copyWith({
    BaseStatus? status,
    Set<Marker>? markers,
    String? error,
    List<PropertyDetailsModel>? properties,
    List<DataModel>? estateTypes,
    BaseStatus? estatesStatus,
    int? typeId,
  }) {
    return MapState(
      status: status ?? this.status,
      markers: markers ?? this.markers,
      error: error,
      properties: properties ?? this.properties,
      estateTypes: estateTypes ?? this.estateTypes,
      estatesStatus: estatesStatus ?? this.estatesStatus,
      typeId: typeId ?? this.typeId,
    );
  }

  @override
  List<Object?> get props => [
        status,
        markers,
        error,
        properties,
        estateTypes,
        estatesStatus,
        typeId,
      ];

  factory MapState.initial() => MapState();
}
