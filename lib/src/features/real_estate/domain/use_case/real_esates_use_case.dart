part of '../imports/domain_imports.dart';

class GetNeberhoodUseCase implements UseCase<BaseModel<List<DataModel>>, int> {
  final RealEstateRepository realEstateRepository;

  GetNeberhoodUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call(param) async {
    return await realEstateRepository.getNeberhood(param);
  }
}

class GetPropertyByLocationUseCase
    implements UseCase<BaseModel<InitPropertyByLocationModel>, LatLng> {
  final RealEstateRepository realEstateRepository;

  GetPropertyByLocationUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<InitPropertyByLocationModel>, Failure>> call(
      param) async {
    return await realEstateRepository.getPropertyByLocation(param);
  }
}

class GetRegionsUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;

  GetRegionsUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getRegions();
  }
}

class GetDeedTypesUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;

  GetDeedTypesUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getDeedTypes();
  }
}

class GetEstateUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;

  GetEstateUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEstate();
  }
}

class GetEntranceTypesUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;

  GetEntranceTypesUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEntranceTypes();
  }
}

class GetEstatTypeLookupUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;

  GetEstatTypeLookupUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEstatTypeLookup();
  }
}

class GetAllPropertiesUseCase
    implements
        UseCase<BaseModel<List<PropertyDetailsModel>>,
            GetAllPropertiesUseCaseWithFilter> {
  final RealEstateRepository getAllPropertiesRepository;

  GetAllPropertiesUseCase({required this.getAllPropertiesRepository});

  @override
  Future<Result<BaseModel<List<PropertyDetailsModel>>, Failure>> call(
      GetAllPropertiesUseCaseWithFilter params) async {
    return await getAllPropertiesRepository.getAllProperties(params);
  }
}

class GetAllPropertiesUseCaseWithFilter {
  final int? typeId;

  GetAllPropertiesUseCaseWithFilter({this.typeId});
}

class AddPropertyUseCase implements UseCase<BaseModel, AddPropertyParams> {
  final RealEstateRepository realEstateRepository;

  AddPropertyUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel, Failure>> call(params) async {
    return await realEstateRepository.addProperty(params);
  }
}

class AddPropertyParams {
  final int id;
  final String title;
  final int cityId;
  final int regionId;
  final int districtId;
  final int estateTypeLookupId;
  final int stateTypeId;
  final int deedTypeId;

  final int area;
  final int propertyFacadeId;
  final int entranceTypeId;
  final int streetCount;
  final int? streetWidth1;
  final int? streetWidth2;
  final int? streetWidth3;
  final int? streetWidth4;

  final int userId;
  final double price;
  final double annualIncome;
  final String? details;
  final int? floorCount;
  final int? apartmentCount;

  // Files
  final List<File> stateImgsCollection; // multiple
  final File? approvedPlanImg;
  final File? propertySketchImg;
  final List<File> aerialPhotoImgs; // multiple or one
  final File? additionalFile;
  final double? lat;
  final double? lng;

  AddPropertyParams({
    this.id = 0,
    required this.title,
    required this.cityId,
    required this.regionId,
    required this.districtId,
    required this.estateTypeLookupId,
    required this.stateTypeId,
    required this.deedTypeId,
    required this.area,
    required this.propertyFacadeId,
    required this.entranceTypeId,
    required this.streetCount,
    this.streetWidth1,
    this.streetWidth2,
    this.streetWidth3,
    this.streetWidth4,
    required this.userId,
    required this.price,
    required this.annualIncome,
    this.details,
    this.floorCount,
    this.apartmentCount,
    this.stateImgsCollection = const [],
    this.approvedPlanImg,
    this.propertySketchImg,
    this.aerialPhotoImgs = const [],
    this.additionalFile,
    this.lat,
    this.lng,
  });

  Map<String, dynamic> toJson() {
    return {
      "Id": id,
      "Title": title,
      "CityId": cityId,
      "RegionId": regionId,
      "DistrictId": districtId,
      "EStatTypeLookupId": estateTypeLookupId,
      "StateTypeId": stateTypeId,
      "DeedTypeId": deedTypeId,
      "Area": area,
      "PropertyFacadeId": propertyFacadeId,
      "EntranceTypeId": entranceTypeId,
      "StreetCount": streetCount,
      "StreetWidth1": streetWidth1,
      "StreetWidth2": streetWidth2,
      "StreetWidth3": streetWidth3,
      "StreetWidth4": streetWidth4,
      "UserId": userId,
      "Price": price,
      "AnnualIncome": annualIncome,
      "Details": details,
      "FloorCount": floorCount,
      "ApartmentCount": apartmentCount,
      "StateImgsCollection": stateImgsCollection.map((f) => f.path).toList(),
      "ApprovedPlanImg": approvedPlanImg?.path,
      "PropertySketchImg": propertySketchImg?.path,
      "AerialPhotoImg": aerialPhotoImgs.map((f) => f.path).toList(),
      "AdditionalFilesCollection": additionalFile?.path,
      "Lat": 0.0,
      "Lng": 0.0,
    };
  }
}
