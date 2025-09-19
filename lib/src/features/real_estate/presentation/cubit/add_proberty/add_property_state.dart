part of '../../imports/presentaion_imports.dart';

class AddPropertyState extends Equatable {
  // Statuses
  final BaseStatus status;
  final BaseStatus regionsStatus;
  final BaseStatus districtsStatus;
  final BaseStatus deedTypesStatus;
  final BaseStatus estatesStatus;
  final BaseStatus entranceTypesStatus;
  final BaseStatus estateTypesStatus;

  // Files
  final List<File> propertyImages;
  final List<File> aerialImages;
  final File? approvedPlanFile;
  final File? propertyMapFile;
  final File? otherFile;

  // One-shot remove flags
  final bool removeApprovedPlanFile;
  final bool removePropertyMapFile;
  final bool removeOtherFile;
  final LatLng? initialLocation;

  // Data lists
  final List<DataModel> cities;
  final List<DataModel> regions;
  final List<DataModel> districts;
  final List<DataModel> estates;
  final List<DataModel> deedTypes;
  final List<DataModel> estateTypes;

  // ملاحظة: الاسم به خطأ مطبعي عندك "enternceTypes" — أبقيته كما هو لتفادي كسر الكود
  final List<DataModel> enternceTypes;

  // Selections
  final DataModel? selectedRegion;
  final DataModel? selectedDistrict;
  final DataModel? selectedDeedType;
  final DataModel? selectedEstate;
  final DataModel? selectedEntranceType;
  final DataModel? selectedEstateType;
  final DataModel? selectedCity;

  final String? selectedStreetCount;
  final List<TextEditingController> streetControllers;
  final InitPropertyByLocationModel? initPropertyByLocation;

  const AddPropertyState({
    // Statuses
    this.status = BaseStatus.initial,
    this.regionsStatus = BaseStatus.initial,
    this.districtsStatus = BaseStatus.initial,
    this.deedTypesStatus = BaseStatus.initial,
    this.estatesStatus = BaseStatus.initial,
    this.entranceTypesStatus = BaseStatus.initial,
    this.estateTypesStatus = BaseStatus.initial,

    // Files
    this.approvedPlanFile,
    this.propertyMapFile,
    this.otherFile,
    this.propertyImages = const [],
    this.aerialImages = const [],

    // One-shot remove flags
    this.removeApprovedPlanFile = false,
    this.removePropertyMapFile = false,
    this.removeOtherFile = false,

    // Data lists
    this.cities = const [],
    this.regions = const [],
    this.districts = const [],
    this.estates = const [],
    this.deedTypes = const [],
    this.estateTypes = const [],
    this.enternceTypes = const [],
    this.selectedStreetCount,
    this.streetControllers = const [],
    this.initialLocation,

    // Selections
    this.selectedRegion,
    this.selectedDistrict,
    this.selectedDeedType,
    this.selectedEstate,
    this.selectedEntranceType,
    this.selectedEstateType,
    this.selectedCity,
    this.initPropertyByLocation,
  });

