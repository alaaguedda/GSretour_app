import 'package:get/get.dart';

class SigninAsDriverController extends GetxController {
  var currentStep = 0.obs;
  var selectedOption = 0.obs; // To store the selected radio button value
  var confirmation = false.obs; // To store confirmation state

  void nextStep() {
    if (currentStep < 2) { 
      currentStep++;
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
    }
  }
}
