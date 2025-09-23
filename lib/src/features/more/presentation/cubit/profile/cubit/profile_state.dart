part of 'profile_cubit.dart';

class ProfileState extends Equatable {
  final List<File> files;
  final List<DataModel> cities;
  final BaseStatus baseStatus;
  final int selectedCityId;
  final bool isEditMode;
  const ProfileState({
    this.baseStatus = BaseStatus.initial,
    this.files = const [],
    this.cities = const [],
    this.selectedCityId = 0,
    this.isEditMode = false,
  });

  ProfileState copyWith({
    BaseStatus? baseStatus,
    List<DataModel>? cities,
    List<File>? files,
    int? selectedCityId,
    bool? isEditMode,
  }) {
    return ProfileState(
      selectedCityId: selectedCityId ?? this.selectedCityId,
      baseStatus: baseStatus ?? this.baseStatus,
      cities: cities ?? this.cities,
      files: files ?? this.files,
      isEditMode: isEditMode ?? this.isEditMode,
    );
  }

  @override
  List<Object> get props => [files, cities, baseStatus, selectedCityId, isEditMode];
}
