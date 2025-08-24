part of '../imports/domain_imports.dart';

class GetBooksUseCase
    implements UseCase<BaseModel<List<PlayerEntity>>, String> {
  final MoreRepository homeRepo;
  GetBooksUseCase({required this.homeRepo});

  @override
  Future<Result<BaseModel<List<PlayerEntity>>, Failure>> call(
      [String? param]) async {
    return await homeRepo.fetchPlayers(param);
  }
}

class EditProifleUseCase
    implements UseCase<BaseModel<UserModel>, SignUpParams> {
  final MoreRepository moreRep;
  EditProifleUseCase({required this.moreRep});

  @override
  Future<Result<BaseModel<UserModel>, Failure>> call(parmas) async {
    return await moreRep.editProfile(parmas);
  }
}
