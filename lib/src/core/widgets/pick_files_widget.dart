import 'dart:io';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/extensions/validate_form_field.dart';
import 'package:flutter_base/src/core/extensions/widget_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PickFilesWidget<T extends Cubit<U>, U> extends StatelessWidget {
  final String title;
  final String buttonTitle;

  // FILE selectors
  final File? Function(U state)? singleFileSelector;
  final List<File> Function(U state)? multiFileSelector;

  // IMAGE selectors (optional)
  final File? Function(U state)? singleImageSelector;
  final List<File> Function(U state)? multiImageSelector;

  final VoidCallback
      onTap; // one button; use it to open file/image picker as you want

  // remove callbacks
  final void Function(File file)? onRemoveFile;
  final void Function(File image)? onRemoveImage;

  final bool allowMultiple;
  final EdgeInsetsGeometry? margin;

  final bool isImagesRequired;
  final bool isFilesRequired;

  const PickFilesWidget({
    super.key,
    required this.title,
    required this.buttonTitle,
    required this.onTap,
    this.margin,
    this.allowMultiple = true,
    this.isImagesRequired = false,
    this.isFilesRequired = false,
    // files
    this.singleFileSelector,
    this.multiFileSelector,

    // images
    this.singleImageSelector,
    this.multiImageSelector,

    // remove
    this.onRemoveFile,
    this.onRemoveImage,
  }) : assert(
          // must provide at least one selector (file or image)
          (allowMultiple &&
                  (multiFileSelector != null || multiImageSelector != null)) ||
              (!allowMultiple &&
                  (singleFileSelector != null || singleImageSelector != null)),
          'Provide the proper selector(s) depending on allowMultiple. '
          'For multiple: multiFileSelector or multiImageSelector. '
          'For single: singleFileSelector or singleImageSelector.',
        );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<T, U>(
      builder: (context, state) {
        // Collect FILES
        final files = allowMultiple
            ? (multiFileSelector?.call(state) ?? const <File>[])
            : (singleFileSelector?.call(state) != null
                ? [singleFileSelector!(state)!]
                : const <File>[]);

        // Collect IMAGES
        final images = allowMultiple
            ? (multiImageSelector?.call(state) ?? const <File>[])
            : (singleImageSelector?.call(state) != null
                ? [singleImageSelector!(state)!]
                : const <File>[]);

        // Merge into a single list of widgets (images first like a gallery)
        final chips = <Widget>[
          ...images.map((img) => _ImageChip(
                file: img,
                onRemove: onRemoveImage,
              )),
          ...files.map((f) => FilesWidget(
                file: f,
                onRemove: onRemoveFile,
              )),
        ];

        return Container(
          margin: margin ?? EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header + button
              Row(
                children: [
                  Text(title, style: const TextStyle().setPrimaryColor.medium),
                  const Spacer(),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 231, 229, 229),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(width: 1, color: Colors.grey[400]!),
                    ),
                    child: Text(
                      buttonTitle,
                      style: const TextStyle().setBlackColor.medium,
                    ).onClick(onTap),
                  ),
                ],
              ),

              // previews
              if (chips.isNotEmpty) ...[
                const Divider(height: 16),
                SizedBox(
                  height: 56.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: chips.length,
                    separatorBuilder: (_, __) => SizedBox(width: 12.w),
                    itemBuilder: (_, i) => chips[i],
                  ),
                ),
              ],
            ],
          ),
        ).toFormField(validator: (v) {
          if (isFilesRequired && files.isEmpty) {
            return LocaleKeys.fillField;
          }
          if (isImagesRequired && images.isEmpty) {
            return LocaleKeys.fillField;
          }

          return null;
        });
      },
    );
  }
}

/// Simple inline image chip (thumbnail + remove)
class _ImageChip extends StatelessWidget {
  const _ImageChip({
    required this.file,
    this.onRemove,
  });

  final File file;
  final void Function(File file)? onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(2.sp),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.darkGreen),
          child: Image.file(
            file,
            fit: BoxFit.cover,
          ),
        ),
        if (onRemove != null)
          Positioned(
            top: 4,
            left: 4,
            child: GestureDetector(
              onTap: () => onRemove?.call(file),
              child: const CloseWidget(),
            ),
          ),
      ],
    );
  }
}

class CloseWidget extends StatelessWidget {
  const CloseWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18.w,
      height: 18.h,
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Icon(Icons.close, color: Colors.white, size: 16),
    );
  }
}

class FilesWidget extends StatelessWidget {
  const FilesWidget({
    super.key,
    required this.file,
    required this.onRemove,
  });

  final File file;
  final void Function(File file)? onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Row(
            children: [
              const Icon(Icons.insert_drive_file, color: AppColors.primary),
              const SizedBox(width: 6),
              SizedBox(
                width: 100.w,
                child: Text(
                  file.path.split('/').last,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.sp),
                ),
              ),
            ],
          ),
        ),
        if (onRemove != null)
          Positioned(
            top: 4,
            left: 4,
            child: GestureDetector(
              onTap: () => onRemove?.call(file),
              child: const CloseWidget().onClick(() => onRemove?.call(file)),
            ),
          )
      ],
    );
  }
}
