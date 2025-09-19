import 'package:flutter_base/src/core/error/exceptions.dart';
import 'package:flutter_base/src/core/shared/base_model.dart';
import 'package:flutter_base/src/features/converted_links/data/data_sources/converted_links_remote_data_source.dart';
import 'package:flutter_base/src/features/converted_links/domain/repositories/converted_links_repository.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../core/error/failure.dart';
import '../models/converted_link_model.dart';

class ConvertedLinksRepositoryImpl implements ConvertedLinksRepository {
  final ConvertedLinksRemoteDataSource remoteDataSource;

  ConvertedLinksRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<BaseModel<List<ConvertedLinkModel>>, Failure>> getConvertedLinks() async {
    try {
      final result = await remoteDataSource.getConvertedLinks();
      return Success(result);
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    } catch (e) {
      return Error(ServerFailure('Unexpected error occurred'));
    }
  }
}
