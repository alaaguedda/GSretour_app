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
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';
import 'package:raynaa_app/app/providers/user_provider.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page.dart';
import 'package:raynaa_app/app/settings/app_setting_controller.dart';

class UserController extends GetxController {
  final AppSettingController appSettingController =
      Get.put(AppSettingController());

  late TruckController truckController;


var isSignInWithPhoneNumber = false.obs;
  var selectedGender = ''.obs;
  var userName = RxnString();
  var Email = RxnString();
  var chosenRole = RxnString();
  var role = RxnString();
  var mobile = RxnString();
  RxBool isLoadingUser = false.obs;
  RxBool isLoadingLogoutUser = false.obs;
  Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  var pickedUserImage = Rxn<File>();
  var currentStep = 0.obs;
  var vihecalConfirmation = false.obs;
  var confirmation = false.obs;
  var createTruckState = false.obs; // Ensure this exists in your controller
  var updateTruckState = false.obs; // Ensure this exists in your controller

  @override
  void onReady() {
    super.onReady();
    truckController = Get.find<TruckController>(); // Safe here
    print("UserController: TruckController is initialized");
  }

  var isGuest = false.obs;
  Future<void> setAccountType() async {
    isGuest.value = await LocalStorageService.loadData(
            key: StorageKeysConstants.userRole, type: DataTypes.string) !=
        "renter" && await LocalStorageService.loadData(
            key: StorageKeysConstants.userRole, type: DataTypes.string) !=
        "driver";
  }

  @override
  void onInit() {
    super.onInit();

    // Listen for changes in updateTruckState and update currentStep dynamically
    ever(createTruckState, (value) {
      if (value) {
        currentStep.value = 1;
      }
    });
    ever(updateTruckState, (value) {
      if (value) {
        currentStep.value = 1;
      }
    });
  }

/////////////////////// UPDATE USER PROFILE /////////////////////////
  RxBool onLoadingUpdateUserProfile = false.obs;
  Future<bool> updateUserProfile() async {
    return UserProvider()
        .updateUser(
      fullName: fullName.value,
      phoneNumber: phoneNumber.value,
      image: pickedUserImage.value,
      onLoading: () => onLoadingUpdateUserProfile(true),
      onFinal: () => onLoadingUpdateUserProfile(false),
    )
        .then((value) {
      if (value) {
        print('this is the new name ${userName.value}');
        print('this is the new number ${phoneNumber.value}');
        print('request sent success');
        Get.dialog(
          SubmitSuccessDialog(
            successText: StringAssetsConstants.userInfoUpdated,
          ),
          barrierDismissible: false,
        ).then((_) {
          fetchUser();
        });

        return true;
      } else {
        SnackBarCustom(
            title: StringAssetsConstants.error,
            message: StringAssetsConstants.thereIsErrorTryAgain);
        print('request not sent');
        return false;
      }
    });
  }

////////////////////////////////////////////////////

