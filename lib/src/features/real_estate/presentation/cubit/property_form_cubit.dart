import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../auth/data/models/city_model.dart';
import '../../domain/imports/domain_imports.dart';

part 'property_form_state.dart';

class PropertyFormCubit extends Cubit<PropertyFormState> {
  final GetRegionsUseCase _getRegionsUseCase;
  final GetNeberhoodUseCase _getNeighborhoodsUseCase;
  final GetDeedTypesUseCase _getDeedTypesUseCase;
  final GetEstateUseCase _getEstatesUseCase;
  final GetEntranceTypesUseCase _getEntranceTypesUseCase;
  final GetEstatTypeUseCase _getEstateTypesUseCase;

  PropertyFormCubit({
    required GetRegionsUseCase getRegionsUseCase,
    required GetNeberhoodUseCase getNeighborhoodsUseCase,
    required GetDeedTypesUseCase getDeedTypesUseCase,
    required GetEstateUseCase getEstatesUseCase,
    required GetEntranceTypesUseCase getEntranceTypesUseCase,
    required GetEstatTypeUseCase getEstateTypesUseCase,
  })  : _getRegionsUseCase = getRegionsUseCase,
        _getNeighborhoodsUseCase = getNeighborhoodsUseCase,
        _getDeedTypesUseCase = getDeedTypesUseCase,
        _getEstatesUseCase = getEstatesUseCase,
        _getEntranceTypesUseCase = getEntranceTypesUseCase,
        _getEstateTypesUseCase = getEstateTypesUseCase,
        super(const PropertyFormState());

  Future<void> loadInitialData() async {
    await Future.wait([
      _loadRegions(),
      _loadDeedTypes(),
      _loadEstateTypes(),
      _loadEntranceTypes(),
      _loadEstates(),
    ]);
  }

  Future<void> _loadRegions() async {
    emit(state.copyWith(regionsStatus: PropertyFormStatus.loading));
    final result = await _getRegionsUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          regions: data.data ?? [],
          regionsStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          regionsStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  Future<void> _loadDistricts(int regionId) async {
    emit(state.copyWith(districtsStatus: PropertyFormStatus.loading));
    final result = await _getNeighborhoodsUseCase(regionId);

    result.when(
      (data) {
        emit(state.copyWith(
          districts: data.data ?? [],
          districtsStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          districtsStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  Future<void> _loadDeedTypes() async {
    emit(state.copyWith(deedTypesStatus: PropertyFormStatus.loading));
    final result = await _getDeedTypesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          deedTypes: data.data ?? [],
          deedTypesStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          deedTypesStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  Future<void> _loadEstates() async {
    emit(state.copyWith(estatesStatus: PropertyFormStatus.loading));
    final result = await _getEstatesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estates: data.data ?? [],
          estatesStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          estatesStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  Future<void> _loadEntranceTypes() async {
    emit(state.copyWith(entranceTypesStatus: PropertyFormStatus.loading));
    final result = await _getEntranceTypesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          entranceTypes: data.data ?? [],
          entranceTypesStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          entranceTypesStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  Future<void> _loadEstateTypes() async {
    emit(state.copyWith(estateTypesStatus: PropertyFormStatus.loading));
    final result = await _getEstateTypesUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estateTypes: data.data ?? [],
          estateTypesStatus: PropertyFormStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          estateTypesStatus: PropertyFormStatus.failure,
          errorMessage: error.responseMessage,
        ));
      },
    );
  }

  void onRegionSelected(DataModel? region) {
    if (region == null) return;

    emit(state.copyWith(
      selectedRegion: region,
      selectedDistrict: null,
      districts: const [],
    ));

    _loadDistricts(region.id!);
  }

  void onDistrictSelected(DataModel? district) {
    emit(state.copyWith(selectedDistrict: district));
  }

  void onDeedTypeSelected(DataModel? deedType) {
    emit(state.copyWith(selectedDeedType: deedType));
  }

  void onEstateSelected(DataModel? estate) {
    emit(state.copyWith(selectedEstate: estate));
  }

  void onEntranceTypeSelected(DataModel? entranceType) {
    emit(state.copyWith(selectedEntranceType: entranceType));
  }

  void onEstateTypeSelected(DataModel? estateType) {
    emit(state.copyWith(selectedEstateType: estateType));
  }
}