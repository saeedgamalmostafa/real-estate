import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';

part 'more_state.dart';

class MoreCubit extends Cubit<MoreState> {
  final GetTermsUseCase getTermsUseCase;
  MoreCubit({required this.getTermsUseCase}) : super(const MoreState());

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
}
