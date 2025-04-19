import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/map_marker_converter_funtion.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/end_marker_widget.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/start_marker_widget.dart';

class GoogleMapViewController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    createStartMarker();
    createEndMarker();
    determinePosition();
  }
var isTextFieldFocused = false.obs;

  var placeSuggestions = <dynamic>[].obs;
  var isTyping = false.obs;
  var onFetchingSeggestions = false.obs;

  Future<void> fetchLocationSuggestions(String query) async {
       onFetchingSeggestions.value = true;

    if (query.isEmpty) {
      print('🔍 [Suggestions] Empty query received. Clearing suggestions.');
      placeSuggestions.clear();
      return;
    }

    final languageCode = Get.locale?.languageCode ?? 'en';
    print('🌍 [Locale] Using language code: $languageCode');
    print('🔎 [Suggestions] Fetching suggestions for: "$query"...');

    isTyping.value = true;
    final url = Uri.parse(
      'https://nominatim.openstreetmap.org/search?q=$query&format=json&addressdetails=1&limit=10&accept-language=$languageCode',
    );

    try {
      final response = await http.get(
        url,
        headers: {'User-Agent': 'GSretour (alaarodri10@gmail.com)'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        final suggestions = data.map((item) {
          final address = item['address'] ?? {};
          final street = address['road'] ??
              address['pedestrian'] ??
              address['residential'] ??
              address['footway'] ??
              address['path'];
          final city = address['city'] ??
              address['town'] ??
              address['village'] ??
              address['municipality'];
          final result = [
            if (street != null) street,
            if (city != null) city,
          ].join(', ');

          return result.isNotEmpty ? result : item['display_name'];
        }).toList();

        placeSuggestions.value = suggestions;

        print('✅ [Suggestions] ${suggestions.length} formatted results:');
        for (int i = 0; i < suggestions.length; i++) {
          print('   ${i + 1}. ${suggestions[i]}');
        }
      } else {
        print(
            '⚠️ [Suggestions] Failed with status code: ${response.statusCode}');
        placeSuggestions.clear();
      }
    } catch (e) {
      print('❌ [Suggestions] Error occurred: $e');
      placeSuggestions.clear();
    }
    onFetchingSeggestions.value = false;
  }
              bool isDragging = false; // Add this to your controller or manage locally

  void selectSuggestion(context, String suggestion) {
      FocusScope.of(context).unfocus(); // Close the keyboard

    if (locationType.value == 0) {
      startLocationController.text = suggestion;
      searchLocation(suggestion);
    } else {
      endLocationController.text = suggestion;
      searchLocation(suggestion);
    }
    placeSuggestions.clear();
    isTyping.value = false;
  }

  RxBool isMapMoving = false.obs;
  final startMarkerIcon = Rxn<BitmapDescriptor>();
  final endMarkerIcon = Rxn<BitmapDescriptor>();

  GoogleMapController? mapController;
  RxInt locationType = 0.obs; //0  for the start location and 1 for the end
  RxDouble distance = 0.0.obs;
  Rx<LatLng?> selectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> startSelectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> endSelectedLocation = Rx<LatLng?>(null);
  RxString selectedAddress = ''.obs;
  RxBool isLoadingStartAdress = false.obs;
  RxBool isLoadingEndAdress = false.obs;
  RxBool isFetchingLocation = false.obs;
  RxBool onFetchingRawCurrentPositon = false.obs;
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

  final Rx<LatLng> currentCameraPosition = Rx<LatLng>(LatLng(36.7372, 3.0866));

  // Function to close the popup
  void closePopup() {
    isPopupVisible.value = false;
  }

  var isRenter = RxnBool();
  Future<void> setAccountType() async {
    isRenter.value = await LocalStorageService.loadData(
            key: StorageKeysConstants.userRole, type: DataTypes.string) ==
        "renter";
  }

  void createStartMarker() async {
    final markerGenerator = MarkerGenerator();
    startMarkerIcon.value = await markerGenerator.widgetToIcon(
      const StartMarkerWidget(),
    );
  }

  void createEndMarker() async {
    final markerGenerator = MarkerGenerator();
    endMarkerIcon.value = await markerGenerator.widgetToIcon(
      const EndMarkerWidget(),
    );
  }

  var price = RxnDouble(); // RxnDouble to hold nullable price

  void updatePrice(double distanceKm) async {
    double? result = await calculateTripPrice(distanceKm);

    if (result == null) {
      print("Price fetching failed, cannot proceed.");
      // Prevent user from proceeding or show a message
      // You can show an alert dialog or a snackbar to notify the user.
    } else {
      price.value = result;
      print('Updated trip price: ${price.value}');
      // Proceed with further actions as the price is valid
    }
  }

// Replace this with your actual backend URL
  final String _backendUrl = 'https://dev.gsretour.net/api/v1/price/get';

  Future<double?> calculateTripPrice(double distanceKm) async {
    if (distanceKm <= 0) return 0.0; // Or you can return null if you prefer

    // Prepare the data to send
    final Map<String, dynamic> requestData = {
      'distance': distanceKm * 1000,
    };

    try {
      // Send the HTTP POST request with the distance
      final response = await http.post(
        Uri.parse(_backendUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(requestData),
      );

      // Check if the response is successful
      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        // Retrieve the price from the response (assuming it's in 'data' field)
        var price = data['data'];

        // Ensure the price is always treated as a double, regardless of type
        if (price is int) {
          price = price.toDouble(); // Convert to double if it's an integer
        }

        // Ensure the price isn't too low (e.g., minimum price is 100)
        return price < 100 ? 100.0 : price;
      } else {
        SnackBarCustom(
                title: StringAssetsConstants.serverError,
                message: StringAssetsConstants.couldNotcalculatePriceTryAgain)
            .show();
        return null; // Return null if the request failed
      }
    } catch (e) {
      print('Error: $e');
      return null; // Return null if there's an exception
    }
  }

////////////////////// DETEMINE POSITION /////////////////
  Future<void> determinePosition() async {
    isFetchingLocation.value = true;
    try {
      Position position = await Geolocator.getCurrentPosition();
      initialPosition = LatLng(position.latitude, position.longitude);
      isFetchingLocation.value = false;
      if (locationType.value == 0) {
        startSelectedLocation.value = initialPosition;
        fetchAddress(startSelectedLocation.value!);
      }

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

////////////////////// RAW  CURRENT POSITION /////////////////

  Future<LatLng?> RawGetCurrentPosition() async {
    onFetchingRawCurrentPositon.value = true;
    try {
      Position position = await Geolocator.getCurrentPosition();
      return LatLng(position.latitude, position.longitude);
    } catch (e) {
      print('Failed to fetch location: $e');
      return null;
    } finally {
      onFetchingRawCurrentPositon.value = false;
    }
  }

  var startCodePostal = RxnString();
  var endCodePostal = RxnString();

  Future<void> fetchAddress(LatLng location) async {
    print("Fetching address for: ${location.latitude}, ${location.longitude}");
    polylines.clear();

    if (locationType.value == 0) {
      isLoadingStartAdress.value = true;
      startCodePostal.value = null;
      print("Start address loading...");
    } else {
      isLoadingEndAdress.value = true;
      endCodePostal.value = null;
      print("End address loading...");
    }

    final String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&accept-language=${Get.locale?.languageCode}';
    print("Fetching from URL: $url");

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': 'GSretour (alaarodri10@gmail.com)'},
      );
      print("Response received with status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("Response data: $data");

        String? baladia =
            data['address']['suburb'] ?? data['address']['neighbourhood'];
        String? city = data['address']['city'] ??
            data['address']['town'] ??
            data['address']['village'];
        String? country = data['address']['country'];
        String? postalCode = data['address']['postcode'];

        print(
            "Parsed Address: Baladia: $baladia, City: $city, Country: $country, PostalCode: $postalCode");

        if (country == null ||
            (Get.locale?.languageCode == 'ar'
                ? country.toLowerCase() != "الجزائر"
                : (Get.locale?.languageCode == 'fr'
                    ? country.toLowerCase() != "algérie"
                    : country.toLowerCase() != "algeria"))) {
          print("Invalid location, not in Algeria.");
          SnackBarCustom(
            title: StringAssetsConstants.invalidLocation,
            message: StringAssetsConstants.locationMustBeInAlgeria,
          ).show();
          isLoadingStartAdress.value = false;
          isLoadingEndAdress.value = false;
          return;
        }

        if (postalCode == null) {
          print("Postal code not found, fetching nearest postal code...");
          postalCode = await fetchNearestPostalCode(location);
        }

        if (postalCode == null) {
          print("Failed to find nearest postal code.");
          SnackBarCustom(
            title: StringAssetsConstants.locationError,
            message: StringAssetsConstants.pleaseSelectLocationNearCeties,
          ).show();
          isLoadingStartAdress.value = false;
          isLoadingEndAdress.value = false;
          return;
        }

        selectedAddress.value = _formatAddress(baladia, city, country);
        locationController.text = selectedAddress.value;
        print("Formatted Address: ${selectedAddress.value}");

        if (locationType.value == 0) {
          startWilaya.value = city;
          startLocationController.text = selectedAddress.value;
          startCodePostal.value = postalCode;
          print(
              "Start Wilaya: $city, Start Postal Code: ${startCodePostal.value}");

          if (postalCode.length >= 2) {
            startWilayaCode.value =
                int.tryParse(postalCode.substring(0, 2)) ?? 0;
            print("Start Wilaya Code: ${startWilayaCode.value}");
          }
        } else {
          endWilaya.value = city;
          endLocationController.text = selectedAddress.value;
          endCodePostal.value = postalCode;
          print("End Wilaya: $city, End Postal Code: $postalCode");

          if (postalCode.length >= 2) {
            endWilayaCode.value = int.tryParse(postalCode.substring(0, 2)) ?? 0;
            print("End Wilaya Code: ${endWilayaCode.value}");
          }
        }

        isLoadingStartAdress.value = false;
        isLoadingEndAdress.value = false;
        print("Address fetching complete, drawing polylines...");
        drawPolylines();
      } else {
        print("Failed to fetch address, setting default message.");
        selectedAddress.value = 'Address not found';
        isLoadingStartAdress.value = false;
        isLoadingEndAdress.value = false;
      }
    } catch (e) {
      print("Error fetching address: $e");
      selectedAddress.value = 'Failed to fetch address';
      isLoadingStartAdress.value = false;
      isLoadingEndAdress.value = false;
    }
  }

  Future<String?> fetchNearestPostalCode(LatLng location) async {
    print("Attempting to fetch nearest postal code...");

    double radiusInMeters = 50000;
    double radiusInDegrees = radiusInMeters / 111000;

    List<LatLng> directions = [
      LatLng(location.latitude, location.longitude - radiusInDegrees),
      LatLng(location.latitude, location.longitude + radiusInDegrees),
      LatLng(location.latitude + radiusInDegrees, location.longitude),
      LatLng(location.latitude - radiusInDegrees, location.longitude),
    ];

    for (LatLng newLocation in directions) {
      final String url =
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=${newLocation.latitude}&lon=${newLocation.longitude}&accept-language=ar';
      print(
          "Trying alternative location: ${newLocation.latitude}, ${newLocation.longitude}");

      try {
        final response = await http.get(Uri.parse(url));
        print("Response status: ${response.statusCode}");

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          print("Response data: $data");

          String? postalCode = data['address']['postcode'];
          if (postalCode != null) {
            print("Found nearest postal code: $postalCode");
            return postalCode;
          }
        }
      } catch (e) {
        print(
            "Error fetching postal code at ${newLocation.latitude}, ${newLocation.longitude}: $e");
      }
    }

    print("No postal code found in nearby areas.");
    return null;
  }

  String _formatAddress(String? baladia, String? city, String? country) {
    List<String> parts = [];
    if (baladia != null) parts.add(baladia);
    if (city != null) parts.add(city);
    if (country != null) parts.add(country);
    String formattedAddress = parts.join(', ');
    print("Formatted Address: $formattedAddress");
    return formattedAddress;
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
    polylines.clear();
    onFetchingDistance.value = true;

    try {
      if (startSelectedLocation.value != null &&
          endSelectedLocation.value != null) {
        final String url =
            'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full';

        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final routes = data['routes'];

          if (routes.isNotEmpty) {
            distance.value =
                double.parse((routes[0]['distance'] / 1000).toStringAsFixed(1));

            final encodedPolyline = routes[0]['geometry'];
            final List<LatLng> routePoints = decodePolyline(encodedPolyline);
            price.value = await calculateTripPrice(distance.value);

            // 🔥 Fast draw - one step
            polylines.add(
              Polyline(
                polylineId: PolylineId('route'),
                points: routePoints,
                color: MainColors.primaryColor,
                width: 4,
                geodesic: true,
                zIndex: 1,
                visible: true,
              ),
            );
          }
        } else {
          throw Exception('Failed to load route');
        }
      }
    } catch (e) {
      print("Error fetching route points: $e");
    } finally {
      onFetchingDistance.value = false;
    }
  }

