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

class GetTermsUseCase implements UseCase<BaseModel<TermsModel>, int> {
  final AuthRepository authRepo;
  GetTermsUseCase({required this.authRepo});

  @override
  Future<Result<BaseModel<TermsModel>, Failure>> call(parmas) async {
    return await authRepo.getTerms(parmas);
  }
}

class SignUpUseCase implements UseCase<BaseModel, SignUpParams> {
  final AuthRepository authRepo;
  SignUpUseCase({required this.authRepo});

  @override
  Future<Result<BaseModel, Failure>> call(parmas) async {
    return await authRepo.signUp(parmas);
  }
}

class SignUpParams {
  final int? id;
  final String email;
  final String phone;
  final String name;
  final int cityId;
  final String entityName;
  final List<File> files;

  SignUpParams({
    this.id,
    required this.email,
    required this.phone,
    required this.name,
    required this.cityId,
    required this.entityName,
    required this.files,
  });

// to edit profile pass user id

  Map<String, dynamic> toJson() {
    return {
      'RoleId': 1,
      'Password': '12345',
      'Id': id ?? 0,
      "Email": email,
      "PhoneNumber": phone,
      "UserName": name,
      "CityId": cityId,
      "CompanyName": entityName,
      "Files": files.map((f) => f.path).toList(),
    };
  }
}
