part of '../imports/data_imports.dart';

abstract class AuthRemoteDataSource {
  Future<BaseModel<UserModel>> login(LoginParams params);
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
}
