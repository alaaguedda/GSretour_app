import 'package:get/get.dart';

class VehicleTypeController extends GetxController {
  // Index of the currently selected vehicle type
  var selectedIndex = (-1).obs;

  // Function to update the selected index
  void selectVehicleType(int index) {
    selectedIndex.value = index;
  }
}
