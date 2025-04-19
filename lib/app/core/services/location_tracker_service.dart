import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/firebase_real_time.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';

class LocationTracker extends GetxController {
  final FirebaseRealTimeService _firebaseService = FirebaseRealTimeService();
  Timer? _timer;

  // Reactive variables
  final RxBool isFetchingLocation = false.obs;
  final RxBool isThereLocation = false.obs;
  final Rxn<Position> position = Rxn<Position>();

  var driverId = RxnInt();
  var driverIdToFollow = RxnInt();
  var userRole = "".obs; // "driver" or "renter"

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    stopTracking();
    stopFetchingDriverLocation();
    super.onClose();
  }

  void dispose() {
    stopTracking();
    stopFetchingDriverLocation();
    super.dispose(); // Don't forget to call the superclass dispose
  }

  Future<void> initializeUserRoleAndDriverId() async {
    // Fetch the user role and driver ID (if available)
    userRole.value = await LocalStorageService.loadData(
        key: StorageKeysConstants.userRole,
        type: DataTypes.string); // "driver" or "renter"
    driverId.value = await LocalStorageService.loadData(
        key: StorageKeysConstants.userId, type: DataTypes.int);

    if (userRole.value == 'driver' && driverId.value != null) {
      // If the user is a driver, start sending location to Firebase
      startTracking();
    } else if (userRole.value == 'renter') {
      // If the user is a renter, we can allow them to input driver ID and fetch location
      print(
          "Renter role detected. Please input the driver ID to fetch location.");
    } else {
      print("Error: User role or driver ID is missing.");
    }
  }

  // Start tracking the location if the user is a driver
  void startTracking() {
    if (driverId.value == null || userRole.value != 'driver') return;

    // Start listening to location updates for the driver
    _firebaseService.listenToLocation(driverId.value!);

    // Initial location fetch
    updateLocation();

    // Set up periodic updates
    _timer = Timer.periodic(const Duration(seconds: 20), (Timer timer) {
      updateLocation();
    });
  }

  // Function to update the driver's location and store it in Firebase
  Future<void> updateLocation() async {
    if (isFetchingLocation.value ||
        driverId.value == null ||
        userRole.value != 'driver') {
      print(
          "Skipping location fetch: Either fetching is in progress, driverId is null, or user is not a driver");
      return;
    }

    isFetchingLocation.value = true;
    try {
      Position currentPosition = await _firebaseService.getCurrentLocation();

      // Update the position
      position.value = currentPosition;
      isThereLocation.value = true;

      // Send the driver's location to Firebase
      await _firebaseService.sendLocation(
          driverId.value!, currentPosition.latitude, currentPosition.longitude);

      print(
          "Driver's Current Position - Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}");
    } catch (e) {
      print("Error in location tracker: $e");
    } finally {
      isFetchingLocation.value = false;
    }
  }

  // Function to fetch the location of a specific driver (used by renters)
  Timer? _renterFetchTimer;

  Future<void> fetchDriverLocation(int inputDriverId) async {
    if (userRole.value != 'renter') {
      print("Error: Only renters can fetch driver locations.");
      return;
    }

    // Cancel any existing timer to avoid multiple instances
    _renterFetchTimer?.cancel();

    // Run once immediately
    await _fetchDriverLocationOnce(inputDriverId);

    // Start periodic fetch every 5 seconds
    _renterFetchTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _fetchDriverLocationOnce(inputDriverId);
    });
  }

  var isFetchingDriverLocation = false.obs;
// Extracted single fetch logic
  Future<void> _fetchDriverLocationOnce(int inputDriverId) async {
    isFetchingDriverLocation.value = true;
    try {
      Position driverPosition =
          await _firebaseService.fetchDriverLocation(inputDriverId);
      print(
          "Fetched Driver's Position - Latitude: ${driverPosition.latitude}, Longitude: ${driverPosition.longitude}");

      position.value = driverPosition;
      isThereLocation.value = true;
    } catch (e) {
      print("Error fetching driver location: $e");
    }
    isFetchingDriverLocation.value = false;
  }

  // Function to stop tracking the driver's location
  void stopTracking() {
    _timer?.cancel();
    _timer = null;
  }

  void stopFetchingDriverLocation() {
    _renterFetchTimer?.cancel();
    _renterFetchTimer = null;
  }
}
