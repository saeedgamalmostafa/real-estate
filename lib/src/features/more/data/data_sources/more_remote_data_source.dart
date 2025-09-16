part of '../imports/data_imports.dart';

abstract class MoreRemoteDataSource {
  Future<BaseModel<UserModel>> editProfile(SignUpParams params);
  Future<BaseModel<List<SubscriptionsModel>>> getSubscriptions();
  Future<BaseModel<List<SocialMediaModel>>> getSocialMedia();
}

class MoreRemoteDataSourceImpl implements MoreRemoteDataSource {
  final NetworkService _dioService = sl<NetworkService>();

  @override
  Future<BaseModel<UserModel>> editProfile(SignUpParams params) async {
    return _dioService.callApi<BaseModel<UserModel>>(
      NetworkRequest(
        path: ApiConstants.register,
        method: RequestMethod.post,
        isFormData: true,
        body: params.toJson(),
      ),
      mapper: (json) => BaseModel.fromJson(json,
          jsonToModel: (rawData) => UserModel.fromJson(rawData)),
    );
  }

  @override
  Future<BaseModel<List<SubscriptionsModel>>> getSubscriptions() async {
    return _dioService.callApi<BaseModel<List<SubscriptionsModel>>>(
      NetworkRequest(
        path: ApiConstants.getSubscriptions,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<SubscriptionsModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => SubscriptionsModel.fromJson(e)).toList();
        },
      ),
    );
  }

  @override
  Future<BaseModel<List<SocialMediaModel>>> getSocialMedia() async {
    return _dioService.callApi<BaseModel<List<SocialMediaModel>>>(
      NetworkRequest(
        path: ApiConstants.getSocialMedia,
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<SocialMediaModel>>.fromJson(
        json,
        jsonToModel: (raw) {
          final list = raw as List<dynamic>;
          return list.map((e) => SocialMediaModel.fromJson(e)).toList();
        },
      ),
    );
  }
}
