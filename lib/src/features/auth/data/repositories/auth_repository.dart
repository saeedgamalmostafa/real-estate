part of '../imports/data_imports.dart';

abstract class AuthRepository {
  Future<Result<BaseModel<UserModel>, Failure>> login(LoginParams param);
  Future<Result<BaseModel<List<DataModel>>, Failure>> getCities(int id);
  Future<Result<BaseModel<TermsModel>, Failure>> getTerms(int id);
  Future<Result<BaseModel, Failure>> signUp(SignUpParams param);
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

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> getCities(int id) async {
    return await remoteDataSource.getCities(id).handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel<TermsModel>, Failure>> getTerms(int id) async {
    return await remoteDataSource.getTerms(id).handleCallbackWithFailure();
  }

  @override
  Future<Result<BaseModel, Failure>> signUp(SignUpParams param) async {
    return await remoteDataSource.signUp(param).handleCallbackWithFailure();
  }
}
