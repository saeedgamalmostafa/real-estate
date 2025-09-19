import 'package:flutter_base/src/features/converted_links/data/models/converted_link_model.dart';
import 'package:flutter_base/src/features/converted_links/domain/repositories/converted_links_repository.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/shared/base_model.dart';

class GetConvertedLinks {
  final ConvertedLinksRepository repository;

  GetConvertedLinks(this.repository);

  Future<Result<BaseModel<List<ConvertedLinkModel>>, Failure>> call() async {
    return await repository.getConvertedLinks();
  }
}
