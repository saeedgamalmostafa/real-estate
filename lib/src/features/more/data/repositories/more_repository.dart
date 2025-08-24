part of '../imports/data_imports.dart';

abstract class MoreRepository {
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> fetchPlayers(
      [String? searchQuery]);

  Future<Result<BaseModel<UserModel>, Failure>> editProfile(SignUpParams param);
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

  @override
  Future<Result<BaseModel<UserModel>, Failure>> editProfile(
      SignUpParams param) async {
    return await remoteDataSource
        .editProfile(param)
        .handleCallbackWithFailure();
  }
}
