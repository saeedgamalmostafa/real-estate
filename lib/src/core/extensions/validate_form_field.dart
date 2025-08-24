
import 'package:flutter/material.dart';
import 'package:flutter_base/src/core/extensions/sized_box_helper.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';

import '../../config/res/app_sizes.dart';
import '../../config/res/assets.gen.dart';
import '../../config/res/color_manager.dart';

// Define the extension method
extension FormFieldExtension on Widget {
  FormField<T> toFormField<T>({
    Key? key,
    String? locale,
    bool center = false,
    T? initialValue,
    String? Function(T?)? validator,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
  }) {
    return FormField<T>(
      key: key,
      initialValue: initialValue,
      validator: validator,
      autovalidateMode: autovalidateMode,
      builder: (FormFieldState<T> validateState) {
        return Column(
          crossAxisAlignment:
              center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            // Original widget
            this,
            // Display error message if validation fails
            if (validateState.hasError) ...[
              SizedBox(height: AppSize.sH4),
              Row(
                mainAxisAlignment: center
                    ? MainAxisAlignment.center
                    : locale == 'ar'
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                children: [
                  // AppAssets.svg.validate.svg(fit: BoxFit.scaleDown),
                  AppSize.sW4.szW,
                  Text(
                    validateState.errorText ?? "",
                    style: const TextStyle()
                        .regular
                        .copyWith(color:Colors.red)
                        .s10,
                  ),
                ],
              ),
            ]
          ],
        );
      },
    );
  }

  FormField<T> asFormField<T>({
    required FormFieldValidator<T>? validator,
    T? initialValue,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
    AutovalidateMode autovalidateMode = AutovalidateMode.onUserInteraction,
    bool enabled = true,
    FormFieldSetter<T>? onSaved,
    FormFieldBuilder<T>? builder,
  }) {
    return FormField<T>(
      validator: validator,
      initialValue: initialValue,
      autovalidateMode: autovalidateMode,
      enabled: enabled,
      onSaved: onSaved,
      builder: (FormFieldState<T> state) {
        return Column(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            this,
            if (state.errorText != null) ...[
              SizedBox(height: AppSize.sH4),
              Row(
                // mainAxisAlignment: center
                //     ? MainAxisAlignment.center
                //     : locale == 'ar'
                //         ? MainAxisAlignment.end
                //         : MainAxisAlignment.start,
                children: [
                  // AppAssets.svg.validate.svg(fit: BoxFit.scaleDown),
                  AppSize.sW4.szW,
                  Text(
                    state.errorText ?? "",
                    style: const TextStyle()
                        .regular
                        .copyWith(color: AppColors.black)
                        .s12,
                  ),
                ],
              ),
            ]
          ],
        );
      },
    );
  }
}
