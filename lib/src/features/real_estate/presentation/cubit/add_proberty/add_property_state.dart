part of '../../imports/presentaion_imports.dart';

class AddPropertyState extends Equatable {
  final BaseStatus status;

  final List<File> propertyImages;
  final List<File> aerialImages;

  final File? approvedPlanFile;
  final File? propertyMapFile;
  final File? otherFile;

  final bool removeApprovedPlanFile;
  final bool removePropertyMapFile;
  final bool removeOtherFile;

  final List<DataModel> cities;
  final List<DataModel> regions;
  final List<DataModel> neighborhood;
  final List<DataModel> estates;
  final List<DataModel> deedTypes;
  final List<DataModel> estateTypes;
  final List<DataModel> enternceTypes;

  const AddPropertyState({
    this.status = BaseStatus.initial,
    this.approvedPlanFile,
    this.propertyMapFile,
    this.otherFile,
    this.propertyImages = const [],
    this.aerialImages = const [],
    this.removeApprovedPlanFile = false,
    this.removePropertyMapFile = false,
    this.removeOtherFile = false,
    this.cities = const [],
    this.regions = const [],
    this.neighborhood = const [],
    this.estates = const [],
    this.deedTypes = const [],
    this.estateTypes = const [],
    this.enternceTypes = const [],
  });

  AddPropertyState copyWith({
    List<File>? propertyImages,
    BaseStatus? status,
    File? approvedPlanFile,
    File? propertyMapFile,
    File? otherFile,
    bool? removeApprovedPlanFile,
    bool? removePropertyMapFile,
    bool? removeOtherFile,
    List<File>? aerialImages,
    List<DataModel>? cities,
    List<DataModel>? regions,
    List<DataModel>? neighborhood,
    List<DataModel>? estates,
    List<DataModel>? deedTypes,
    List<DataModel>? estateTypes,
    List<DataModel>? enternceTypes,
  }) {
    // One-shot removes
    final removeApproved = removeApprovedPlanFile == true;
    final removeMap = removePropertyMapFile == true;
    final removeOther = removeOtherFile == true;
    final nextApproved =
        approvedPlanFile ?? (removeApproved ? null : this.approvedPlanFile);
    final nextMap =
        propertyMapFile ?? (removeMap ? null : this.propertyMapFile);
    final nextOther = otherFile ?? (removeOther ? null : this.otherFile);

    return AddPropertyState(
      status: status ?? this.status,
      approvedPlanFile: nextApproved,
      propertyMapFile: nextMap,
      otherFile: nextOther,
      propertyImages: propertyImages ?? this.propertyImages,
      aerialImages: aerialImages ?? this.aerialImages,
      removeApprovedPlanFile: false,
      removePropertyMapFile: false,
      removeOtherFile: false,
      cities: cities ?? this.cities,
      regions: regions ?? this.regions,
      neighborhood: neighborhood ?? this.neighborhood,
      estates: estates ?? this.estates,
      deedTypes: deedTypes ?? this.deedTypes,
      estateTypes: estateTypes ?? this.estateTypes,
      enternceTypes: enternceTypes ?? this.enternceTypes,
    );
  }

  // Convenience
  AddPropertyState clearApprovedPlanFile() =>
      copyWith(removeApprovedPlanFile: true);
  AddPropertyState clearPropertyMapFile() =>
      copyWith(removePropertyMapFile: true);
  AddPropertyState clearOtherFile() => copyWith(removeOtherFile: true);

  @override
  List<Object?> get props => [
        status,
        approvedPlanFile,
        propertyMapFile,
        otherFile,
        removeApprovedPlanFile,
        removePropertyMapFile,
        removeOtherFile,
        propertyImages,
        aerialImages,
        cities,
        regions,
        neighborhood,
        estates,
        deedTypes,
        estateTypes,
        enternceTypes,
      ];
}
