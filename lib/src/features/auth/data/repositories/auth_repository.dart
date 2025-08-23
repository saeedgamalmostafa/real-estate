part of '../imports/data_imports.dart';

abstract class AuthRepository {
  Future<Result<BaseModel<UserModel>, Failure>> login(LoginParams param);
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<Result<BaseModel<UserModel>, Failure>> login(
      LoginParams params) async {
    final res =
        await remoteDataSource.login(params).handleCallbackWithFailure();

    res.whenSuccess((success) {
      final data = success.data;
      if (success.data == null) return;

      UserCubit.instance.setUserLoggedIn(user: data!, token: data.accessToken);
    });

    return res;
  }
}
