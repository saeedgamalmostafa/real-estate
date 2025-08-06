part of '../../imports/presentaion_imports.dart';

final class LoginState extends Equatable {
  final BaseStatus baseStatus;
  final List<PlayerEntity> players;
  final String errorMessage;

  const LoginState({
    required this.baseStatus,
    required this.players,
    this.errorMessage = ConstantManager.emptyText,
  });

  factory LoginState.initial() {
    return const LoginState(
      baseStatus: BaseStatus.initial,
      players: [],
    );
  }

  LoginState copyWith({
    BaseStatus? baseStatus,
    List<PlayerEntity>? players,
    String? errorMessage,
  }) {
    return LoginState(
      baseStatus: baseStatus ?? this.baseStatus,
      players: players ?? this.players,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [
        baseStatus,
        players,
        errorMessage,
  ];
}
