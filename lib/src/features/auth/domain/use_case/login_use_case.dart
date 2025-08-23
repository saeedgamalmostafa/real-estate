part of '../imports/domain_imports.dart';

class LoginUseCase implements UseCase<BaseModel<UserModel>, LoginParams> {
  final AuthRepository authRepo;
  LoginUseCase({required this.authRepo});

  @override
  Future<Result<BaseModel<UserModel>, Failure>> call(parmas) async {
    return await authRepo.login(parmas);
  }
}

class LoginParams {
  final String emailOrPhone;
  final String code;
  LoginParams({required this.emailOrPhone, required this.code});

  Map<String, dynamic> toJson() {
    return {
      'userName': emailOrPhone,
      'code': code,
    };
  }
}
