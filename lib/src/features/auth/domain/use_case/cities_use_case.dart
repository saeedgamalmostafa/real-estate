part of '../imports/domain_imports.dart';

class GetCitiesUseCase implements UseCase<BaseModel<List<DataModel>>, int> {
  final AuthRepository authRepo;
  GetCitiesUseCase({required this.authRepo});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call(id) async {
    return await authRepo.getCities(id);
  }
}
