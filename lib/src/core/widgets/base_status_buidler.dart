import 'package:flutter/material.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';

import '../../config/language/locale_keys.g.dart';
import '../shared/base_state.dart';
import 'custom_loading.dart';

class BaseStatusBuilder extends StatelessWidget {
  final BaseStatus baseStatus;
  final WidgetBuilder onSuccess;
  final WidgetBuilder? onError;
  final WidgetBuilder? onInitial;
  final WidgetBuilder? onLoading;
  final WidgetBuilder? onPartialyLoading;
  final String? errorMessage;
  const BaseStatusBuilder({
    super.key,
    required this.baseStatus,
    required this.onSuccess,
    this.onError,
    this.onInitial,
    this.onPartialyLoading,
    this.onLoading,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    switch (baseStatus) {
      case BaseStatus.partialyLoading:
        return onPartialyLoading != null
            ? onPartialyLoading!(context)
            : CustomLoading.showLoadingView();
      case BaseStatus.success:
      case BaseStatus.loadingMore:
        return onSuccess(context);
      case BaseStatus.error:
        return onError != null
            ? onError!(context)
            : CenterErrorWidget(
                message: errorMessage ?? LocaleKeys.exceptionError);
      case BaseStatus.initial:
        return onInitial != null
            ? onInitial!(context)
            : CustomLoading.showLoadingView();
      case BaseStatus.loading:
        return onLoading != null
            ? onLoading!(context)
            : CustomLoading.showLoadingView();
    }
  }
}

class CenterErrorWidget extends StatelessWidget {
  const CenterErrorWidget({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: const TextStyle().medium.s12.setBlackColor,
      ),
    );
  }
}