  AddPropertyState copyWith(
      {
      // Files
      List<File>? propertyImages,
      List<File>? aerialImages,
      File? approvedPlanFile,
      File? propertyMapFile,
      File? otherFile,

      // One-shot remove flags
      bool? removeApprovedPlanFile,
      bool? removePropertyMapFile,
      bool? removeOtherFile,

      // Statuses
      BaseStatus? status,
      BaseStatus? regionsStatus,
      BaseStatus? districtsStatus,
      BaseStatus? deedTypesStatus,
      BaseStatus? estatesStatus,
      BaseStatus? entranceTypesStatus,
      BaseStatus? estateTypesStatus,

      // Data lists
      List<DataModel>? cities,
      List<DataModel>? regions,
      List<DataModel>? neighborhood,
      List<DataModel>? estates,
      List<DataModel>? deedTypes,
      List<DataModel>? estateTypes,
      List<DataModel>? enternceTypes,
      String? selectedStreetCount,
      List<TextEditingController>? streetControllers,
      LatLng? initialLocation,
      InitPropertyByLocationModel? initPropertyByLocation,
      // Selections
      DataModel? selectedRegion,
      DataModel? selectedDistrict,
      DataModel? selectedDeedType,
      DataModel? selectedEstate,
      DataModel? selectedEntranceType,
      DataModel? selectedEstateType,
      DataModel? selectedCity}) {
    // نفس منطق "one-shot removes" للملفات
    final removeApproved = removeApprovedPlanFile == true;
    final removeMap = removePropertyMapFile == true;
    final removeOther = removeOtherFile == true;

    final nextApproved =
        approvedPlanFile ?? (removeApproved ? null : this.approvedPlanFile);
    final nextMap =
        propertyMapFile ?? (removeMap ? null : this.propertyMapFile);
    final nextOther = otherFile ?? (removeOther ? null : this.otherFile);

    return AddPropertyState(
        // Statuses
        status: status ?? this.status,
        regionsStatus: regionsStatus ?? this.regionsStatus,
        districtsStatus: districtsStatus ?? this.districtsStatus,
        deedTypesStatus: deedTypesStatus ?? this.deedTypesStatus,
        estatesStatus: estatesStatus ?? this.estatesStatus,
        entranceTypesStatus: entranceTypesStatus ?? this.entranceTypesStatus,
        estateTypesStatus: estateTypesStatus ?? this.estateTypesStatus,
        initPropertyByLocation:
            initPropertyByLocation ?? this.initPropertyByLocation,

        // Files
        approvedPlanFile: nextApproved,
        propertyMapFile: nextMap,
        otherFile: nextOther,
        propertyImages: propertyImages ?? this.propertyImages,
        aerialImages: aerialImages ?? this.aerialImages,

        // One-shot flags تُصفّر بعد التطبيق
        removeApprovedPlanFile: false,
        removePropertyMapFile: false,
        removeOtherFile: false,

        // Data lists
        cities: cities ?? this.cities,
        regions: regions ?? this.regions,
        districts: neighborhood ?? this.districts,
        estates: estates ?? this.estates,
        deedTypes: deedTypes ?? this.deedTypes,
        estateTypes: estateTypes ?? this.estateTypes,
        enternceTypes: enternceTypes ?? this.enternceTypes,
        selectedStreetCount: selectedStreetCount ?? this.selectedStreetCount,
        streetControllers: streetControllers ?? this.streetControllers,
        selectedRegion: selectedRegion ?? this.selectedRegion,
        selectedDistrict: selectedDistrict ?? this.selectedDistrict,
        selectedDeedType: selectedDeedType ?? this.selectedDeedType,
        selectedEstate: selectedEstate ?? this.selectedEstate,
        selectedEntranceType: selectedEntranceType ?? this.selectedEntranceType,
        selectedEstateType: selectedEstateType ?? this.selectedEstateType,
        initialLocation: initialLocation ?? this.initialLocation,
        selectedCity: selectedCity ?? this.selectedCity);
  }

  // Convenience for clearing files (one-shot)
  AddPropertyState clearApprovedPlanFile() =>
      copyWith(removeApprovedPlanFile: true);

  AddPropertyState clearPropertyMapFile() =>
      copyWith(removePropertyMapFile: true);

  AddPropertyState clearOtherFile() => copyWith(removeOtherFile: true);

  @override
  List<Object?> get props => [
        // Statuses
        status,
        regionsStatus,
        districtsStatus,
        deedTypesStatus,
        estatesStatus,
        entranceTypesStatus,
        estateTypesStatus,

        // Files & flags
        approvedPlanFile,
        propertyMapFile,
        otherFile,
        removeApprovedPlanFile,
        removePropertyMapFile,
        removeOtherFile,
        propertyImages,
        aerialImages,

        // Data lists
        cities,
        regions,
        districts,
        estates,
        deedTypes,
        estateTypes,
        enternceTypes,

        selectedStreetCount,
        streetControllers,

        // Selections
        selectedRegion,
        selectedDistrict,
        selectedDeedType,
        selectedEstate,
        selectedEntranceType,
        initialLocation,
        selectedEstateType,
        selectedCity,
        initPropertyByLocation,
      ];
}
