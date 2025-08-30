part of 'property_form_cubit.dart';

enum PropertyFormStatus { initial, loading, success, failure }

class PropertyFormState extends Equatable {
  final PropertyFormStatus status;
  final PropertyFormStatus regionsStatus;
  final PropertyFormStatus districtsStatus;
  final PropertyFormStatus deedTypesStatus;
  final PropertyFormStatus estatesStatus;
  final PropertyFormStatus entranceTypesStatus;
  final PropertyFormStatus estateTypesStatus;
  
  final List<DataModel> regions;
  final List<DataModel> districts;
  final List<DataModel> deedTypes;
  final List<DataModel> estates;
  final List<DataModel> entranceTypes;
  final List<DataModel> estateTypes;
  
  final DataModel? selectedRegion;
  final DataModel? selectedDistrict;
  final DataModel? selectedDeedType;
  final DataModel? selectedEstate;
  final DataModel? selectedEntranceType;
  final DataModel? selectedEstateType;
  
  final String? errorMessage;

  const PropertyFormState({
    this.status = PropertyFormStatus.initial,
    this.regionsStatus = PropertyFormStatus.initial,
    this.districtsStatus = PropertyFormStatus.initial,
    this.deedTypesStatus = PropertyFormStatus.initial,
    this.estatesStatus = PropertyFormStatus.initial,
    this.entranceTypesStatus = PropertyFormStatus.initial,
    this.estateTypesStatus = PropertyFormStatus.initial,
    this.regions = const [],
    this.districts = const [],
    this.deedTypes = const [],
    this.estates = const [],
    this.entranceTypes = const [],
    this.estateTypes = const [],
    this.selectedRegion,
    this.selectedDistrict,
    this.selectedDeedType,
    this.selectedEstate,
    this.selectedEntranceType,
    this.selectedEstateType,
    this.errorMessage,
  });

  PropertyFormState copyWith({
    PropertyFormStatus? status,
    PropertyFormStatus? regionsStatus,
    PropertyFormStatus? districtsStatus,
    PropertyFormStatus? deedTypesStatus,
    PropertyFormStatus? estatesStatus,
    PropertyFormStatus? entranceTypesStatus,
    PropertyFormStatus? estateTypesStatus,
    List<DataModel>? regions,
    List<DataModel>? districts,
    List<DataModel>? deedTypes,
    List<DataModel>? estates,
    List<DataModel>? entranceTypes,
    List<DataModel>? estateTypes,
    DataModel? selectedRegion,
    DataModel? selectedDistrict,
    DataModel? selectedDeedType,
    DataModel? selectedEstate,
    DataModel? selectedEntranceType,
    DataModel? selectedEstateType,
    String? errorMessage,
  }) {
    return PropertyFormState(
      status: status ?? this.status,
      regionsStatus: regionsStatus ?? this.regionsStatus,
      districtsStatus: districtsStatus ?? this.districtsStatus,
      deedTypesStatus: deedTypesStatus ?? this.deedTypesStatus,
      estatesStatus: estatesStatus ?? this.estatesStatus,
      entranceTypesStatus: entranceTypesStatus ?? this.entranceTypesStatus,
      estateTypesStatus: estateTypesStatus ?? this.estateTypesStatus,
      regions: regions ?? this.regions,
      districts: districts ?? this.districts,
      deedTypes: deedTypes ?? this.deedTypes,
      estates: estates ?? this.estates,
      entranceTypes: entranceTypes ?? this.entranceTypes,
      estateTypes: estateTypes ?? this.estateTypes,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedDeedType: selectedDeedType ?? this.selectedDeedType,
      selectedEstate: selectedEstate ?? this.selectedEstate,
      selectedEntranceType: selectedEntranceType ?? this.selectedEntranceType,
      selectedEstateType: selectedEstateType ?? this.selectedEstateType,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        regionsStatus,
        districtsStatus,
        deedTypesStatus,
        estatesStatus,
        entranceTypesStatus,
        estateTypesStatus,
        regions,
        districts,
        deedTypes,
        estates,
        entranceTypes,
        estateTypes,
        selectedRegion,
        selectedDistrict,
        selectedDeedType,
        selectedEstate,
        selectedEntranceType,
        selectedEstateType,
        errorMessage,
      ];
}
