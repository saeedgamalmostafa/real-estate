part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final List<File> files;
  final bool aggredToTerms;
  const SignUpState({
    this.aggredToTerms = false,
    this.files = const [],
  });

  SignUpState copyWith({
    bool? aggredToTerms,
    List<File>? files,
  }) {
    return SignUpState(
      aggredToTerms: aggredToTerms ?? this.aggredToTerms,
      files: files ?? this.files,
    );
  }

  @override
  List<Object> get props => [files, aggredToTerms];
}
