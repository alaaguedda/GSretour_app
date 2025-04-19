import 'package:get/get.dart';
import 'package:raynaa_app/app/models/app_setting_model.dart';
import 'package:raynaa_app/app/providers/app_settings_provider.dart';

class AppSettingController extends GetxController {
  RxBool onLoadingAppSettings = false.obs;

  // Observable variables for each field in AppSettingModel
  RxString serialNumberSettings = ''.obs;
  RxString grayCardSettings = ''.obs;
  RxString drivingLicenseSettings = ''.obs;
  RxString insuranceCertificateSettings = ''.obs;
  RxString insuranceExpiryDateSettings = ''.obs;
  RxString inspectionCertificateSettings = ''.obs;
  RxString nextInspectionDateSettings = ''.obs;
  RxString affiliatedWithAgencySettings = ''.obs;

  Future<void> fetchAppSettings() async {
    await AppSettingsProvider().getAppSettings(
      onLoading: () => onLoadingAppSettings(true),
      onFinal: () => onLoadingAppSettings(false),
    ).then((value) {
      if (value != null) {
        // Assign values to the observable variables
        serialNumberSettings.value = value.serialNumberSettings;
        grayCardSettings.value = value.grayCardSettings;
        drivingLicenseSettings.value = value.drivingLicenseSettings;
        insuranceCertificateSettings.value = value.insuranceCertificateSettings;
        insuranceExpiryDateSettings.value = value.insuranceExpiryDateSettings;
        inspectionCertificateSettings.value = value.inspectionCertificateSettings;
        nextInspectionDateSettings.value = value.nextInspectionDateSettings;
        affiliatedWithAgencySettings.value = value.affiliatedWithAgencySettings;
      } else {
        print("We could not find the app settings ===========================");
      }
    });
  }

   @override
  void onInit() {
    super.onInit();
    fetchAppSettings();
  }
}
