part of '../../imports/presentaion_imports.dart';

final class AddAdminState extends Equatable {
  final BaseStatus baseStatus;
  final String errorMessage;

  const AddAdminState({
    required this.baseStatus,
    this.errorMessage = ConstantManager.emptyText,
  });

  factory AddAdminState.initial() {
    return const AddAdminState(
      baseStatus: BaseStatus.initial,
    );
  }

  AddAdminState copyWith({
    BaseStatus? baseStatus,
    String? errorMessage,
  }) {
    return AddAdminState(
      baseStatus: baseStatus ?? this.baseStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [
        baseStatus,
        errorMessage,
      ];
}
