part of '../imports/data_imports.dart';

abstract class RealEstateRemoteDataSource {
  Future<BaseModel<InitPropertyByLocationModel>> getPropertyByLocation(
      LatLng location);

  Future<BaseModel<List<DataModel>>> getNeberhood(int id);

  Future<BaseModel<List<DataModel>>> getRegions();

  Future<BaseModel<List<DataModel>>> getDeedTypes();

  Future<BaseModel<List<DataModel>>> getEstate();

  Future<BaseModel<List<DataModel>>> getEntranceTypes();

  Future<BaseModel<List<DataModel>>> getEstatTypeLookup();

  Future<BaseModel<List<PropertyDetailsModel>>> getAllProperties(
      GetAllPropertiesUseCaseWithFilter params);

  Future<BaseModel> addProperty(AddPropertyParams params);

  Future<BaseModel<String>> updateApartment(ApartmentListItem apartment);
}

class RealEstateRemoteDataSourceImpl implements RealEstateRemoteDataSource {
  final NetworkService _dioService = sl<NetworkService>();

  @override
  Future<BaseModel<InitPropertyByLocationModel>> getPropertyByLocation(
      LatLng location) async {
    return _dioService.callApi<BaseModel<InitPropertyByLocationModel>>(
      NetworkRequest(
        path: ApiConstants.getPropertyByLocation,
        method: RequestMethod.get,
        queryParameters: {
          'Lat': location.latitude,
          'Lng': location.longitude,
        },
      ),
      mapper: (json) => BaseModel<InitPropertyByLocationModel>.fromJson(
        json,
        jsonToModel: (raw) {
          return InitPropertyByLocationModel.fromJson(raw);
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getNeberhood(int id) async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getDistricts,
        method: RequestMethod.get,
        queryParameters: {'id': id},
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getRegions() async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getRegions,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getDeedTypes() async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getDeedTypes,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getEstate() async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getEstates,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getEntranceTypes() async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getEntranceTypes,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getEstatTypeLookup() async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getEstatesTypes,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<DataModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => DataModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<PropertyDetailsModel>>> getAllProperties(
      GetAllPropertiesUseCaseWithFilter params) async {
    return _dioService.callApi<BaseModel<List<PropertyDetailsModel>>>(
      NetworkRequest(
        path: params.typeId == null
            ? "${ApiConstants.getProperties}?UserId=${UserCubit.instance.user.id}"
            : "${ApiConstants.getProperties}?UserId=${UserCubit.instance.user.id}&TypeId=${params.typeId}",
        // path: "${ApiConstants.getProperties}?UserId=${UserCubit.instance.user.id}?typeId=${params.typeId}",
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<PropertyDetailsModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => PropertyDetailsModel.fromJson(e)).toList();
        },
      ),
    );
  }

  Future<BaseModel<List<PropertyDetailsModel>>> getAllPropertiesByUserId(
      {String? typeId}) async {
    return _dioService.callApi<BaseModel<List<PropertyDetailsModel>>>(
      NetworkRequest(
        path:
            "${ApiConstants.getProperties}?UserId=${sl<UserModel>().id}?typeId=$typeId",
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<PropertyDetailsModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => PropertyDetailsModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel> addProperty(AddPropertyParams params) async {
    return _dioService.callApi<BaseModel>(
      NetworkRequest(
        path: ApiConstants.addRealEstate,
        method: RequestMethod.post,
        // body: params.toJson(),
        queryParameters: params.toJson()
      ),
      mapper: (json) => BaseModel.fromJson(json, jsonToModel: (rawData) {}),
    );
  }

  @override
  Future<BaseModel<String>> updateApartment(ApartmentListItem apartment) async {
    print('Sending update request for apartment: ${apartment.toJson()}');
    return _dioService.callApi<BaseModel<String>>(
      NetworkRequest(
        path: ApiConstants.updateApartment,
        method: RequestMethod.post,
        body: apartment.toJson(),
      ),
      mapper: (json) => BaseModel.fromJson(json, jsonToModel: (rawData) {
        return "";
      }),
    );
  }
}
