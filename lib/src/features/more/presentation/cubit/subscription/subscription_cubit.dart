import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/features/more/data/imports/data_imports.dart';
import 'package:flutter_base/src/features/more/domain/imports/domain_imports.dart';

part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  final GetSubsUseCase getSubsUseCase;
  SubscriptionCubit({required this.getSubsUseCase})
      : super(const SubscriptionState()) {
    getSubs();
  }

  Future<void> getSubs() async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await getSubsUseCase();
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(
            state.copyWith(subsList: success.data, status: BaseStatus.success));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }
}
