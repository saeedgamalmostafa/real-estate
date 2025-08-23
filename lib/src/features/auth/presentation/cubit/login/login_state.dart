part of '../../imports/presentaion_imports.dart';

final class LoginState extends Equatable {
  final BaseStatus baseStatus;
  final String errorMessage;

  const LoginState({
    required this.baseStatus,
    this.errorMessage = ConstantManager.emptyText,
  });

  factory LoginState.initial() {
    return const LoginState(
      baseStatus: BaseStatus.initial,
    );
  }

  LoginState copyWith({
    BaseStatus? baseStatus,
    List<PlayerEntity>? players,
    String? errorMessage,
  }) {
    return LoginState(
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
