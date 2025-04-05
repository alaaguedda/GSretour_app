import 'package:firebase_database/firebase_database.dart';
import 'package:geolocator/geolocator.dart';

class FirebaseRealTimeService {
  // Send location to Firebase
  Future<void> sendLocation(
      int driverId, double latitude, double longitude) async {
    try {
      DatabaseReference ref =
          FirebaseDatabase.instance.ref("drivers/$driverId/location");
      await ref.set({
        "latitude": latitude,
        "longitude": longitude,
        "timestamp": DateTime.now().toString(),
      });
      print(
          "Location sent to Firebase: Latitude: $latitude, Longitude: $longitude");
    } catch (e) {
      print("Error sending location to Firebase: $e");
    }
  }

  // Listen for real-time location updates from Firebase
  void listenToLocation(int driverId) {
    DatabaseReference ref =
        FirebaseDatabase.instance.ref("drivers/$driverId/location");
    ref.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>;
      print(
          "Updated Coordinates - Latitude: ${data['latitude']}, Longitude: ${data['longitude']}");
    });
  }

  // Fetch the current location and return the Position object
  Future<Position> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print(
          "Fetched Coordinates - Latitude: ${position.latitude}, Longitude: ${position.longitude}");
      return position; // Return the Position object
    } catch (e) {
      print("Error fetching current location: $e");
      throw e; // Rethrow the error if needed
    }
  }

  Future<Position> fetchDriverLocation(int driverId) async {
    try {
      DatabaseReference ref =
          FirebaseDatabase.instance.ref("drivers/$driverId/location");
      DatabaseEvent event = await ref.once();

      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data == null ||
          data['latitude'] == null ||
          data['longitude'] == null) {
        throw Exception("Driver location data not found.");
      }

      return Position(
        headingAccuracy: 0.0,
        altitudeAccuracy: 0.0,
        latitude: data['latitude'].toDouble(),
        longitude: data['longitude'].toDouble(),
        timestamp: DateTime.tryParse(data['timestamp'] ?? '') ?? DateTime.now(),
        accuracy: 0.0,
        altitude: 0.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
      );
    } catch (e) {
      print("Error fetching driver location from Firebase: $e");
      rethrow;
    }
  }
}
