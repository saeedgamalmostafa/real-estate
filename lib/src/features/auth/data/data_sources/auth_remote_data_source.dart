
part of '../imports/data_imports.dart';

abstract class AuthRemoteDataSource {
  Future<BaseModel<List<PlayerModel>>> fetchPlayers([String? searchQuery]);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<BaseModel<List<PlayerModel>>> fetchPlayers(
      [String? searchQuery]) async {
    final NetworkRequest networkRequest = NetworkRequest(
      path: ApiConstants.players,
      method: RequestMethod.get,
      queryParameters: {'search': searchQuery},
    );
    return await sl<NetworkService>().callApi(networkRequest,
        mapper: ((json) => (json as List)
            .map((e) => PlayerModel.fromJson(e as Map<String, dynamic>))
            .toList()));
  }
}
