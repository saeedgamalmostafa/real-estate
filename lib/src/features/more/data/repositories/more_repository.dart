part of '../imports/data_imports.dart';

abstract class MoreRepository {
  Future<Result<BaseModel<UserModel>, Failure>> editProfile(SignUpParams param);

  Future<Result<BaseModel<List<SubscriptionsModel>>, Failure>>
      getSubscriptions();

  Future<Result<BaseModel<List<SocialMediaModel>>, Failure>> getSocialMedia();
}

class MoreRepositoryImpl implements MoreRepository {
  final MoreRemoteDataSource remoteDataSource;

  MoreRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Result<BaseModel<UserModel>, Failure>> editProfile(
      SignUpParams param) async {
    return await remoteDataSource
        .editProfile(param)
        .handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<SubscriptionsModel>>, Failure>>
      getSubscriptions() async {
    return await remoteDataSource
        .getSubscriptions()
        .handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<List<SocialMediaModel>>, Failure>>
      getSocialMedia() async {
    return await remoteDataSource.getSocialMedia().handleCallbackWithFailure();
  }
}
