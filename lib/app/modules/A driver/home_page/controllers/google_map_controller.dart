import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class GoogleMapViewController extends GetxController {
  GoogleMapController? mapController;
  RxInt locationType = 0.obs; //0  for the start location and 1 for the end
  RxDouble distance = 0.0.obs;
  Rx<LatLng?> selectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> startSelectedLocation = Rx<LatLng?>(null);
  Rx<LatLng?> endSelectedLocation = Rx<LatLng?>(null);
  RxString selectedAddress = ''.obs;
  RxBool isLoadingStartAdress = false.obs;
  RxBool isLoadingEndAdress = false.obs;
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

  RxString startLocationText = ''.obs;
  RxString endLocationText = ''.obs;

  // Update these variables instead of directly updating the TextEditingController
  void updateLocationText() {
    if (locationType.value == 0) {
      if (isFetchingLocation.value || isLoadingStartAdress.value) {
        startLocationText.value = 'جاري البحث...';
      } else {
        startLocationText.value = startLocationController.text;
      }
    } else {
      if (isFetchingLocation.value || isLoadingEndAdress.value) {
        endLocationText.value = 'جاري البحث...';
      } else {
        endLocationText.value = endLocationController.text;
      }
    }
  }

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

  var price = RxnDouble();
  void updatePrice(double distanceKm) {
    price.value = calculateTripPrice(distanceKm);
  }

  double calculateTripPrice(double distanceKm) {
    if (distanceKm <= 0) return 0.0;

    const double baseRate = 200; // Initial price per km
    const double minRate = 20; // Minimum price per km for long distances
    const double lambda = 0.01; // Controls how fast the price decreases

    // Exponential decay formula
    double pricePerKm = baseRate * exp(-lambda * distanceKm);

    // Ensure price per km does not go below minRate
    if (pricePerKm < minRate) {
      pricePerKm = minRate;
    }

    // Calculate total trip price
    double totalPrice = distanceKm * pricePerKm;

    // Ensure a minimum total fare (e.g., 500 DZD)
    return totalPrice < 200 ? 200 : totalPrice;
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
      locationType.value == 0
          ? startSelectedLocation.value = initialPosition
          : {};
      selectedLocation.value = initialPosition;
      mapController?.animateCamera(CameraUpdate.newLatLng(initialPosition!));
      await fetchAddress(initialPosition!);
      fetchRoutePoints(
          startSelectedLocation.value!, endSelectedLocation.value!);
    } catch (e) {
      print('Failed to fetch position: $e');
      isFetchingLocation.value = false;
    }
    updateLocationText();
  }

  var startCodePostal = RxnString();
  var endCodePostal = RxnString();
  Future<void> fetchAddress(LatLng location) async {
    polylines.clear();
    if (locationType.value == 0) {
      isLoadingStartAdress.value = true;
      startCodePostal.value = null;
    } else {
      isLoadingEndAdress.value = true;
      endCodePostal.value = null;
    }

    final String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&accept-language=${Get.locale?.languageCode}';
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

        // Stop if the location is not in Algeria
        if (country == null ||
            (Get.locale?.languageCode == 'ar'
                ? country.toLowerCase() != "الجزائر"
                : (Get.locale?.languageCode == 'fr'
                    ? country.toLowerCase() != "algérie"
                    : country.toLowerCase() != "algeria"))) {
          SnackBarCustom(
            title: "Invalid Location",
            message: "Location must be in Algeria",
          ).show();
          if (locationType.value == 0) {
            isLoadingStartAdress.value = false;
          } else {
            isLoadingEndAdress.value = false;
          }
          return; // Exit the function
        }

        // If postalCode is null, try to fetch the nearest one
        if (postalCode == null) {
          postalCode = await fetchNearestPostalCode(location);
        }

        // If postalCode is still null after fetching the nearest one, show a snackbar and return
        if (postalCode == null) {
          SnackBarCustom(
            title: StringAssetsConstants.locationError,
            message: StringAssetsConstants.pleaseSelectLocationNearCeties,
          ).show();
          if (locationType.value == 0) {
            isLoadingStartAdress.value = false;
          } else {
            isLoadingEndAdress.value = false;
          }
          return; // Exit the function without updating variables
        }

        // Format the address
        selectedAddress.value = _formatAddress(baladia, city, country);
        locationController.text = selectedAddress.value;

        // Update variables based on location type
        if (locationType.value == 0) {
          startWilaya.value = city;
          startLocationController.text = selectedAddress.value;
          startCodePostal.value = postalCode;
          if (postalCode.length >= 2) {
            startWilayaCode.value =
                int.tryParse(postalCode.substring(0, 2)) ?? 0;
            // SnackBarCustom(
            //   gradient: LinearGradient(
            //     colors: Get.locale?.languageCode == 'ar'
            //         ? [MainColors.shadeColor, MainColors.primaryColor]
            //         : [MainColors.primaryColor, MainColors.shadeColor],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ),
            //   title: 'Wilaya Number',
            //   message: '${startWilayaCode}',
            // ).show();
          }
        } else {
          endWilaya.value = city;
          endLocationController.text = selectedAddress.value;
          endCodePostal.value = postalCode;
          if (postalCode.length >= 2) {
            endWilayaCode.value = int.tryParse(postalCode.substring(0, 2)) ?? 0;
            // SnackBarCustom(
            //   gradient: LinearGradient(
            //     colors: Get.locale?.languageCode == 'ar'
            //         ? [MainColors.shadeColor, MainColors.primaryColor]
            //         : [MainColors.primaryColor, MainColors.shadeColor],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ),
            //   title: 'Wilaya Number',
            //   message: '$endWilayaCode',
            // ).show();
          }
        }

        if (locationType.value == 0) {
          isLoadingStartAdress.value = false;
        } else {
          isLoadingEndAdress.value = false;
        }
        drawPolylines();
      } else {
        selectedAddress.value = 'Address not found';
        if (locationType.value == 0) {
          isLoadingStartAdress.value = false;
        } else {
          isLoadingEndAdress.value = false;
        }
      }
    } catch (e) {
      selectedAddress.value = 'Failed to fetch address';
      if (locationType.value == 0) {
        isLoadingStartAdress.value = false;
      } else {
        isLoadingEndAdress.value = false;
      }
    }
    updateLocationText();
  }

  Future<String?> fetchNearestPostalCode(LatLng location) async {
    // Define a radius in meters (50 km)
    double radiusInMeters = 50000;

    // Convert radius from meters to degrees
    double radiusInDegrees = radiusInMeters / 111000; // Approximate conversion

    // Define four directional shifts
    List<LatLng> directions = [
      LatLng(location.latitude,
          location.longitude - radiusInDegrees), // Left (West)
      LatLng(location.latitude,
          location.longitude + radiusInDegrees), // Right (East)
      LatLng(location.latitude + radiusInDegrees,
          location.longitude), // Top (North)
      LatLng(location.latitude - radiusInDegrees,
          location.longitude), // Bottom (South)
    ];

    for (LatLng newLocation in directions) {
      final String url =
          'https://nominatim.openstreetmap.org/reverse?format=json&lat=${newLocation.latitude}&lon=${newLocation.longitude}&accept-language=ar';

      try {
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          String? postalCode = data['address']['postcode'];
          if (postalCode != null) {
            return postalCode; // Return the first valid postal code found
          }
        }
      } catch (e) {
        print(
            'Error fetching postal code at ${newLocation.latitude}, ${newLocation.longitude}: $e');
      }
    }

    return null; // Return null if no postal code is found after all attempts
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
    // Clear previous polylines immediately
    polylines.clear();

    // Show a temporary animated loading polyline
    polylines.add(
      Polyline(
        polylineId: PolylineId('loading'),
        points: [start, end], // A simple line between start and end
        color: Colors.grey.withOpacity(0.5),
        width: 4,
        patterns: [PatternItem.dash(10), PatternItem.gap(10)],
        geodesic: true,
        visible: true,
      ),
    );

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
            distance.value =
                double.parse((routes[0]['distance'] / 1000).toStringAsFixed(1));
            price.value = calculateTripPrice(distance.value);
            final String encodedPolyline = routes[0]['geometry'];
            final List<LatLng> routePoints = decodePolyline(encodedPolyline);

            // Clear the temporary loading polyline
            polylines.clear();

            // Animate polyline drawing dynamically
            animatePolylineDrawing(routePoints);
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
}
