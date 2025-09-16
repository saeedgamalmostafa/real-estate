part of 'more_cubit.dart';

class MoreState extends Equatable {
  final BaseStatus baseStatus;
  final TermsModel? terms;
  final List<SocialMediaModel> socialMediaList;
  final String? errorMessage;

  const MoreState({
    this.baseStatus = BaseStatus.initial,
    this.terms,
    this.socialMediaList = const [],
    this.errorMessage,
  });

  MoreState copyWith({
    BaseStatus? baseStatus,
    TermsModel? terms,
    List<SocialMediaModel>? socialMediaList,
    String? errorMessage,
  }) {
    return MoreState(
      baseStatus: baseStatus ?? this.baseStatus,
      terms: terms ?? this.terms,
      socialMediaList: socialMediaList ?? this.socialMediaList,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [baseStatus, terms, socialMediaList, errorMessage];
}
