import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/widgets/custom_messages.dart';
import 'package:flutter_base/src/features/auth/data/models/city_model.dart';
import 'package:flutter_base/src/features/auth/domain/imports/domain_imports.dart';
import 'package:flutter_base/src/features/auth/presentation/cubit/signup/cubit/sign_up_cubit.dart';
import 'package:flutter_base/src/features/more/domain/imports/domain_imports.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> with SignUpContrllers {
  final GetCitiesUseCase getCitiesUseCase;
  final EditProifleUseCase editProfileUseCase;
  ProfileCubit(
      {required this.editProfileUseCase, required this.getCitiesUseCase})
      : super(const ProfileState()) {
    getCities();
    intiControllers();
  }

  final user = UserCubit.instance.state.userModel;

  void updateSelectedCity(DataModel city) {
    emit(state.copyWith(selectedCityId: city.id));
  }

  void toggleEditMode([bool? value]) {
    emit(state.copyWith(isEditMode: value ?? !state.isEditMode));
  }

  Future<void> getCities() async {
    emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getCitiesUseCase(1);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(
            cities: success.data, baseStatus: BaseStatus.success));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  Future<void> editProfile() async {
    if (!formKey.currentState!.validate()) return;

    final result = await editProfileUseCase(SignUpParams(
        id: user.id,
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
        UserCubit.instance.updateUser(success.data!);

        AppSnackBar.show(success.responseMessage, kind: SnackKind.success);
        Go.back();
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }

  DataModel? selectedCity(List<DataModel> list, int id) {
    if (id == 0) return null;
    final i = list.indexWhere((c) => c.id == id);
    return i == -1 ? null : list[i];
  }

  void intiControllers() {
    nameController.text = user.name;
    emailController.text = user.email;
    phoneController.text = user.phoneNumber;
    entityNameController.text = user.companyName;
    emit(state.copyWith(selectedCityId: user.cityId));
  }
}
