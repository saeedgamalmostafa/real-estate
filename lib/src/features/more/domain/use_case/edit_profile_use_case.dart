part of '../imports/domain_imports.dart';

class EditProifleUseCase
    implements UseCase<BaseModel<UserModel>, SignUpParams> {
  final MoreRepository moreRep;
  EditProifleUseCase({required this.moreRep});

  @override
  Future<Result<BaseModel<UserModel>, Failure>> call(parmas) async {
    return await moreRep.editProfile(parmas);
  }
}
