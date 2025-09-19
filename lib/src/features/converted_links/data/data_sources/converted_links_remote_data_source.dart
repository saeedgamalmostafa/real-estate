import 'package:dio/dio.dart';
import 'package:flutter_base/src/core/error/exceptions.dart';
import 'package:flutter_base/src/features/converted_links/data/models/converted_link_model.dart';

import '../../../../config/res/constants_manager.dart';
import '../../../../core/network/dio_service.dart';
import '../../../../core/network/network_request.dart';
import '../../../../core/network/network_service.dart';
import '../../../../core/shared/base_model.dart';

abstract class ConvertedLinksRemoteDataSource {
  Future<BaseModel<List<ConvertedLinkModel>>> getConvertedLinks();
}

class ConvertedLinksRemoteDataSourceImpl
    implements ConvertedLinksRemoteDataSource {
  ConvertedLinksRemoteDataSourceImpl();

  final NetworkService _dioService = sl<NetworkService>();

  @override
  Future<BaseModel<List<ConvertedLinkModel>>> getConvertedLinks() async {
    return _dioService.callApi<BaseModel<List<ConvertedLinkModel>>>(
      NetworkRequest(
        path: 'Systeam/Systeam/ConvertedLinks',
        method: RequestMethod.get,
      ),
      mapper: (json) => BaseModel<List<ConvertedLinkModel>>.fromJson(
        json,
        jsonToModel: (raw) => (raw as List)
            .map((item) => ConvertedLinkModel.fromJson(item))
            .toList(),
      ),
    );
  }
}
