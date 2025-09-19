import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/src/features/converted_links/domain/repositories/converted_links_repository.dart';
import 'package:flutter_base/src/features/converted_links/domain/usecases/get_converted_links.dart';

import '../../../../core/error/failure.dart';
import 'converted_links_state.dart';

class ConvertedLinksCubit extends Cubit<ConvertedLinksState> {
  final GetConvertedLinks getConvertedLinks;

  ConvertedLinksCubit({required this.getConvertedLinks})
      : super(ConvertedLinksInitial());

  Future<void> loadConvertedLinks() async {
    emit(ConvertedLinksLoading());
    final result = await getConvertedLinks();
    result.when(
      (links) => emit(ConvertedLinksLoaded(links: links.data ?? [])),
      (failure) =>
          emit(ConvertedLinksError(message: _mapFailureToMessage(failure))),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server error occurred';
      default:
        return 'Unexpected error occurred';
    }
  }
}
