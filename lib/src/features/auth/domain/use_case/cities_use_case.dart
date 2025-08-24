part of '../imports/domain_imports.dart';

class GetCitiesUseCase
    implements UseCaseWithoutParam<BaseModel<List<CityModel>>> {
  final AuthRepository authRepo;
  GetCitiesUseCase({required this.authRepo});

  @override
  Future<Result<BaseModel<List<CityModel>>, Failure>> call(
      [String? param]) async {
    return await authRepo.getCities();
  }
}
