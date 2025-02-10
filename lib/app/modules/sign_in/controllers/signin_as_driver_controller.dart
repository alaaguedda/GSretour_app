import 'package:get/get.dart';
import 'package:raynaa_app/main_page.dart';

class SigninAsDriverController extends GetxController {

var fullName = RxnString();
var phoneNumber = RxnString();
var password = RxnString();
var confirmPassword = RxnString();
var numberOfRiders = RxnString();
var vehicalType = RxnString();
var vehicalWeight = RxnString();
var registerNumber = RxnString();








  //// local logic
  var currentStep = 0.obs;
  var vihecalConfirmation = false.obs;
  var confirmation = false.obs;

  void nextStep() {
    if (currentStep < 5) {
      currentStep++;
    } else {
      Get.to(MainPage());
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
    }
  }
}
