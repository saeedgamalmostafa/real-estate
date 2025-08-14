part of '../imports/data_imports.dart';

abstract class MapRepository {
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> fetchPlayers(
      [String? searchQuery]);
}

class MapRepositoryImpl implements MapRepository {
  final MapRemoteDataSource remoteDataSource;

  MapRepositoryImpl({
    required this.remoteDataSource,
  });
  @override
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> fetchPlayers(
      [String? searchQuery]) async {
    return await remoteDataSource
        .fetchPlayers(searchQuery)
        .handleCallbackWithFailure();
  }
}
