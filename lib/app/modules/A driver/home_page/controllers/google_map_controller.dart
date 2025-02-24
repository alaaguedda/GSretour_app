import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class GoogleMapViewController extends GetxController {
  GoogleMapController? mapController;
  RxInt locationType = 0.obs; //0  for the start location and 1 for the end
  RxDouble distance = 0.0.obs;
  Rx<LatLng?> selectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> startSelectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> endSelectedLocation = Rx<LatLng?>(null);
  RxString selectedAddress = ''.obs;
  RxBool isLoading = false.obs;
  RxBool isFetchingLocation = true.obs;
  RxBool onFetchingDistance = false.obs;
  TextEditingController locationController = TextEditingController();
  TextEditingController startLocationController = TextEditingController();
  TextEditingController endLocationController = TextEditingController();
  LatLng? initialPosition;
  var isPopupVisible = true.obs;

  var startWilaya = RxnString();
  var endWilaya = RxnString();
  var startWilayaCode = RxnInt();
  var endWilayaCode = RxnInt();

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
      fetchRoutePoints(
          startSelectedLocation.value!, endSelectedLocation.value!);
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
        String? postalCode = data['address']['postcode'];

        // Get the first two digits if postal code exists and has at least 2 characters
        
        

        selectedAddress.value = _formatAddress(baladia, city, country);
        locationController.text = selectedAddress.value;
        if (locationType.value == 0) {
          startWilaya.value = city;
          startLocationController.text = selectedAddress.value;
          if (postalCode != null && postalCode.length >= 2) {
          startWilayaCode.value = int.tryParse(postalCode.substring(0, 2)) ?? 0;
        }
        } else {
          endWilaya.value = city;
          endLocationController.text = selectedAddress.value;
          if (postalCode != null && postalCode.length >= 2) {
          endWilayaCode.value = int.tryParse(postalCode.substring(0, 2)) ?? 0;
        }
        }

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

  RxSet<Marker> markers = <Marker>{}.obs;
  RxSet<Polyline> polylines = <Polyline>{}.obs;

  Future<void> fetchRoutePoints(LatLng start, LatLng end) async {
    // Set onFetchingDistance to true when fetching starts
    onFetchingDistance.value = true;

    try {
      if (startSelectedLocation.value != null &&
          endSelectedLocation.value != null) {
        final String url =
            'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full';

        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          final Map<String, dynamic> data = json.decode(response.body);
          final List<dynamic> routes = data['routes'];

          if (routes.isNotEmpty) {
            // Update the distance
            distance.value = double.parse((routes[0]['distance'] / 1000)
                .toStringAsFixed(1)); // Distance in kilometers

            // Decode the polyline
            final String encodedPolyline = routes[0]['geometry'];
            final List<LatLng> routePoints = decodePolyline(encodedPolyline);

            // Clear previous polylines
            polylines.clear();

            // Add new polyline
            polylines.add(
              Polyline(
                polylineId: PolylineId('route'),
                points: routePoints,
                color: MainColors.primaryColor,
                width: 4,
                patterns: [
                  PatternItem.dash(20),
                  PatternItem.gap(10),
                ],
                geodesic: true,
                zIndex: 1,
                visible: true,
              ),
            );

            // Print the fetched distance
            print("This is the distance: ${distance.value} km");
          }
        } else {
          throw Exception('Failed to load route');
        }
      }
      //  await Future.delayed(const Duration(milliseconds: 1000));
    } catch (e) {
      // Handle any exceptions
      print("Error fetching route points: $e");
    } finally {
      // Set onFetchingDistance to false when fetching is complete
      onFetchingDistance.value = false;
    }
  }

  List<LatLng> decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }

  void drawPolylines() {
    fetchRoutePoints(startSelectedLocation.value!, endSelectedLocation.value!);
  }
}
