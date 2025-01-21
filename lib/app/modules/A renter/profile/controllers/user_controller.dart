import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/gender_selection_component.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'dart:io';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/user_model.dart'; // Update the path according to your project structure
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/date_picker_controller.dart';
import 'package:raynaa_app/app/providers/user_provider.dart';

class UserController extends GetxController {
  final DatePickerController datePickerController =
      Get.put(DatePickerController());
  var selectedGender = ''.obs;
  var userName = RxnString();
  var mobile = RxnString();
  RxBool isLoadingUser = false.obs;
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  var pickedFile = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
    fetchUser();
  }

  void updateImage(File file) {
  pickedFile.value = file;
}


  // Function to set gender
  void selectGender(String gender) {
    selectedGender.value = gender;
  }
///////////////

  RxBool onLoadingUpdateUser = false.obs;
  void updateUser() {
    // Check if domainText is empty, and if so, set it to an empty string

    UserProvider()
        .updateUser(
      onLoading: () => onLoadingUpdateUser(true),
      onFinal: () => onLoadingUpdateUser(false),
      firstname: '',
      lastname: '',
      dateOfBirth: datePickerController.formattedDate.value,
      mobile: mobile.value,
      gender: selectedGender.value,
      username: userName.value,
      image: pickedFile.value,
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
    fetchUser();
    Get.dialog(
      SubmitSuccessDialog(
        successText: StringAssetsConstants.userInfoUpdated,
      ),
      barrierDismissible: false,
    );
    
  }

  ///

 void fetchUser() {
  UserProvider().fetchUser(
    onLoading: () => isLoadingUser(true),
    onFinal: () => isLoadingUser(false),
  ).then((fetchedUser) {
    if (fetchedUser != null) {
      print('we found a user :::::::::::::::::::::::::::::::');
      // Directly use the UserModel returned from the provider
      currentUser.value = fetchedUser;
      selectedGender.value = fetchedUser.gender ?? '';
      datePickerController.formattedDate.value = fetchedUser.dateOfBirth ?? '';
      userName.value = fetchedUser.username;
      mobile.value = fetchedUser.mobile;
    } else {
      print('No user fetched');
    }
  }).catchError((error) {
    print('Error fetching user: $error');
  });
}


}