  Future<void> nextStep() async {
    if (currentStep.value == 0 || chosenRole.value == "renter") {
      checkStep1();
    } else if (currentStep.value == 1) {
      if (truckController.categoryId.value == null ||
          truckController.subcategoryId.value == null ||
          truckController.truckTypeId.value == null) {
        SnackBarCustom(
          title: StringAssetsConstants.error,
          message: StringAssetsConstants.pleaseFillTheInformation,
        ).show();
      } else {
        currentStep.value++; // Increment if conditions are not met
      }
    } else if (currentStep.value == 2) {
      if (appSettingController.serialNumberSettings.value == "required" &&
          truckController.serialNumber.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddSerialNumber)
            .show();
      } else if (appSettingController.grayCardSettings.value == "required" &&
          truckController.grayCard.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddGreyCard)
            .show();
      } else if (appSettingController.drivingLicenseSettings.value ==
              "required" &&
          truckController.drivingLicense.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddDrivingLicense)
            .show();
      } else {
        currentStep.value++;
      }
    } else if (currentStep.value == 3) {
      if (appSettingController.insuranceCertificateSettings.value ==
              "required" &&
          truckController.insuranceCertificate.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddInsuranceCertificate)
            .show();
      } else if (appSettingController.insuranceExpiryDateSettings.value ==
              "required" &&
          truckController.insuranceExpiryDate.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddInsuranceExpiryDate)
            .show();
      } else if (appSettingController.inspectionCertificateSettings.value ==
              "required" &&
          truckController.inspectionCertificate.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddinseptionCertificate)
            .show();
      } else if (appSettingController.nextInspectionDateSettings.value ==
              "required" &&
          truckController.nextInspectionDate.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddnextInspectionDate)
            .show();
      } else {
        currentStep.value++;
      }
    } else if (currentStep.value == 4) {
      if (appSettingController.affiliatedWithAgencySettings.value ==
              "required" &&
          truckController.affiliatedWithAgency.value == null) {
        SnackBarCustom(
                title: StringAssetsConstants.inputError,
                message: StringAssetsConstants.YouHaveToAddInsuranceCertificate)
            .show();
        if (truckController.affiliatedWithAgency.value == 1 &&
            truckController.agencyDocument.value == null) {
          SnackBarCustom(
                  title: StringAssetsConstants.inputError,
                  message: StringAssetsConstants.YouHaveToAddAgencyDocuments)
              .show();
        }
      } else {
        currentStep.value++;
      }
    } else if (currentStep.value == 5 && createTruckState.value) {
      truckController.submitTruck();
      fetchUser();
    } else if (currentStep.value == 5 && updateTruckState.value) {
      truckController.updateTruck();
      fetchUser();
    }
  }

  void previousStep() {
    if (updateTruckState.value || createTruckState.value) {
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
    pickedUserImage.value = file;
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
        LocalStorageService.deleteData(key: StorageKeysConstants.userId);
        print(
            'request of logout sentSeccesfull **************************************************** sent success');
        // showSuccessLogoutDialog();
      } else {
        print('request not sent');
      }
    });
  }

  var onLoadingDeleteAccount = false.obs;
/////////////////////////// DELETE ACCOUNT /////////////////////
  Future<void> deleteAccount() async {
    UserProvider()
        .deleteAccount(
      onLoading: () => onLoadingDeleteAccount(true),
      onFinal: () => onLoadingDeleteAccount(false),
    )
        .then((value) {
      if (value) {
        logoutUser();
        LocalStorageService.deleteData(key: StorageKeysConstants.userId);
        print(
            'request of delete sentSeccesfull **************************************************** sent success');
        Get.offAll(SplashView());
        //     Get.dialog(
        //   SubmitSuccessDialog(
        //     successText: StringAssetsConstants.logoutSeccesfull,
        //   ),
        //   barrierDismissible: false,
        // );
      } else {
        print('request not sent');
      }
    });
  }

////////////////////////////////////////////////////////////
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

  var userId = RxnInt();
  var fullName = RxnString();
  var phoneNumber = RxnString();
  var password = RxnString();
  var confirmPassword = RxnString();
  var truck = Rxn<TruckModel>();
  var IdCard = Rxn<File>();
  var selfieIdCard = Rxn<File>();

  RxBool onLoadingUpdateUser = false.obs;
  Future<bool> updateUser() async {
    return UserProvider()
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
        Get.dialog(
          SubmitSuccessDialog(
            successText: StringAssetsConstants.userInfoUpdated,
          ),
          barrierDismissible: false,
        ).then((_) {
          if (chosenRole.value == "renter") {
            Get.offAll(RenterMainPage());
          }
        });
        fetchUser();
        return true;
      } else {
        SnackBarCustom(
            title: StringAssetsConstants.error,
            message: StringAssetsConstants.thereIsErrorTryAgain);
        print('request not sent');
        return false;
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
        LocalStorageService.saveData(
            key: StorageKeysConstants.userId,
            value: fetchedUser.id,
            type: DataTypes.int);
        LocalStorageService.saveData(
            key: StorageKeysConstants.userRole,
            value: fetchedUser.role,
            type: DataTypes.string);
        userId.value = fetchedUser.id;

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
      updateUser().then((value) {
        if (value) {
          createTruckState.value =
              true; // Set it only after updateUser() succeeds
        }
      });
    }
  }
}
