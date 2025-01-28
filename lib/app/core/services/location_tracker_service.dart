import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/services/firebase_real_time.dart';

class LocationTracker extends GetxController {
  final FirebaseRealTimeService _firebaseService = FirebaseRealTimeService();
  final String driverId = "alaa";
  Timer? _timer;
  
  // Reactive variables
  final RxBool isFetchingLocation = false.obs;
  final RxBool isThereLocation = false.obs;
  final Rxn<Position> position = Rxn<Position>();
  
  // @override
  // void onInit() {
  //   super.onInit();
  //   // Start tracking immediately when controller is initialized
  //   startTracking();
  // }

  // @override
  // void onClose() {
  //   stopTracking();
  //   super.onClose();
  // }

  // Future<void> startTracking() async {
  //   // Start listening to location updates
  //   _firebaseService.listenToLocation(driverId);
    
  //   // Initial location fetch
  //   await updateLocation();
    
  //   // Set up periodic updates
  //   _timer = Timer.periodic(const Duration(seconds: 10), (Timer timer) async {
  //     await updateLocation();
  //   });
  // }

  // Future<void> updateLocation() async {
  //   if (isFetchingLocation.value) {
  //     print("Skipping location fetch: Previous fetch still in progress");
  //     return;
  //   }

  //   isFetchingLocation.value = true;
  //   try {
  //     Position currentPosition = await _firebaseService.getCurrentLocation();
      
  //     // Update the position in the main isolate
  //     position.value = currentPosition;
  //     isThereLocation.value = true;

  //     // Send to Firebase
  //     await _firebaseService.sendLocation(
  //       driverId,
  //       currentPosition.latitude,
  //       currentPosition.longitude,
  //     );

  //     print("Current Position - Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}");
  //   } catch (e) {
  //     print("Error in location tracker: $e");
  //   } finally {
  //     isFetchingLocation.value = false;
  //   }
  // }

  // void stopTracking() {
  //   _timer?.cancel();
  //   _timer = null;
  // }
}