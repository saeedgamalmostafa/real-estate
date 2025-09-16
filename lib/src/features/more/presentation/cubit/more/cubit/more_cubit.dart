import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:flutter_base/src/features/more/data/models/social_media_model.dart';
import 'package:multiple_result/multiple_result.dart';

import '../../../../domain/use_case/get_social_media_use_case.dart';

part 'more_state.dart';

class MoreCubit extends Cubit<MoreState> {
  final GetTermsUseCase getTermsUseCase;
  final GetSocialMediaUseCase getSocialMediaUseCase;
  
  MoreCubit({
    required this.getTermsUseCase,
    required this.getSocialMediaUseCase,
  }) : super(const MoreState());

  Future<void> getTerms(int id) async {
    emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getTermsUseCase(id);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(
            terms: success.data, baseStatus: BaseStatus.success));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }
  
  Future<void> getSocialMedia() async {
    emit(state.copyWith(baseStatus: BaseStatus.loading));
    
    final result = await getSocialMediaUseCase();
    
    result.when(
      (socialMediaList) {
        emit(state.copyWith(
          baseStatus: BaseStatus.success,
          socialMediaList: socialMediaList.data,
          errorMessage: null,
        ));
      },
      (failure) {
        emit(state.copyWith(
          baseStatus: BaseStatus.error,
          errorMessage: failure.responseMessage,
          socialMediaList: const [],
        ));
      },
    );
  }
}
