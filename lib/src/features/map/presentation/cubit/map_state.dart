part of '../imports/presentaion_imports.dart';

class MapState extends Equatable {
  final BaseStatus status;
  final Set<Marker> markers;
  final String? error;

  const MapState({
    this.status = BaseStatus.initial,
    this.markers = const {},
    this.error,
  });

  MapState copyWith({
    BaseStatus? status,
    Set<Marker>? markers,
    String? error,
  }) {
    return MapState(
      status: status ?? this.status,
      markers: markers ?? this.markers,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, markers, error];

  factory MapState.initial() => const MapState();
}
