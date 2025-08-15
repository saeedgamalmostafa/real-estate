part of '../imports/data_imports.dart';

abstract class RealEstateRepository {
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> fetchPlayers(
      [String? searchQuery]);
}

class RealEstateRepositoryImpl implements RealEstateRepository {
  final RealEstateRemoteDataSource remoteDataSource;

  RealEstateRepositoryImpl({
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
