import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/features/converted_links/data/models/converted_link_model.dart';

abstract class ConvertedLinksState extends Equatable {
  const ConvertedLinksState();

  @override
  List<Object> get props => [];
}

class ConvertedLinksInitial extends ConvertedLinksState {}

class ConvertedLinksLoading extends ConvertedLinksState {}

class ConvertedLinksLoaded extends ConvertedLinksState {
  final List<ConvertedLinkModel> links;

  const ConvertedLinksLoaded({required this.links});

  @override
  List<Object> get props => [links];
}

class ConvertedLinksError extends ConvertedLinksState {
  final String message;

  const ConvertedLinksError({required this.message});

  @override
  List<Object> get props => [message];
}
