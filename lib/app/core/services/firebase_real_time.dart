import 'package:firebase_database/firebase_database.dart';
import 'package:geolocator/geolocator.dart';

class FirebaseRealTimeService {
  // Send location to Firebase
  Future<void> sendLocation(String driverId, double latitude, double longitude) async {
    try {
      DatabaseReference ref = FirebaseDatabase.instance.ref("drivers/$driverId/location");
      await ref.set({
        "latitude": latitude,
        "longitude": longitude,
        "timestamp": DateTime.now().toString(),
      });
      print("Location sent to Firebase: Latitude: $latitude, Longitude: $longitude");
    } catch (e) {
      print("Error sending location to Firebase: $e");
    }
  }

  // Listen for real-time location updates from Firebase
  void listenToLocation(String driverId) {
    DatabaseReference ref = FirebaseDatabase.instance.ref("drivers/$driverId/location");
    ref.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      print("Updated Coordinates - Latitude: ${data['latitude']}, Longitude: ${data['longitude']}");
    });
  }

  // Fetch the current location and return the Position object
  Future<Position> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print("Fetched Coordinates - Latitude: ${position.latitude}, Longitude: ${position.longitude}");
      return position; // Return the Position object
    } catch (e) {
      print("Error fetching current location: $e");
      throw e; // Rethrow the error if needed
    }
  }
}