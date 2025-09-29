part of '../../imports/presentaion_imports.dart';

class AddPropertyCubit extends Cubit<AddPropertyState>
    with AddPropertyControllers {
  final GetCitiesUseCase getCitiesUseCase;
  final GetRegionsUseCase getRegionsUseCase;
  final GetDeedTypesUseCase getDeedTypesUseCase;
  final GetEntranceTypesUseCase getEntranceTypesUseCase;
  final GetEstatTypeLookupUseCase getEstatTypeLookupUseCase;
  final GetNeberhoodUseCase getNeberhoodUseCase;
  final GetEstateUseCase getEstateUseCase;
  final AddPropertyUseCase addPropertyUseCase;
  final GetPropertyByLocationUseCase getPropertyByLocationUseCase;

  AddPropertyCubit({
    required this.addPropertyUseCase,
    required this.getNeberhoodUseCase,
    required this.getCitiesUseCase,
    required this.getRegionsUseCase,
    required this.getDeedTypesUseCase,
    required this.getEntranceTypesUseCase,
    required this.getEstatTypeLookupUseCase,
    required this.getEstateUseCase,
    required this.getPropertyByLocationUseCase,
  }) : super(const AddPropertyState());

  Future<void> initData(LatLng? location) async {
    emit(state.copyWith(initialLocation: location));
    if (location != null) {
      await getPropertyByLocation(location);
      await loadInitialData();
      await getCities(state.initPropertyByLocation?.cityId?.toInt() ?? 0);
      await getDistricts(state.initPropertyByLocation?.cityId?.toInt() ?? 0);
    } else {
      await loadInitialData();
    }
  }

  Future<void> pickFile(FileType type) async {
    final picked = await Helpers.getDocument();
    if (picked == null) return;

    switch (type) {
      case FileType.approvedPlan:
        emit(state.copyWith(approvedPlanFile: picked));
        break;
      case FileType.propertyMap:
        emit(state.copyWith(propertyMapFile: picked));
        break;
      case FileType.other:
        emit(state.copyWith(otherFile: picked));
        break;
    }
  }

  Future<void> loadInitialData() async {
    emit(state.copyWith(status: BaseStatus.loading));
    await Future.wait([
      loadRegions(),
      loadDeedTypes(),
      loadEstateTypes(),
      loadEntranceTypes(),
      loadEstates(),
    ]);
    emit(state.copyWith(status: BaseStatus.success));
  }

  void removeFile(FileType type) {
    switch (type) {
      case FileType.approvedPlan:
        emit(state.clearApprovedPlanFile());
        break;
      case FileType.propertyMap:
        emit(state.clearPropertyMapFile());
        break;
      case FileType.other:
        emit(state.clearOtherFile());
        break;
    }
  }

  Future<void> pickImages(ImageType type) async {
    final pickedFiles = await Helpers.getImages(); // returns List<File>
    if (pickedFiles.isEmpty) return;

    switch (type) {
      case ImageType.propertyImage:
        final updated =
            _uniqueByPath([...state.propertyImages, ...pickedFiles]);
        emit(state.copyWith(propertyImages: updated));
        break;
      case ImageType.aerialPhoto:
        final updated = _uniqueByPath([...state.aerialImages, ...pickedFiles]);
        emit(state.copyWith(aerialImages: updated));
        break;
    }
  }

  void removeImage(File image, ImageType type) {
    switch (type) {
      case ImageType.propertyImage:
        final updated = List<File>.from(state.propertyImages)
          ..removeWhere((f) => f.path == image.path);
        emit(state.copyWith(propertyImages: updated));
        break;
      case ImageType.aerialPhoto:
        final updated = List<File>.from(state.aerialImages)
          ..removeWhere((f) => f.path == image.path);
        emit(state.copyWith(aerialImages: updated));
        break;
    }
  }

  List<File> _uniqueByPath(List<File> files) {
    final seen = <String>{};
    final out = <File>[];
    for (final f in files) {
      if (seen.add(f.path)) out.add(f);
    }
    return out;
  }

// apis

  Future<void> addProperty() async {
    if (!formKey.currentState!.validate()) return;

    final result = await addPropertyUseCase(AddPropertyParams(
      title: nameController.text,
      cityId: state.selectedCity!.id,
      regionId: state.selectedRegion!.id,
      districtId: state.selectedDistrict!.id,
      estateTypeLookupId: state.selectedDeedType!.id,
      stateTypeId: state.selectedEstate?.id ?? 1,
      deedTypeId: state.selectedDeedType!.id,
      area: int.parse(areaController.text),
      propertyFacadeId: state.selectedEntranceType!.id,
      entranceTypeId: state.selectedEntranceType!.id,
      streetCount: state.streetControllers.length + 1,
      userId: UserCubit.instance.user.id,
      streetWidth1: int.parse(state.streetControllers[0].text),
      streetWidth2: state.streetControllers.length > 1
          ? int.parse(state.streetControllers[1].text)
          : 0,
      streetWidth3: state.streetControllers.length > 2
          ? int.parse(state.streetControllers[2].text)
          : 0,
      streetWidth4: state.streetControllers.length > 3
          ? int.parse(state.streetControllers[3].text)
          : 0,
      price: double.parse(priceController.text),
      annualIncome: double.parse(annualIncomeController.text),
      details: descriptionController.text,
      stateImgsCollection: state.propertyImages,
      approvedPlanImg: state.approvedPlanFile,
      propertySketchImg: state.propertyMapFile,
      aerialPhotoImgs: state.aerialImages,
      additionalFile: state.otherFile,
      lat: state.initialLocation?.latitude,
      lng: state.initialLocation?.longitude,
      apartmentCount: int.parse(propertyAppartmentsNumberController.text),
      floorCount: int.parse(propertyFloorsNumberController.text),
      id: 0,
    ));
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }

        AppSnackBar.show(success.responseMessage, kind: SnackKind.success);
        Go.off(const HomeScreen(
          index: 0,
        ));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  Future<void> getCities(int id) async {
    // emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getCitiesUseCase(id);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(cities: success.data));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  Future<void> getPropertyByLocation(LatLng? location) async {
    // emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getPropertyByLocationUseCase(location ?? LatLng(0, 0));
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(initPropertyByLocation: success.data));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  Future<void> loadRegions() async {
    final result = await getRegionsUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          regions: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          regionsStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> getDistricts(int id) async {
    final result = await getNeberhoodUseCase(id);

    result.when(
      (data) {
        emit(state.copyWith(
          neighborhood: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          districtsStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadDeedTypes() async {
    final result = await getDeedTypesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          deedTypes: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          deedTypesStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadEstates() async {
    final result = await getEstateUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estates: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          estatesStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadEntranceTypes() async {
    final result = await getEntranceTypesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          enternceTypes: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          entranceTypesStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadEstateTypes() async {
    final result = await getEstatTypeLookupUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estateTypes: data.data ?? [],
        ));
      },
      (error) {
        emit(state.copyWith(
          estateTypesStatus: BaseStatus.error,
        ));
      },
    );
  }

  void onRegionSelected(DataModel? region) {
    if (region == null) return;

    emit(state.copyWith(
      selectedRegion: region,
    ));
    getCities(state.selectedRegion?.id ?? 1);
  }

  void onDistrictSelected(DataModel? district) {
    emit(state.copyWith(selectedDistrict: district));
  }

  void onDeedTypeSelected(DataModel? deedType) {
    emit(state.copyWith(selectedDeedType: deedType));
  }

  void onEstateSelected(DataModel? estate) {
    emit(state.copyWith(selectedEstate: estate));
    if (state.selectedEstate?.id != 1 || state.selectedEstate?.id != 2) {
      propertyAppartmentsNumberController.text = "";
      propertyFloorsNumberController.text = "";
    }
  }

  void onEntranceTypeSelected(DataModel? entranceType) {
    emit(state.copyWith(selectedEntranceType: entranceType));
  }

  void onEstateTypeSelected(DataModel? estateType) {
    emit(state.copyWith(selectedEstateType: estateType));
  }

  void onCitySelected(DataModel? selectedCity) {
    if (selectedCity == null) return;

    getDistricts(selectedCity.id);
    emit(state.copyWith(
      selectedCity: selectedCity,
    ));
  }

  void onStreetCountSelected(String? countStr) {
    final count = int.tryParse(countStr ?? '0') ?? 0;

    for (final c in state.streetControllers) {
      c.dispose();
    }

    final controllers = List.generate(count, (_) => TextEditingController());

    emit(state.copyWith(
      selectedStreetCount: countStr,
      streetControllers: controllers,
    ));
  }

  @override
  Future<void> close() {
    dispose();
    for (final c in state.streetControllers) {
      c.dispose();
    }
    return super.close();
  }
}

mixin AddPropertyControllers {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final areaController = TextEditingController();
  final entryStatusController = TextEditingController();
  final annualIncomeController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();
  final propertyAppartmentsNumberController = TextEditingController();
  final propertyFloorsNumberController = TextEditingController();

  void dispose() {
    nameController.dispose();
    areaController.dispose();
    entryStatusController.dispose();
    annualIncomeController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    propertyAppartmentsNumberController.dispose();
    propertyFloorsNumberController.dispose();
  }
}
