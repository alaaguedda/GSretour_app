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

  int? driverId;

  @override
  void onInit() {
    super.onInit();
    _initializeDriverId();
  }

  @override
  void onClose() {
    stopTracking();
    super.onClose();
  }

  Future<void> _initializeDriverId() async {
    driverId = await LocalStorageService.loadData(
      key: StorageKeysConstants.userId, 
      type: DataTypes.int,
    );
    
    if (driverId != null) {
      startTracking();
    } else {
      print("Error: driverId is null");
    }
  }

  void startTracking() {
    if (driverId == null) return;

    // Start listening to location updates
    _firebaseService.listenToLocation(driverId!);

    // Initial location fetch
    updateLocation();

    // Set up periodic updates
    _timer = Timer.periodic(const Duration(seconds: 10), (Timer timer) {
      updateLocation();
    });
  }

  Future<void> updateLocation() async {
    if (isFetchingLocation.value || driverId == null) {
      print("Skipping location fetch: Previous fetch still in progress or driverId is null");
      return;
    }

    isFetchingLocation.value = true;
    try {
      Position currentPosition = await _firebaseService.getCurrentLocation();
      
      // Update the position
      position.value = currentPosition;
      isThereLocation.value = true;

      // Send to Firebase
      await _firebaseService.sendLocation(driverId!, currentPosition.latitude, currentPosition.longitude);

      print("Current Position - Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}");
    } catch (e) {
      print("Error in location tracker: $e");
    } finally {
      isFetchingLocation.value = false;
    }
  }

  void stopTracking() {
    _timer?.cancel();
    _timer = null;
  }
}