// Function to animate the polyline drawing
  void animatePolylineDrawing(List<LatLng> routePoints) async {
    List<LatLng> animatedPoints = [];
    polylines.add(
      Polyline(
        polylineId: PolylineId('route'),
        points: animatedPoints,
        color: MainColors.primaryColor,
        width: 4,
        patterns: [PatternItem.dash(20), PatternItem.gap(10)],
        geodesic: true,
        zIndex: 1,
        visible: true,
      ),
    );

    for (LatLng point in routePoints) {
      await Future.delayed(Duration(microseconds: 900));
      animatedPoints.add(point);
      polylines.clear();
      polylines.add(
        Polyline(
          polylineId: PolylineId('route'),
          points: animatedPoints,
          color: MainColors.primaryColor,
          width: 4,
          patterns: [PatternItem.dash(20), PatternItem.gap(10)],
          geodesic: true,
          zIndex: 1,
          visible: true,
        ),
      );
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

  void resetLocationData() {
    locationType.value = 0; // Reset to start location
    distance.value = 0.0;
    selectedLocation.value = null;
    startSelectedLocation.value = null;
    endSelectedLocation.value = null;
    selectedAddress.value = '';
    isLoadingStartAdress.value = false;
    isLoadingEndAdress.value = false;
    isFetchingLocation.value = false;
    onFetchingDistance.value = false;
    locationController.clear();
    startLocationController.clear();
    endLocationController.clear();
    initialPosition = null;
    isPopupVisible.value = true;
    startWilaya.value = null;
    endWilaya.value = null;
    startWilayaCode.value = null;
    endWilayaCode.value = null;
  }

  Future<bool> checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return false;
      }
    }
    return true;
  }
}
