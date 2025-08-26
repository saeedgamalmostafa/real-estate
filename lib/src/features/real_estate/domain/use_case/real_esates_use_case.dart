part of '../imports/domain_imports.dart';

class GetNeberhoodUseCase implements UseCase<BaseModel<List<DataModel>>, int> {
  final RealEstateRepository realEstateRepository;
  GetNeberhoodUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call(param) async {
    return await realEstateRepository.getNeberhood(param);
  }
}

class GetRegionsUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;
  GetRegionsUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getRegions();
  }
}

class GetDeedTypesUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;
  GetDeedTypesUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getDeedTypes();
  }
}

class GetEstateUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;
  GetEstateUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEstate();
  }
}

class GetEntranceTypesUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;
  GetEntranceTypesUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEntranceTypes();
  }
}

class GetEstatTypeUseCase
    implements UseCaseWithoutParam<BaseModel<List<DataModel>>> {
  final RealEstateRepository realEstateRepository;
  GetEstatTypeUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<List<DataModel>>, Failure>> call() async {
    return await realEstateRepository.getEstatType();
  }
}
