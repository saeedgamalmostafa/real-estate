part of '../../imports/presentaion_imports.dart';

final class AddAdminState extends Equatable {
  final BaseStatus baseStatus;
  final List<PlayerEntity> players;
  final String errorMessage;

  const AddAdminState({
    required this.baseStatus,
    required this.players,
    this.errorMessage = ConstantManager.emptyText,
  });

  factory AddAdminState.initial() {
    return const AddAdminState(
      baseStatus: BaseStatus.initial,
      players: [],
    );
  }

  AddAdminState copyWith({
    BaseStatus? baseStatus,
    List<PlayerEntity>? players,
    String? errorMessage,
  }) {
    return AddAdminState(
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
