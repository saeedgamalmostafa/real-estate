import 'package:flutter_base/src/core/shared/base_model.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../core/error/failure.dart';
import '../../data/imports/data_imports.dart';
import '../../data/models/social_media_model.dart';

class GetSocialMediaUseCase {
  final MoreRepository repository;

  GetSocialMediaUseCase({required this.repository});

  Future<Result<BaseModel<List<SocialMediaModel>>, Failure>> call() async {
    return await repository.getSocialMedia();
  }
}
