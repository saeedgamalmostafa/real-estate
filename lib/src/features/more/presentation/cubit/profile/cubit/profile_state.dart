part of 'profile_cubit.dart';

class ProfileState extends Equatable {
  final List<File> files;
  final List<DataModel> cities;
  final BaseStatus baseStatus;
  final int selectedCityId;
  const ProfileState({
    this.baseStatus = BaseStatus.initial,
    this.files = const [],
    this.cities = const [],
    this.selectedCityId = 0,
  });

  ProfileState copyWith({
    BaseStatus? baseStatus,
    List<DataModel>? cities,
    List<File>? files,
    int? selectedCityId,
  }) {
    return ProfileState(
      selectedCityId: selectedCityId ?? this.selectedCityId,
      baseStatus: baseStatus ?? this.baseStatus,
      cities: cities ?? this.cities,
      files: files ?? this.files,
    );
  }

  @override
  List<Object> get props => [files, cities, baseStatus, selectedCityId];
}
