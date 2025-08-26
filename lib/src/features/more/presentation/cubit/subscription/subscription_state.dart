part of 'subscription_cubit.dart';

class SubscriptionState extends Equatable {
  final BaseStatus status;
  final List<SubscriptionsModel> subsList;

  const SubscriptionState({
    this.status = BaseStatus.initial,
    this.subsList = const [],
  });

  SubscriptionState copyWith({
    BaseStatus? status,
    List<SubscriptionsModel>? subsList,
  }) {
    return SubscriptionState(
      status: status ?? this.status,
      subsList: subsList ?? this.subsList,
    );
  }

  @override
  List<Object?> get props => [status, subsList];
}
