part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final List<File> files;
  final bool aggredToTerms;
  final List<DataModel> cities;
  final BaseStatus baseStatus;
  final int selectedCityId;
  final TermsModel? terms;

  const SignUpState({
    this.baseStatus = BaseStatus.initial,
    this.aggredToTerms = false,
    this.files = const [],
    this.cities = const [],
    this.selectedCityId = 0,
    this.terms,
  });

  SignUpState copyWith({
    TermsModel? terms,
    BaseStatus? baseStatus,
    List<DataModel>? cities,
    bool? aggredToTerms,
    List<File>? files,
    int? selectedCityId,
  }) {
    return SignUpState(
      terms: terms ?? this.terms,
      selectedCityId: selectedCityId ?? this.selectedCityId,
      baseStatus: baseStatus ?? this.baseStatus,
      cities: cities ?? this.cities,
      aggredToTerms: aggredToTerms ?? this.aggredToTerms,
      files: files ?? this.files,
    );
  }

  @override
  List<Object> get props =>
      [files, aggredToTerms, cities, baseStatus, selectedCityId, terms ?? 0];
}
