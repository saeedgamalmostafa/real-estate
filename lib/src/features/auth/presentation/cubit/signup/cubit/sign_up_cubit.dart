import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/core/helpers/helpers.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:path/path.dart' as p;

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> with SignUpContrllers {
  final GetTermsUseCase getTermsUseCase;
  final GetCitiesUseCase getCitiesUseCase;
  final SignUpUseCase signUpUseCase;
  SignUpCubit(
      {required this.getCitiesUseCase,
      required this.signUpUseCase,
      required this.getTermsUseCase})
      : super(const SignUpState()) {
    getData();
  }

  void updateCheckTerms(bool val) {
    emit(state.copyWith(aggredToTerms: val));
  }

  Future<void> getData() async {
    await Future.wait(
      [getCities(), getTerms()],
    );
    emit(state.copyWith(baseStatus: BaseStatus.success));
  }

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
      AppSnackBar.show('This file was already selected.',
          kind: SnackKind.error);
    }
  }

  void removeFile(File fileToRemove) {
    final updatedList =
        state.files.where((file) => file.path != fileToRemove.path).toList();
    emit(state.copyWith(files: updatedList));
  }

  // api calls

  Future<void> getCities() async {
    emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getCitiesUseCase(1);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(cities: success.data));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  Future<void> getTerms() async {
    emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getTermsUseCase(5);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(terms: success.data));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  void updateSelectedCity(int id) {
    emit(state.copyWith(selectedCityId: id));
  }

  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) return;
    if (!state.aggredToTerms) {
      AppSnackBar.show(LocaleKeys.agreeToTermsAndConditionsFirst,
          kind: SnackKind.error);
      return;
    }
    final result = await signUpUseCase(SignUpParams(
        email: emailController.text,
        phone: phoneController.text,
        name: nameController.text,
        cityId: state.selectedCityId,
        entityName: entityNameController.text,
        files: state.files));

    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }

        AppSnackBar.show(success.responseMessage, kind: SnackKind.success);
        Go.back();
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }
}

mixin SignUpContrllers {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final entityNameController = TextEditingController();
}
