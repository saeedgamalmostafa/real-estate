part of '../imports/data_imports.dart';

abstract class MoreRemoteDataSource {
  Future<BaseModel<List<PlayerModel>>> fetchPlayers([String? searchQuery]);

  Future<BaseModel<UserModel>> editProfile(SignUpParams params);
}

class MoreRemoteDataSourceImpl implements MoreRemoteDataSource {
  final NetworkService _dioService = sl<NetworkService>();
  @override
  Future<BaseModel<List<PlayerModel>>> fetchPlayers(
      [String? searchQuery]) async {
    final NetworkRequest networkRequest = NetworkRequest(
      path: ApiConstants.players,
      method: RequestMethod.get,
      queryParameters: {'search': searchQuery},
    );
    return await sl<NetworkService>().callApi(
      networkRequest,
    );
  }

  @override
  Future<BaseModel<UserModel>> editProfile(SignUpParams params) async {
    return _dioService.callApi<BaseModel<UserModel>>(
      NetworkRequest(
        path: ApiConstants.register,
        method: RequestMethod.post,
        isFormData: true,
        body: params.toJson(),
      ),
      mapper: (json) => BaseModel.fromJson(json,
          jsonToModel: (rawData) => UserModel.fromJson(rawData)),
    );
  }
}
