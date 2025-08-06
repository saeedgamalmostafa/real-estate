part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final List<File> files;

  const SignUpState({
    this.files = const [],
  });

  SignUpState copyWith({
    List<File>? files,
  }) {
    return SignUpState(
      files: files ?? this.files,
    );
  }

  @override
  List<Object> get props => [files];
}
