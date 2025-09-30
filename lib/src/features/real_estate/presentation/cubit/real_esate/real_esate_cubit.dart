part of '../../imports/presentaion_imports.dart';

class RealEstateCubit extends Cubit<RealEstateState> {
  RealEstateCubit({
    required this.getAllPropertiesUseCase,
    required this.getEstateUseCase,
    required this.getDeedTypesUseCase,
    required this.getEntranceTypesUseCase,
    required this.getEstatTypeLookupUseCase,
    required this.getRegionsUseCase,
    required this.getCitiesUseCase,
    required this.getNeighborhoodsUseCase,
    required this.addPropertyUseCase,
    required this.updateApartmentUseCase,
  }) : super(const RealEstateState());

  final GetAllPropertiesUseCase getAllPropertiesUseCase;
  final GetEstateUseCase getEstateUseCase;
  final GetDeedTypesUseCase getDeedTypesUseCase;
  final GetEntranceTypesUseCase getEntranceTypesUseCase;
  final GetEstatTypeLookupUseCase getEstatTypeLookupUseCase;

  // final GetPropertyFacadesUseCase getPropertyFacadesUseCase;
  final GetRegionsUseCase getRegionsUseCase;
  final GetCitiesUseCase getCitiesUseCase;
  final GetNeberhoodUseCase getNeighborhoodsUseCase;
  final AddPropertyUseCase addPropertyUseCase;
  final UpdateApartmentUseCase updateApartmentUseCase;
  final DownloadService _downloadService = sl<DownloadService>();

  Future<void> updateApartment(ApartmentListItem updatedApartment) async {
    try {
      final result = await updateApartmentUseCase(updatedApartment);

      await result.when(
        (success) async {
          // Navigate back and show success message
          Go.back();
          AppSnackBar.show(success.responseMessage, kind: SnackKind.success);

          // Update the property in the state if it matches the updated apartment
          // if (state.property != null &&
          //     state.property?.id == updatedApartment.realEstateId) {
          //   // Create a deep copy of the apartment list to ensure immutability
          //   final updatedApartments = List<ApartmentListItem>.from(
          //       state.property?.apartmentList ?? []);

          //   // Find the index of the apartment to update
          //   final apartmentIndex = updatedApartments
          //       .indexWhere((apt) => apt.id == updatedApartment.id);

          //   if (apartmentIndex != -1) {
          //     // Create a new apartment with updated fields
          //     final currentApartment = updatedApartments[apartmentIndex];
          //     final newApartment = currentApartment.copyWith(
          //       title: updatedApartment.title,
          //       unitNumber: updatedApartment.unitNumber,
          //       area: updatedApartment.area,
          //       customerName: updatedApartment.customerName,
          //       customerPhone: updatedApartment.customerPhone,
          //       price: updatedApartment.price,
          //       unitCount: updatedApartment.unitCount,
          //       bathroomCount: updatedApartment.bathroomCount,
          //       apartmentState: updatedApartment.apartmentState,
          //       images: updatedApartment.images,
          //       unitFace: updatedApartment.unitFace,
          //     );

          // Update the apartment in the list
          // updatedApartments[apartmentIndex] = newApartment;

          // // Create a new property with the updated apartment list
          // final updatedProperty = state.property!.copyWith(
          //   apartmentList: updatedApartments,
          // );

          // Update the state with the new property
          // emit(state.copyWith(
          //   status: BaseStatus.success,
          //   property: updatedProperty,
          // ));

          //     print(
          //         'Successfully updated apartment with ID: ${updatedApartment.id}');
          //     return;
          //   } else {
          //     print(
          //         'Apartment with ID ${updatedApartment.id} not found in the property');
          //   }
          // } else {
          //   print('Property not found or ID mismatch');
          // }

          // // If we get here, we couldn't find the apartment to update
          // emit(state.copyWith(status: BaseStatus.error));
          // AppSnackBar.show('Failed to update apartment in local state', kind: SnackKind.error);
        },
        (failure) {
          emit(state.copyWith(
            status: BaseStatus.error,
          ));
          AppSnackBar.show(failure.responseMessage, kind: SnackKind.error);
        },
      );
    } catch (e) {
      print('Error updating apartment: $e');
      emit(state.copyWith(
        status: BaseStatus.error,
      ));
      AppSnackBar.show('Failed to update apartment: ${e.toString()}',
          kind: SnackKind.error);
    }
  }

  // Initialize cubit with property details
  void init({PropertyDetailsModel? property}) async {
    if (property != null) {
      emit(state.copyWith(property: property));
      await _initializeSelectedValues(property);
    }
    await _loadInitialData();
  }

