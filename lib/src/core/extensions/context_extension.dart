import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as mat;
import 'package:flutter_base/src/config/language/languages.dart';
import 'package:flutter_base/src/config/res/constants_manager.dart';

extension ContextExtension on BuildContext {
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  double get width => mediaQuery.size.width;

  double get height => mediaQuery.size.height;

  bool get isKeyboardOpen =>
      MediaQuery.of(this).viewInsets.bottom > ConstantManager.zero;

  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;
  bool get isArabic => locale.languageCode == 'ar'
      ? true
      :false;
  mat.TextDirection get textDirection => locale.languageCode == 'ar'
      ? mat.TextDirection.rtl
      : mat.TextDirection.ltr;
  mat.TextDirection get textDirectionReversed => locale.languageCode == 'ar'
      ? mat.TextDirection.ltr
      : mat.TextDirection.rtl;
  Alignment get alignment => textDirection == mat.TextDirection.rtl
      ? Alignment.centerRight
      : Alignment.centerLeft;
  Alignment get alignmentReversed => textDirection == mat.TextDirection.rtl
      ? Alignment.centerLeft
      : Alignment.centerRight;
  bool get isDark => theme.brightness == Brightness.dark;

  bool get isLight => theme.brightness == Brightness.light;

  bool get isMaterial => theme.platform == TargetPlatform.android;
}

extension LanguageExtension on Widget {
  Widget overRideLocaization(
      {required BuildContext context, required Languages lang}) {
    return Localizations.override(
      context: context,
      locale: lang.locale,
      child: this,
    );
  }
}
