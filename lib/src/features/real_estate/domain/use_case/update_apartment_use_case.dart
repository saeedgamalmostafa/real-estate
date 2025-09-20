part of '../imports/domain_imports.dart';

class UpdateApartmentUseCase implements UseCase<BaseModel<String>, ApartmentListItem> {
  final RealEstateRepository realEstateRepository;

  const UpdateApartmentUseCase({required this.realEstateRepository});

  @override
  Future<Result<BaseModel<String>, Failure>> call(ApartmentListItem apartment) async {
    return await realEstateRepository.updateApartment(apartment);
  }
}
