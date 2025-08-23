part of '../../imports/presentaion_imports.dart';

class LoginCubit extends Cubit<LoginState> with LoginControllers {
  LoginCubit({required this.loginUseCase}) : super(LoginState.initial());

  final LoginUseCase loginUseCase;

  Future<void> login({
    required String emailOrPhone,
    required String code,
  }) async {
    if (!codeFormKey.currentState!.validate()) return;

    final result = await loginUseCase(LoginParams(
      emailOrPhone: emailOrPhone.trim(),
      code: code.trim(),
    ));

    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }

        AppSnackBar.show(success.responseMessage, kind: SnackKind.success);
        Go.offAll(const HomeScreen());
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }
}

mixin LoginControllers {
  final formKey = GlobalKey<FormState>();
  final codeFormKey = GlobalKey<FormState>();

  final TextEditingController emailOrPhoneController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
}
