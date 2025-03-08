import 'dart:io';

import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/providers/user_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';

class SigninAsDriverController extends GetxController {
  final TruckController truckController = Get.find<TruckController>();
  var fullName = RxnString();
  var phoneNumber = RxnString();
  var password = RxnString();
  var confirmPassword = RxnString();

  //// local logic
  var currentStep = 0.obs;
  var vihecalConfirmation = false.obs;
  var confirmation = false.obs;

  Future<void> nextStep() async {
  if (currentStep < 5) {
    currentStep++;
  } else {
    // await truckController.submitTruck();
    updateUser();
  }
}


  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
    }
  }

  var IdCard = Rxn<File>();
  var selfieIdCard = Rxn<File>();

  RxBool onLoadingUpdateUser = false.obs;
  void updateUser() {
    // Check if domainText is empty, and if so, set it to an empty string

    UserProvider()
        .updateUser(
      fullName: fullName.value,
      phoneNumber: phoneNumber.value,
      password: password.value,
      confirmPassword: confirmPassword.value,
      IdCard: File('path'),
      selfieIdCard: File('path'),
      onLoading: () => onLoadingUpdateUser(true),
      onFinal: () => onLoadingUpdateUser(false),
    )
        .then((value) {
      if (value) {
        print('request sent success');
        showSuccessDialog();
      } else {
        print('request not sent');
      }
    });
  }

  void showSuccessDialog() {
    Get.dialog(
      SubmitSuccessDialog(
        successText: StringAssetsConstants.userInfoUpdated,
      ),
      barrierDismissible: false,
    );
  }
}
