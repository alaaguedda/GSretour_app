import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class GoogleMapView extends StatefulWidget {
  @override
  _GoogleMapViewState createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<GoogleMapView> {
  GoogleMapController? _mapController;
  LatLng? _selectedLocation;
  String? _selectedAddress; // To store the readable address
  bool _isLoading = false; // To handle loading state

  // Function to fetch address using Nominatim API
  Future<void> _fetchAddress(LatLng location) async {
    setState(() {
      _isLoading = true; // Start loading when fetching the address
    });

    final String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&accept-language=ar'; // Added accept-language parameter for Arabic

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        // Extract useful parts from the address
        String? baladia = data['address']['suburb'] ??
            data['address']['neighbourhood']; // Get baladia or neighborhood
        String? city = data['address']['city'] ??
            data['address']['town'] ??
            data['address']['village']; // Get city, town, or village
        String? country = data['address']['country']; // Get country

        // Combine to create a concise address
        setState(() {
          _selectedAddress =
              _formatAddress(baladia, city, country); // Format the address
          _isLoading = false; // Stop loading when address is fetched
        });
      } else {
        setState(() {
          _selectedAddress = 'Address not found';
          _isLoading = false; // Stop loading on error
        });
      }
    } catch (e) {
      setState(() {
        _selectedAddress = 'Failed to fetch address';
        _isLoading = false; // Stop loading on failure
      });
    }
  }

  // Format the address to display only relevant information
  String _formatAddress(String? baladia, String? city, String? country) {
    List<String> parts = [];
    if (baladia != null) parts.add(baladia);
    if (city != null) parts.add(city);
    if (country != null) parts.add(country);
    return parts.join(', '); // Join the parts with a comma
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Location"),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: () {
              // Return the selected location and formatted address
              if (_selectedLocation != null && _selectedAddress != null) {
                Navigator.pop(context, {
                  'location': _selectedLocation,
                  'address': _selectedAddress,
                });
              } else {
                // Handle case when no location is selected
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please select a location')),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(37.7749, -122.4194), // Default coordinates
                zoom: 10,
              ),
              onMapCreated: (controller) {
                _mapController = controller;
              },
              onTap: (location) {
                setState(() {
                  _selectedLocation = location; // Update selected location
                  _selectedAddress = null; // Clear previous address
                });
                _fetchAddress(location); // Fetch the address
              },
              markers: _selectedLocation != null
                  ? {
                      Marker(
                        markerId: MarkerId('selected-location'),
                        position: _selectedLocation!,
                      ),
                    }
                  : {},
            ),
          ),
          if (_isLoading)
            CircularProgressIndicator() // Show loading indicator while fetching address
          else if (_selectedAddress != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Address: $_selectedAddress',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Tap on the map to select a location.',
                style: TextStyle(fontSize: 16),
              ),
            ),
        ],
      ),
    );
  }
}
