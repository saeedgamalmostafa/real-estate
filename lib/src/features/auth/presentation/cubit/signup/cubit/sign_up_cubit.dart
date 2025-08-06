import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/core/helpers/helpers.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:path/path.dart' as p;

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(const SignUpState());

  Future<void> pickFiles() async {
    final pickedFiles = await Helpers.getDocuments(); // List<File>

    final existingFileNames =
        state.files.map((file) => p.basename(file.path)).toSet();

    final newFiles = pickedFiles.where((file) {
      final name = p.basename(file.path);
      return !existingFileNames.contains(name);
    }).toList();

    if (newFiles.isNotEmpty) {
      emit(state.copyWith(files: [...state.files, ...newFiles]));
    } else {
      MessageUtils.showSnackBar('This file was already selected.');
    }
  }

  void removeFile(File fileToRemove) {
    final updatedList =
        state.files.where((file) => file.path != fileToRemove.path).toList();
    emit(state.copyWith(files: updatedList));
  }
}
