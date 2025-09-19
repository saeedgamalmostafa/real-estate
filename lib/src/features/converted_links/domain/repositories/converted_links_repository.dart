import 'package:multiple_result/multiple_result.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/base_model.dart';
import '../../data/models/converted_link_model.dart';

abstract class ConvertedLinksRepository {
  Future<Result<BaseModel<List<ConvertedLinkModel>>, Failure>> getConvertedLinks();
}
