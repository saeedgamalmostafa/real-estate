part of 'lang_cubit.dart';


final class LangState extends Equatable {
  final String lang;

  const LangState({required this.lang});

  LangState copyWith({String? lang}) {
    return LangState(
      lang: lang ?? this.lang,
    );
  }

  @override
  List<Object> get props => [lang];
}
