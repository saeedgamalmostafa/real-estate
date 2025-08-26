part of '../imports/data_imports.dart';

abstract class AuthRemoteDataSource {
  Future<BaseModel<UserModel>> login(LoginParams params);
  Future<BaseModel<List<DataModel>>> getCities(int id);
  Future<BaseModel<TermsModel>> getTerms(int id);
  Future<BaseModel> signUp(SignUpParams params);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final NetworkService _dioService = sl<NetworkService>();

  @override
  Future<BaseModel<UserModel>> login(LoginParams param) async {
    return _dioService.callApi<BaseModel<UserModel>>(
      NetworkRequest(
        path: ApiConstants.login,
        method: RequestMethod.post,
        body: param.toJson(),
      ),
      mapper: (json) => BaseModel<UserModel>.fromJson(json,
          jsonToModel: (data) => UserModel.fromJson(data)),
    );
  }

  @override
  Future<BaseModel<List<DataModel>>> getCities(int id) async {
    return _dioService.callApi<BaseModel<List<DataModel>>>(
      NetworkRequest(
        path: ApiConstants.getCities,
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
  Future<BaseModel<TermsModel>> getTerms(int id) async {
    return _dioService.callApi<BaseModel<TermsModel>>(
        NetworkRequest(
          path: ApiConstants.getTerms,
          method: RequestMethod.get,
          queryParameters: {'id': id},
        ),
        mapper: (json) => BaseModel<TermsModel>.fromJson(
              json,
              jsonToModel: (raw) => TermsModel.fromJson(raw),
            ));
  }

  @override
  Future<BaseModel> signUp(SignUpParams params) async {
    return _dioService.callApi<BaseModel>(
      NetworkRequest(
        path: ApiConstants.register,
        method: RequestMethod.post,
        isFormData: true,
        body: params.toJson(),
      ),
      mapper: (json) => BaseModel.fromJson(json, jsonToModel: (rawData) {}),
    );
  }
}
