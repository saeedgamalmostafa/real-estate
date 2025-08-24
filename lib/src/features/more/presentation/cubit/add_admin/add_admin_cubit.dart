part of '../../imports/presentaion_imports.dart';

class AddAdminCubit extends Cubit<AddAdminState>
    with FirstAdminControlers, SecAdminControlers, ThirdAdminControlers {
  AddAdminCubit() : super(AddAdminState.initial());
}

mixin FirstAdminControlers {
  final firstAdminFormKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
}

mixin SecAdminControlers {
  final secAdminFormKey = GlobalKey<FormState>();
  final TextEditingController secNameController = TextEditingController();
  final TextEditingController secPhoneController = TextEditingController();
}

mixin ThirdAdminControlers {
  final thirdAdminFormKey = GlobalKey<FormState>();
  final TextEditingController thirdNameController = TextEditingController();
  final TextEditingController thirdPhoneController = TextEditingController();
}
