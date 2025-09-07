part of '../../imports/presentaion_imports.dart';

class RealEstateState extends Equatable {
  final BaseStatus status;

  final List<File> propertyImages;
  final List<File> aerialImages;
  final List<PropertyDetailsModel> properties;

  final File? approvedPlanFile;
  final File? propertyMapFile;
  final File? otherFile;

  final bool removeApprovedPlanFile;
  final bool removePropertyMapFile;
  final bool removeOtherFile;

  const RealEstateState({
    this.status = BaseStatus.initial,
    this.approvedPlanFile,
    this.propertyMapFile,
    this.otherFile,
    this.propertyImages = const [],
    this.properties = const [],
    this.aerialImages = const [],
    this.removeApprovedPlanFile = false,
    this.removePropertyMapFile = false,
    this.removeOtherFile = false,
  });

  RealEstateState copyWith({
    List<File>? propertyImages,
    BaseStatus? status,
    File? approvedPlanFile,
    File? propertyMapFile,
    File? otherFile,
    bool? removeApprovedPlanFile,
    bool? removePropertyMapFile,
    bool? removeOtherFile,
    List<File>? aerialImages,
    List<PropertyDetailsModel>? properties,
  }) {
    // New remove intent (one-shot)
    final removeApproved = removeApprovedPlanFile == true;
    final removeMap = removePropertyMapFile == true;
    final removeOther = removeOtherFile == true;
    final nextApproved =
        approvedPlanFile ?? (removeApproved ? null : this.approvedPlanFile);
    final nextMap =
        propertyMapFile ?? (removeMap ? null : this.propertyMapFile);
    final nextOther = otherFile ?? (removeOther ? null : this.otherFile);

    return RealEstateState(
      status: status ?? this.status,
      approvedPlanFile: nextApproved,
      propertyMapFile: nextMap,
      otherFile: nextOther,
      propertyImages: propertyImages ?? this.propertyImages,
      aerialImages: aerialImages ?? this.aerialImages,
      properties: properties ?? this.properties,
      removeApprovedPlanFile: false,
      removePropertyMapFile: false,
      removeOtherFile: false,
    );
  }

  // Convenience
  RealEstateState clearApprovedPlanFile() =>
      copyWith(removeApprovedPlanFile: true);

  RealEstateState clearPropertyMapFile() =>
      copyWith(removePropertyMapFile: true);

  RealEstateState clearOtherFile() => copyWith(removeOtherFile: true);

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
        properties,
        aerialImages
      ];
}
