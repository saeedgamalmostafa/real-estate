import 'dart:io';

import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_base/src/config/language/languages.dart';
import 'package:meta/meta.dart';

part 'lang_state.dart';

class LangCubit extends Cubit<LangState> {
  LangCubit() : super(const LangState(lang: 'en'));

  updateAppLang(BuildContext context) async {
    Languages.setLocaleWithContext(
        context, state.lang == 'ar' ? Languages.arabic : Languages.english);
  }

  updateLang(String lang) {
    emit(state.copyWith(lang: lang));
  }
}
