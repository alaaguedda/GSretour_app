import 'package:get/get.dart';

class SigninAsDriverController extends GetxController {
  var currentStep = 0.obs;
 
  var confirmation = false.obs; 

  void nextStep() {
    if (currentStep < 4) { 
      currentStep++;
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
    }
  }
}
