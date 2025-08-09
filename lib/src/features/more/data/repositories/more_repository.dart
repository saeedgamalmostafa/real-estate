part of '../imports/data_imports.dart';

abstract class MoreRepository {
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> fetchPlayers(
      [String? searchQuery]);
}

class MoreRepositoryImpl implements MoreRepository {
  final MoreRemoteDataSource remoteDataSource;

  MoreRepositoryImpl({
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
