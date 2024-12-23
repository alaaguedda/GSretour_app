import 'package:get/get.dart';

class ChooseAccountTypeController extends GetxController {
  var selectedType = 0.obs; // 0 for none, 1 for driver, 2 for renter

  void chooseAccountType(int type) {
    selectedType.value = type;
  }
}
