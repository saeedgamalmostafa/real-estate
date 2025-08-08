import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../config/res/app_sizes.dart';
import 'custom_animated_button.dart';

class LoadingButton extends StatefulWidget {
  final String? title;
  final FutureOr<void> Function()? onTap;
  final Color? textColor;
  final Color? color;
  final BorderSide borderSide;
  final double? borderRadius;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final double? fontSize;
  final String? fontFamily;
  final Widget? customChild;
  final FontWeight? fontWeight;

  const LoadingButton({
    super.key,
    this.title,
    this.customChild,
    required this.onTap,
    this.color,
    this.textColor,
    this.borderRadius,
    this.margin,
    this.borderSide = BorderSide.none,
    this.fontFamily,
    this.fontSize,
    this.width,
    this.height,
    this.fontWeight,
  }) : assert(title != null || customChild != null);

  @override
  State<LoadingButton> createState() => _LoadingButtonState();
}

class _LoadingButtonState extends State<LoadingButton> {
  final GlobalKey<CustomButtonState> _buttonKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: widget.margin ??
              EdgeInsets.symmetric(
                horizontal: AppMargin.mW10,
                vertical: AppMargin.mH10,
              ),
          child: Center(
            child: CustomAnimatedButton(
              key: _buttonKey,
              onTap: () async {
                try {
                  _buttonKey.currentState?.startLoading();
                  await widget.onTap?.call();
                } finally {
                  _buttonKey.currentState?.stopLoading();
                }
              },
              width: widget.width ?? MediaQuery.sizeOf(context).width,
              minWidth: AppSize.sW50,
              height: widget.height ?? 40.h,
              color: widget.color ?? AppColors.primary,
              borderRadius: widget.borderRadius ?? AppSize.sH10,
              disabledColor: widget.color ?? AppColors.primary,
              borderSide: widget.borderSide,
              loader: SpinKitSpinningLines(
                size: 20.h,
                color: AppColors.white,
              ),
              child: widget.title != null
                  ? Text(
                      widget.title!,
                      style: TextStyle(
                        color: widget.textColor ?? Colors.white,
                        fontSize: widget.fontSize ?? FontSize.s14,
                      ).medium.semiBold,
                    )
                  : widget.customChild!,
            ),
          ),
        ),
      ],
    );
  }
}
