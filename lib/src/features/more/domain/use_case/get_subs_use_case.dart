part of '../imports/domain_imports.dart';

class GetSubsUseCase
    implements UseCaseWithoutParam<BaseModel<List<SubscriptionsModel>>> {
  final MoreRepository moreRep;
  GetSubsUseCase({required this.moreRep});

  @override
  Future<Result<BaseModel<List<SubscriptionsModel>>, Failure>> call() async {
    return await moreRep.getSubscriptions();
  }
}
