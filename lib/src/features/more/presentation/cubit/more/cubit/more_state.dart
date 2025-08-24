part of 'more_cubit.dart';

class MoreState extends Equatable {
  final BaseStatus baseStatus;
  final TermsModel? terms;

  const MoreState({
    this.baseStatus = BaseStatus.initial,
    this.terms,
  });

  MoreState copyWith({
    BaseStatus? baseStatus,
    TermsModel? terms,
  }) {
    return MoreState(
      baseStatus: baseStatus ?? this.baseStatus,
      terms: terms ?? this.terms,
    );
  }

  @override
  List<Object?> get props => [baseStatus, terms];
}
