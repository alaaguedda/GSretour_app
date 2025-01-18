import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';

class GoogleMapViewController extends GetxController {
  GoogleMapController? mapController;
  RxInt locationType = 0.obs; //0  for the start location and 1 for the end
  Rx<LatLng?> selectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> startSelectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> endSelectedLocation = Rx<LatLng?>(null);
  RxString selectedAddress = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isFetchingLocation = true.obs;
  TextEditingController locationController = TextEditingController();
  TextEditingController startLocationController = TextEditingController();
  TextEditingController endLocationController = TextEditingController();
  LatLng? initialPosition;
   var isPopupVisible = true.obs;

   BitmapDescriptor? customIcon;

  // Function to close the popup
  void closePopup() {
    isPopupVisible.value = false;
  }
  Future<void> loadCustomMarker() async {
  customIcon = await BitmapDescriptor.fromAssetImage(
    ImageConfiguration(),
    IconsConstatns.usaCircle,
  );
  update(); // This is GetX's equivalent of setState()
}

  @override
void onInit() {
  super.onInit();
  loadCustomMarker();
  determinePosition();
}
  

  Future<void> determinePosition() async {
    isFetchingLocation.value = true;
    try {
      Position position = await Geolocator.getCurrentPosition();
      initialPosition = LatLng(position.latitude, position.longitude);
      isFetchingLocation.value = false;
      locationType == 0 ? startSelectedLocation.value = initialPosition : {};
      selectedLocation.value = initialPosition;
      mapController?.animateCamera(CameraUpdate.newLatLng(initialPosition!));
      await fetchAddress(initialPosition!);
    } catch (e) {
      print('Failed to fetch position: $e');
      isFetchingLocation.value = false;
    }
  }

  Future<void> fetchAddress(LatLng location) async {
    isLoading.value = true;
    final String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&accept-language=ar';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        String? baladia =
            data['address']['suburb'] ?? data['address']['neighbourhood'];
        String? city = data['address']['city'] ??
            data['address']['town'] ??
            data['address']['village'];
        String? country = data['address']['country'];

        selectedAddress.value = _formatAddress(baladia, city, country);
        locationController.text = selectedAddress.value;
        locationType == 0
            ? startLocationController.text = selectedAddress.value
            : endLocationController.text = selectedAddress.value;
        isLoading.value = false;
      } else {
        selectedAddress.value = 'Address not found';
        isLoading.value = false;
      }
    } catch (e) {
      selectedAddress.value = 'Failed to fetch address';
      isLoading.value = false;
    }
  }

  String _formatAddress(String? baladia, String? city, String? country) {
    List<String> parts = [];
    if (baladia != null) parts.add(baladia);
    if (city != null) parts.add(city);
    if (country != null) parts.add(country);
    return parts.join(', ');
  }

  Future<void> searchLocation(String query) async {
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        LatLng newPosition =
            LatLng(locations.first.latitude, locations.first.longitude);
        mapController?.animateCamera(CameraUpdate.newLatLng(newPosition));
        locationType == 0
            ? startSelectedLocation.value = newPosition
            : endSelectedLocation.value = newPosition;
        selectedLocation.value = newPosition;
        await fetchAddress(newPosition);
      }
    } catch (e) {
      Get.snackbar('Error', 'Location not found!');
    }
  }
}
