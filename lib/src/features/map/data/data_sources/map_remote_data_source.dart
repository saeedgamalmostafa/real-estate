part of '../imports/data_imports.dart';

abstract class MapRemoteDataSource {
  Future<BaseModel<List<PlayerModel>>> fetchPlayers([String? searchQuery]);
}

class MapRemoteDataSourceImpl implements MapRemoteDataSource {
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
}
