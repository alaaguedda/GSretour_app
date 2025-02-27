import 'dart:ffi';

import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/gender_selection_component.dart';
import 'package:raynaa_app/app/core/components/others/seccess_meassage_dialog.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'dart:io';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/models/user_model.dart'; // Update the path according to your project structure
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/date_picker_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/renter_main_page.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/providers/user_provider.dart';
import 'package:raynaa_app/main_page.dart';

class UserController extends GetxController {
  final TruckController truckController = Get.put(TruckController());

  var selectedGender = ''.obs;
  var userName = RxnString();
  var chosenRole = RxnString();
  var role = RxnString();
  var mobile = RxnString();
  RxBool isLoadingUser = false.obs;
  RxBool isLoadingLogoutUser = false.obs;
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  var pickedFile = Rxn<File>();
  var currentStep = 0.obs;
  var vihecalConfirmation = false.obs;
  var confirmation = false.obs;
  var updateTruckState = false.obs; // Ensure this exists in your controller

  @override
  void onInit() {
    super.onInit();
    
    // Listen for changes in updateTruckState and update currentStep dynamically
    ever(updateTruckState, (value) {
      if (value) {
        currentStep.value = 1;
      }
    });
  }

  Future<void> nextStep() async {
    if (currentStep.value == 0 || chosenRole.value == "renter") {
      checkStep1();
    } else if (1 <= currentStep.value && currentStep.value < 5) {
      currentStep.value++;
    } else if (currentStep.value == 5 && !updateTruckState.value) {
      truckController.submitTruck();
    }else if(currentStep.value == 5 && updateTruckState.value){
      truckController.updateTruck();
    }
  }

  void previousStep() {
    if (updateTruckState.value) {
      // Prevent going below step 1
      if (currentStep.value > 1) {
        currentStep.value--;
      }
    } else {
      // Normal flow
      if (currentStep.value > 0) {
        currentStep.value--;
      }
    }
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
  var confirmPassword = RxnString();
  var truck = Rxn<TruckModel>();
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
      role: chosenRole.value,
      IdCard: IdCard.value,
      selfieIdCard: selfieIdCard.value,
      onLoading: () => onLoadingUpdateUser(true),
      onFinal: () => onLoadingUpdateUser(false),
    )
        .then((value) {
      if (value) {
        print('request sent success');
        showSuccessDialog();
        fetchUser();
        currentStep++;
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
    ).then((_) {
    if(chosenRole.value == "renter"){
      Get.offAll(RenterMainPage());
    }
    
  });
  }

  ///

  Future<void> fetchUser() async {
  try {
    isLoadingUser.value = true; // Start loading

    print('Fetching user data...');

    // Await the provider call so it completes before moving forward
    final fetchedUser = await UserProvider().fetchUser(
      onLoading: () {
        isLoadingUser(true);
        print('User fetch in progress...');
      },
      onFinal: () {
        isLoadingUser(false);
        print('User fetch process completed.');
      },
    );

    if (fetchedUser != null) {
      print('✅ User fetched successfully:');
      print('ID: ${fetchedUser.id}');
      print('Name: ${fetchedUser.name}');
      print('Email: ${fetchedUser.email}');
      print('Phone: ${fetchedUser.phone ?? "N/A"}');
      print('Role: ${fetchedUser.role ?? "NULL (Possible issue)"}');
      print('Status: ${fetchedUser.status ?? "NULL (Possible issue)"}');
      print('Truck: ${fetchedUser.truck != null ? "Assigned" : "None"}');

      // ✅ Ensure role updates before navigation logic
      currentUser.value = fetchedUser;
      userName.value = fetchedUser.name;
      mobile.value = fetchedUser.phone;
      truck.value = fetchedUser.truck;
      role.value = fetchedUser.role;
    } else {
      print('⚠️ No user data received from API.');
    }
  } catch (error, stackTrace) {
    print('❌ Error fetching user: $error');
    print('📌 Stack trace: $stackTrace');
  } finally {
    isLoadingUser.value = false; // End loading
  }
}


  void checkStep1() {
    if (fullName.value == null || fullName.value!.isEmpty) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.youHaveToAddName)
          .show();
    } else if (phoneNumber.value == null || phoneNumber.value!.length != 10) {
      SnackBarCustom(
              title: StringAssetsConstants.inputError,
              message: StringAssetsConstants.phoneNumberMustBe10Degits)
          .show();
    } else {
      updateUser();
    }
  }
}
