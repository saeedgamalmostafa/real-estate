part of '../imports/data_imports.dart';

abstract class RealEstateRepository {
  Future<Result<BaseModel<List<DataModel>>, Failure>> getNeberhood(int id);

  Future<Result<BaseModel<List<DataModel>>, Failure>> getRegions();

  Future<Result<BaseModel<List<DataModel>>, Failure>> getDeedTypes();

  Future<Result<BaseModel<List<DataModel>>, Failure>> getEstate();

  Future<Result<BaseModel<List<DataModel>>, Failure>> getEntranceTypes();

  Future<Result<BaseModel<List<DataModel>>, Failure>> getEstatType();

  Future<Result<BaseModel<List<PropertyDetailsModel>>, Failure>>
      getAllProperties();

  Future<Result<BaseModel, Failure>> addProperty(AddPropertyParams param);
}

class RealEstateRepositoryImpl implements RealEstateRepository {
  final RealEstateRemoteDataSource remoteDataSource;

  RealEstateRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getNeberhood(int id) {
    return remoteDataSource.getNeberhood(id).handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getRegions() async {
    return remoteDataSource.getRegions().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getDeedTypes() async {
    return remoteDataSource.getDeedTypes().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getEstate() async {
    return remoteDataSource.getEstate().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getEntranceTypes() async {
    return remoteDataSource.getEntranceTypes().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getEstatType() async {
    return remoteDataSource.getEstatType().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<PropertyDetailsModel>>, Failure>>
      getAllProperties() async {
    return remoteDataSource.getAllProperties().handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel, Failure>> addProperty(
      AddPropertyParams param) async {
    return remoteDataSource.addProperty(param).handleCallbackWithFailure();
  }
}
