import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_base/src/config/res/app_sizes.dart';
import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';

import '../../../config/res/color_manager.dart';

class DefaultTextField extends StatefulWidget {
  final String? title;
  final bool secure;
  final TextInputType inputType;
  final TextEditingController? controller;
  final FormFieldValidator<String?>? validator;
  final String? label;
  final Function(String?)? onSubmitted;
  final Color? fillColor;
  final Widget? prefixIcon;
  final bool readOnly;
  final bool filled;
  final int? maxLength;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? contentPadding;
  final GestureTapCallback? onTap;
  final String? suffixText;
  final TextInputAction action;
  final bool autoFocus;
  final FocusNode? focusNode;
  final Widget? prefixWidget;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffixIcon;
  final bool? isPassword;
  final int? maxLines;
  final bool? hasBorderColor;
  final bool? hasBorderRadius;
  final Color? borderColor;
  final void Function(String?)? onChanged;
  final bool closeWhenTapOutSide;
  final TextStyle? style;

  const DefaultTextField({
    super.key,
    this.title,
    this.secure = false,
    this.inputType = TextInputType.text,
    this.borderColor,
    this.onTap,
    this.controller,
    this.contentPadding,
    this.closeWhenTapOutSide = true,
    this.hasBorderColor = true,
    this.hasBorderRadius = true,
    this.validator,
    this.label,
    this.onSubmitted,
    this.isPassword = false,
    this.fillColor,
    this.inputFormatters,
    this.prefixIcon,
    this.prefixWidget,
    this.maxLength,
    this.filled = true,
    this.readOnly = false,
    this.textAlign = TextAlign.start,
    this.action = TextInputAction.next,
    this.focusNode,
    this.autoFocus = false,
    this.suffixText,
    this.suffixIcon,
    this.maxLines,
    this.onChanged,
    this.style,
  });

  @override
  State<DefaultTextField> createState() => _DefaultTextFieldState();
}

class _DefaultTextFieldState extends State<DefaultTextField> {
  late bool _isSecure;

  @override
  void initState() {
    if (widget.isPassword != null) {
      _isSecure = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isLabel = widget.label != null;
    return Column(
        spacing: AppSize.sH8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isLabel)
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: widget.label,
                    style: const TextStyle(color: AppColors.primary).bold.s12,
                  ),
                ],
              ),
            ),
          TextFormField(
            controller: widget.controller,
            onChanged: widget.onChanged,
            inputFormatters: widget.inputFormatters,
            obscureText: widget.isPassword == true ? _isSecure : widget.secure,
            onTap: widget.onTap,
            onTapOutside: (event) {
              if (widget.closeWhenTapOutSide == true) {
                FocusScope.of(context).unfocus();
              }
            },
            keyboardType: widget.inputType,
            autofillHints: _getAutoFillHints(widget.inputType),
            validator: widget.validator,
            maxLength: widget.maxLength,
            readOnly: widget.onTap != null ? true : widget.readOnly,
            textAlign: widget.textAlign!,
            maxLines: widget.inputType == TextInputType.multiline
                ? widget.maxLines ?? 7
                : 1,
            style: widget.style,
            onFieldSubmitted: widget.onSubmitted,
            textInputAction: widget.action,
            enableSuggestions: false,
            autocorrect: false,
            autofocus: widget.autoFocus,
            focusNode: widget.autoFocus == true ? widget.focusNode : null,
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: widget.contentPadding,
              counterText: ConstantManager.emptyText,
              filled: widget.filled,
              suffixText: widget.suffixText,
              prefixIcon: widget.isPassword == true
                  ? const Icon(Icons.lock_outline, color: AppColors.hintText)
                  : widget.prefixIcon,
              suffixIcon: widget.isPassword == true
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          _isSecure = !_isSecure;
                        });
                      },
                      icon: Icon(
                        _isSecure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.hintText,
                      ),
                    )
                  : widget.suffixIcon,
              prefix: widget.prefixWidget,
              fillColor: widget.fillColor ?? Colors.white,
              hintText: widget.title,
              labelStyle:
                  isLabel ? const TextStyle(color: AppColors.primary) : null,
              hintStyle:
                  const TextStyle(color: AppColors.hintText, fontSize: 12)
                      .medium,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppCircular.r10),
                borderSide: widget.hasBorderColor == true
                    ? BorderSide(
                        color: widget.borderColor ?? Colors.grey.shade300,
                      )
                    : BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: widget.hasBorderRadius == true
                    ? BorderRadius.circular(AppCircular.r10)
                    : BorderRadius.zero,
                borderSide: widget.hasBorderRadius == true
                    ? const BorderSide(
                        color: AppColors.primary,
                      )
                    : BorderSide.none,
              ),
              errorStyle:
                  const TextStyle().medium.copyWith(color: Colors.red).s8,
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppCircular.r10),
                borderSide: const BorderSide(color: Colors.red),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppCircular.r10),
                borderSide: widget.hasBorderRadius == true
                    ? const BorderSide(
                        color: AppColors.primary,
                      )
                    : BorderSide.none,
              ),
            ),
          )
        ]);
  }
}

List<String> _getAutoFillHints(TextInputType inputType) {
  if (inputType == TextInputType.emailAddress) {
    return [AutofillHints.email];
  } else if (inputType == TextInputType.datetime) {
    return [AutofillHints.birthday];
  } else if (inputType == TextInputType.phone) {
    return [AutofillHints.telephoneNumber];
  } else if (inputType == TextInputType.url) {
    return [AutofillHints.url];
  }
  return [AutofillHints.name, AutofillHints.username];
}
