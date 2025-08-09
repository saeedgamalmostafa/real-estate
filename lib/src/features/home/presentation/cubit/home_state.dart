part of '../imports/presentaion_imports.dart';

final class HomeState extends Equatable {
  final BaseStatus baseStatus;
  final String errorMessage;
  final int index;

  const HomeState({
    required this.baseStatus,
    this.index = 0,
    this.errorMessage = ConstantManager.emptyText,
  });

  factory HomeState.initial(int? index) {
    return HomeState(
      baseStatus: BaseStatus.initial,
      index: index ?? 0,
    );
  }

  HomeState copyWith({
    BaseStatus? baseStatus,
    String? errorMessage,
    int? index,
  }) {
    return HomeState(
      baseStatus: baseStatus ?? this.baseStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      index: index ?? this.index,
    );
  }

  @override
  List<Object> get props => [
        baseStatus,
        errorMessage,
        index,
      ];
}
