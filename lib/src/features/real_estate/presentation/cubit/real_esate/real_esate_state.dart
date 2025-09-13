part of '../../imports/presentaion_imports.dart';

class RealEstateState extends Equatable {
  final BaseStatus status;
  final BaseStatus estatesStatus;
  final bool isEditMode;

  final List<File> propertyImages;
  final List<File> aerialImages;
  final List<PropertyDetailsModel> properties;
  final PropertyDetailsModel? property;

  // Dropdown options
  final List<DataModel> estateTypes;
  final List<DataModel> deedTypes;
  final List<DataModel> entranceTypes;
  final List<DataModel> propertyFacades;
  final List<DataModel> regions;
  final List<DataModel> cities;
  final List<DataModel> neighborhoods;

  // Selected values
  final DataModel? selectedEstateType;
  final DataModel? selectedDeedType;
  final DataModel? selectedEntranceType;
  final DataModel? selectedPropertyFacade;
  final DataModel? selectedRegion;
  final DataModel? selectedCity;
  final DataModel? selectedNeighborhood;

  // Files
  final File? approvedPlanFile;
  final File? propertyMapFile;
  final File? otherFile;
  final bool removeApprovedPlanFile;
  final bool removePropertyMapFile;
  final bool removeOtherFile;

  final int? typeId;

  const RealEstateState({
    this.status = BaseStatus.initial,
    this.estatesStatus = BaseStatus.initial,
    this.isEditMode = false,
    this.propertyImages = const [],
    this.aerialImages = const [],
    this.properties = const [],
    this.property,
    this.estateTypes = const [],
    this.deedTypes = const [],
    this.entranceTypes = const [],
    this.propertyFacades = const [],
    this.regions = const [],
    this.cities = const [],
    this.neighborhoods = const [],
    this.selectedEstateType,
    this.selectedDeedType,
    this.selectedEntranceType,
    this.selectedPropertyFacade,
    this.selectedRegion,
    this.selectedCity,
    this.selectedNeighborhood,
    this.approvedPlanFile,
    this.propertyMapFile,
    this.otherFile,
    this.removeApprovedPlanFile = false,
    this.removePropertyMapFile = false,
    this.removeOtherFile = false,
    this.typeId,
  });

  RealEstateState copyWith({
    BaseStatus? status,
    BaseStatus? estatesStatus,
    bool? isEditMode,
    List<File>? propertyImages,
    List<File>? aerialImages,
    List<PropertyDetailsModel>? properties,
    PropertyDetailsModel? property,
    List<DataModel>? estateTypes,
    List<DataModel>? deedTypes,
    List<DataModel>? entranceTypes,
    List<DataModel>? propertyFacades,
    List<DataModel>? regions,
    List<DataModel>? cities,
    List<DataModel>? neighborhoods,
    DataModel? selectedEstateType,
    DataModel? selectedDeedType,
    DataModel? selectedEntranceType,
    DataModel? selectedPropertyFacade,
    DataModel? selectedRegion,
    DataModel? selectedCity,
    DataModel? selectedNeighborhood,
    File? approvedPlanFile,
    File? propertyMapFile,
    File? otherFile,
    bool? removeApprovedPlanFile,
    bool? removePropertyMapFile,
    bool? removeOtherFile,
    int? typeId,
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
      estatesStatus: estatesStatus ?? this.estatesStatus,
      isEditMode: isEditMode ?? this.isEditMode,
      propertyImages: propertyImages ?? this.propertyImages,
      aerialImages: aerialImages ?? this.aerialImages,
      properties: properties ?? this.properties,
      property: property ?? this.property,
      estateTypes: estateTypes ?? this.estateTypes,
      deedTypes: deedTypes ?? this.deedTypes,
      entranceTypes: entranceTypes ?? this.entranceTypes,
      propertyFacades: propertyFacades ?? this.propertyFacades,
      regions: regions ?? this.regions,
      cities: cities ?? this.cities,
      neighborhoods: neighborhoods ?? this.neighborhoods,
      selectedEstateType: selectedEstateType ?? this.selectedEstateType,
      selectedDeedType: selectedDeedType ?? this.selectedDeedType,
      selectedEntranceType: selectedEntranceType ?? this.selectedEntranceType,
      selectedPropertyFacade:
          selectedPropertyFacade ?? this.selectedPropertyFacade,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      selectedCity: selectedCity ?? this.selectedCity,
      selectedNeighborhood: selectedNeighborhood ?? this.selectedNeighborhood,
      approvedPlanFile: approvedPlanFile ?? this.approvedPlanFile,
      propertyMapFile: propertyMapFile ?? this.propertyMapFile,
      otherFile: otherFile ?? this.otherFile,
      removeApprovedPlanFile:
          removeApprovedPlanFile ?? this.removeApprovedPlanFile,
      removePropertyMapFile:
          removePropertyMapFile ?? this.removePropertyMapFile,
      removeOtherFile: removeOtherFile ?? this.removeOtherFile,
      typeId: typeId ?? this.typeId,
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
        estatesStatus,
        isEditMode,
        propertyImages,
        aerialImages,
        properties,
        property,
        estateTypes,
        deedTypes,
        entranceTypes,
        propertyFacades,
        regions,
        cities,
        neighborhoods,
        selectedEstateType,
        selectedDeedType,
        selectedEntranceType,
        selectedPropertyFacade,
        selectedRegion,
        selectedCity,
        selectedNeighborhood,
        approvedPlanFile,
        propertyMapFile,
        otherFile,
        removeApprovedPlanFile,
        removePropertyMapFile,
        removeOtherFile,
        typeId,
      ];

  // Helper method to get the current property or a new empty one
  PropertyDetailsModel get currentProperty =>
      property ?? PropertyDetailsModel();
}
