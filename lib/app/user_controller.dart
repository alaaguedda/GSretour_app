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
  var selectedGender = ''.obs;
  var userName = RxnString();
  var role = RxnString();
  var mobile = RxnString();
  RxBool isLoadingUser = false.obs;
  RxBool isLoadingLogoutUser = false.obs;
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  var pickedFile = Rxn<File>();

  @override
  void onInit() {
    super.onInit();
  }

  void updateImage(File file) {
    pickedFile.value = file;
  }

  // Function to set gender
  void selectGender(String gender) {
    selectedGender.value = gender;
  }
///////////////

  Future<void> logoutUser() async {
    // Check if domainText is empty, and if so, set it to an empty string

    UserProvider()
        .logoutUser(
      onLoading: () => isLoadingLogoutUser(true),
      onFinal: () => isLoadingLogoutUser(false),
    )
        .then((value) {
      if (value) {
        print(
            'request of logout sentSeccesfull **************************************************** sent success');
        showSuccessLogoutDialog();
      } else {
        print('request not sent');
      }
    });
  }

  void showSuccessLogoutDialog() {
    fetchUser();
    Get.dialog(
      SubmitSuccessDialog(
        successText: StringAssetsConstants.logoutSeccesfull,
      ),
      barrierDismissible: false,
    );
  }

//////// UPDATE USER

  var fullName = RxnString();
  var phoneNumber = RxnString();
  var password = RxnString();
  var confirmPassword= RxnString();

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
    fetchUser();
    Get.dialog(
      SubmitSuccessDialog(
        successText: StringAssetsConstants.userInfoUpdated,
      ),
      barrierDismissible: false,
    );
  }

  ///

  Future<void> fetchUser() async {
    try {
      isLoadingUser.value = true; // Start loading

      // 🛑 Await the provider call so it completes before moving forward
      final fetchedUser = await UserProvider().fetchUser(
        onLoading: () => isLoadingUser(true),
        onFinal: () => isLoadingUser(false),
      );

      if (fetchedUser != null) {
        print('we found a user ::::::::::::::::::::::::::::::: ');

        // ✅ Ensure role updates before navigation logic
        currentUser.value = fetchedUser;
        userName.value = fetchedUser.name;
        mobile.value = fetchedUser.phone;

        role.value = null;
        // role.value = fetchedUser.role;
      } else {
        print('No user fetched');
      }
    } catch (error) {
      print('Error fetching user: $error');
    } finally {
      isLoadingUser.value = false; // End loading
    }
  }
}
