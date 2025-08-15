part of '../imports/presentaion_imports.dart';

class RealEstateState extends Equatable {
  final BaseStatus status;

  const RealEstateState({
    this.status = BaseStatus.initial,
  });

  RealEstateState copyWith({
    BaseStatus? status,
    Set<Marker>? markers,
    String? error,
  }) {
    return RealEstateState(
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [status];

  factory RealEstateState.initial() => const RealEstateState();
}