  // Initialize selected values from property
  Future<void> _initializeSelectedValues(PropertyDetailsModel property) async {
    if (property.eStatTypeLookupId != null) {
      emit(state.copyWith(
        selectedEstateType: DataModel(
          id: property.eStatTypeLookupId!.toInt(),
          localName: property.eStatTypeLookupLocalName ?? '',
          // latinName: property.eStatTypeLookupLatinName,
        ),
      ));
    }

    if (property.deedTypeId != null) {
      emit(state.copyWith(
        selectedDeedType: DataModel(
          id: property.deedTypeId!.toInt(),
          localName: property.deedTypeLocalName ?? '',
          // latinName: property.deedTypeLatinName,
        ),
      ));
    }

    if (property.entranceTypeId != null) {
      emit(state.copyWith(
        selectedEntranceType: DataModel(
          id: property.entranceTypeId!.toInt(),
          localName: property.entranceTypeLocalName ?? '',
          colorCode: property.entranceTypeLatinName,
        ),
      ));
    }

    if (property.propertyFacadeId != null) {
      emit(state.copyWith(
        selectedPropertyFacade: DataModel(
          id: property.propertyFacadeId!.toInt(),
          localName: property.propertyFacadeId.toString(),
        ),
      ));
    }

    // Initialize region
    if (property.regionId != null) {
      emit(state.copyWith(
        selectedRegion: DataModel(
          id: property.regionId!.toInt(),
          localName: property.regionLocalName ?? '',
        ),
      ));

      // Load cities for the selected region
      await _loadCities();
    }

    // Initialize city
    if (property.cityId != null) {
      emit(state.copyWith(
        selectedCity: DataModel(
          id: property.cityId!.toInt(),
          localName: property.cityLocalName ?? '',
        ),
      ));

      // Load neighborhoods for the selected city
      await _loadNeighborhoods();
    }

    // Initialize district/neighborhood
    if (property.districtId != null) {
      emit(state.copyWith(
        selectedNeighborhood: DataModel(
          id: property.districtId!.toInt(),
          localName: property.districLocalName ?? '',
        ),
      ));
    }
  }

  // Load all initial data needed for the details screen
  Future<void> _loadInitialData() async {
    await Future.wait([
      _loadDeedTypes(),
      _loadEntranceTypes(),
      // _loadEstateTypes(),
      // _loadPropertyFacades(),
      _loadRegions(),
      getAllProperties(),
      loadEstates(),
    ]);
  }

  // Load all properties
  Future<void> getAllProperties({int? id}) async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await getAllPropertiesUseCase(
        GetAllPropertiesUseCaseWithFilter(typeId: id));

