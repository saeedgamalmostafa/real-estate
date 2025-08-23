import 'package:equatable/equatable.dart';

class Failure extends Equatable {
  final String responseMessage;

  const Failure(this.responseMessage);
  @override
  List<Object> get props => [responseMessage];
}

class ServerFailure extends Failure {
  const ServerFailure(super.responseMessage);

  @override
  List<Object> get props => [responseMessage];
}
