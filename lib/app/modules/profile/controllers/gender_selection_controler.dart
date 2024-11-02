import 'package:get/get.dart';

class GenderController extends GetxController {
  var selectedGender = ''.obs;

  // Function to set gender
  void selectGender(String gender) {
    selectedGender.value = gender;
  }
}