    result.when(
      (data) {
        emit(state.copyWith(
          properties: data.data ?? [],
          status: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          status: BaseStatus.error,
        ));
      },
    );
  }

  // Load deed types for dropdown
  Future<void> _loadDeedTypes() async {
    final result = await getDeedTypesUseCase();
    result.when(
      (data) {
        emit(state.copyWith(deedTypes: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load entrance types for dropdown
  Future<void> _loadEntranceTypes() async {
    final result = await getEntranceTypesUseCase();
    result.when(
      (data) {
        emit(state.copyWith(entranceTypes: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load estate types for dropdown
  // Future<void> _loadEstateTypes() async {
  //   final result = await getEstatTypeLookupUseCase();
  //   result.when(
  //     (data) {
  //       emit(state.copyWith(estateTypes: data.data ?? []));
  //     },
  //     (error) {
  //       // Handle error
  //     },
  //   );
  // }

  // // Load property facades for dropdown
  // Future<void> _loadPropertyFacades() async {
  //   final result = await getPropertyFacadesUseCase();
  //   result.when(
  //     (data) {
  //       emit(state.copyWith(propertyFacades: data.data ?? []));
  //     },
  //     (error) {
  //       // Handle error
  //     },
  //   );
  // }

  // Load regions for dropdown
  Future<void> _loadRegions() async {
    final result = await getRegionsUseCase();
    result.when(
      (data) {
        emit(state.copyWith(regions: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load cities for dropdown
  Future<void> _loadCities() async {
    final result = await getCitiesUseCase(state.selectedRegion?.id ?? 0);
    result.when(
      (data) {
        emit(state.copyWith(cities: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load neighborhoods for dropdown
  Future<void> _loadNeighborhoods() async {
    final result = await getNeighborhoodsUseCase(state.selectedCity?.id ?? 0);
    result.when(
      (data) {
        emit(state.copyWith(neighborhoods: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  Future<void> loadEstates() async {
    emit(state.copyWith(estatesStatus: BaseStatus.loading));
    final result = await getEstateUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estateTypes: data.data ?? [],
          estatesStatus: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          estatesStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadDeedTypes() async {
    final result = await getDeedTypesUseCase();
    result.when(
      (data) {
        emit(state.copyWith(deedTypes: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load entrance types for dropdown
  Future<void> loadEntranceTypes() async {
    final result = await getEntranceTypesUseCase();
    result.when(
      (data) {
        emit(state.copyWith(entranceTypes: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Load estate types for dropdown
  Future<void> loadEstateTypes() async {
    final result = await getEstatTypeLookupUseCase();
    result.when(
      (data) {
        emit(state.copyWith(estateTypes: data.data ?? []));
      },
      (error) {
        // Handle error
      },
    );
  }

  // Set the current property
  void setProperty(PropertyDetailsModel property) {
    emit(state.copyWith(property: property));
  }

  // Toggle edit mode
  void toggleEditMode(bool isEditMode) {
    emit(state.copyWith(isEditMode: isEditMode));
  }

  // Selection methods for edit mode
  void onRegionSelected(DataModel? region) {
    if (region == null) return;
    emit(state.copyWith(selectedRegion: region));
    _loadCities();
  }

  void onCitySelected(DataModel? city) {
    if (city == null) return;
    emit(state.copyWith(selectedCity: city));
    _loadNeighborhoods();
  }

  void onNeighborhoodSelected(DataModel? neighborhood) {
    emit(state.copyWith(selectedNeighborhood: neighborhood));
  }

  void onDeedTypeSelected(DataModel? deedType) {
    emit(state.copyWith(selectedDeedType: deedType));
  }

  void onEstateTypeSelected(DataModel? estateType) {
    emit(state.copyWith(selectedEstateType: estateType));
  }

  void onEntranceTypeSelected(DataModel? entranceType) {
    emit(state.copyWith(selectedEntranceType: entranceType));
  }

  // Update property
  Future<void> updateProperty({
    required String title,
    required String area,
    required String price,
    required String annualIncome,
    required String description,
    required String streetCount,
    required String streetWidth1,
    required String streetWidth2,
    required String streetWidth3,
    required String streetWidth4,
  }) async {
    if (state.property == null) return;

    emit(state.copyWith(status: BaseStatus.loading));

    final result = await addPropertyUseCase(AddPropertyParams(
      id: state.property!.id?.toInt() ?? 0,
      title: title,
      cityId: state.selectedCity?.id ?? state.property!.cityId?.toInt() ?? 0,
      regionId:
          state.selectedRegion?.id ?? state.property!.regionId?.toInt() ?? 0,
      districtId: state.selectedNeighborhood?.id ??
          state.property!.districtId?.toInt() ??
          0,
      estateTypeLookupId: state.selectedEstateType?.id ??
          state.property!.eStatTypeLookupId?.toInt() ??
          0,
      stateTypeId: state.selectedEstateType?.id ??
          state.property!.stateTypeId?.toInt() ??
          1,
      deedTypeId: state.selectedDeedType?.id ??
          state.property!.deedTypeId?.toInt() ??
          0,
      area: int.tryParse(area) ?? state.property!.area?.toInt() ?? 0,
      propertyFacadeId: state.selectedEntranceType?.id ??
          state.property!.propertyFacadeId?.toInt() ??
          0,
      entranceTypeId: state.selectedEntranceType?.id ??
          state.property!.entranceTypeId?.toInt() ??
          0,
      streetCount: int.tryParse(streetCount) ??
          state.property!.streetCount?.toInt() ??
          0,
      userId: UserCubit.instance.user.id,
      streetWidth1: int.tryParse(streetWidth1) ??
          state.property!.streetWidth1?.toInt() ??
          0,
      streetWidth2: int.tryParse(streetWidth2) ??
          state.property!.streetWidth2?.toInt() ??
          0,
      streetWidth3: int.tryParse(streetWidth3) ??
          state.property!.streetWidth3?.toInt() ??
          0,
      streetWidth4: int.tryParse(streetWidth4) ??
          state.property!.streetWidth4?.toInt() ??
          0,
      price: double.tryParse(price) ?? state.property!.price?.toDouble() ?? 0.0,
      annualIncome: double.tryParse(annualIncome) ??
          state.property!.annualIncome?.toDouble() ??
          0.0,
      details: description,
      stateImgsCollection: state.propertyImages,
      approvedPlanImg: state.approvedPlanFile,
      propertySketchImg: state.propertyMapFile,
      aerialPhotoImgs: state.aerialImages,
      additionalFile: state.otherFile,
    ));

    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          emit(state.copyWith(status: BaseStatus.error));
          return;
        }

        AppSnackBar.show(success.responseMessage, kind: SnackKind.success);
        emit(state.copyWith(status: BaseStatus.success));
        // Toggle back to view mode after successful update
        toggleEditMode(false);
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
        emit(state.copyWith(status: BaseStatus.error));
      },
    );
  }

  Future<void> pickFile(FileType type) async {
    final picked = await Helpers.getDocument(); // returns File?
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

  /// This method does NOT emit any state during the download process.
  Future<void> downloadMedia(String imageUrl) async {
    // Delegate the download task to the service.
    // The service itself handles showing progress in the status bar.
    print(imageUrl);
    final result = await _downloadService.downloadMedia(
        url: imageUrl, onReceiveProgress: (value) {});

    // Handle the final result from the service.
    if (result.isSuccess) {
      //   // Only emit state AFTER the download is complete.
      //   emit(state.copyWith(
      //     downloadedMediaFile: result.file,
      //   ));
      // } else {
      //   // Optionally, emit an error state or show a snackbar.
      //   emit(state.copyWith(
      //     errorMessage: result.errorMessage,
      //   ));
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

  // optional helper to deduplicate by path
  List<File> _uniqueByPath(List<File> files) {
    final seen = <String>{};
    final out = <File>[];
    for (final f in files) {
      if (seen.add(f.path)) out.add(f);
    }
    return out;
  }
}

// Load deed types for dropdown

enum ImageType { aerialPhoto, propertyImage }

enum FileType { approvedPlan, propertyMap, other }
