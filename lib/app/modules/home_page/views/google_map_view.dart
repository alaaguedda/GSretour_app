import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class GoogleMapView extends StatefulWidget {
  @override
  _GoogleMapViewState createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<GoogleMapView> {
  GoogleMapController? _mapController;
  LatLng? _selectedLocation;
  String? _selectedAddress;
  bool _isLoading = false;
  LatLng? _initialPosition;
  bool _isFetchingLocation = true;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  // Fetch user's current location
  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _isFetchingLocation = false);
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _isFetchingLocation = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _isFetchingLocation = false);
      return;
    }

    Position position = await Geolocator.getCurrentPosition();
    _initialPosition = LatLng(position.latitude, position.longitude);

    // Center map on initial position and stop loading
    setState(() {
      _isFetchingLocation = false;
      _selectedLocation = _initialPosition;
    });

    _mapController?.animateCamera(CameraUpdate.newLatLng(_initialPosition!));
    _fetchAddress(_initialPosition!);
  }

  // Function to fetch address using Nominatim API
  Future<void> _fetchAddress(LatLng location) async {
    setState(() => _isLoading = true);

    final String url =
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${location.latitude}&lon=${location.longitude}&accept-language=ar';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        String? baladia =
            data['address']['suburb'] ?? data['address']['neighbourhood'];
        String? city = data['address']['city'] ??
            data['address']['town'] ??
            data['address']['village'];
        String? country = data['address']['country'];

        setState(() {
          _selectedAddress = _formatAddress(baladia, city, country);
          _isLoading = false;
        });
      } else {
        setState(() {
          _selectedAddress = 'Address not found';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _selectedAddress = 'Failed to fetch address';
        _isLoading = false;
      });
    }
  }

  String _formatAddress(String? baladia, String? city, String? country) {
    List<String> parts = [];
    if (baladia != null) parts.add(baladia);
    if (city != null) parts.add(city);
    if (country != null) parts.add(country);
    return parts.join(', ');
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
              if (_selectedLocation != null && _selectedAddress != null) {
                Navigator.pop(context, {
                  'location': _selectedLocation,
                  'address': _selectedAddress,
                });
              } else {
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
            child: Stack(
              alignment: Alignment.center,
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(36.7372, 3.0866),
                    zoom: 14,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                    if (_initialPosition != null) {
                      _mapController!.animateCamera(
                        CameraUpdate.newLatLng(_initialPosition!),
                      );
                    }
                  },
                  onTap: (location) {
                    setState(() {
                      _selectedLocation = location;
                      _selectedAddress = null;
                    });
                    _fetchAddress(location);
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
                if (_isFetchingLocation)
                  Center(
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 20, horizontal: 40),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(0, 4)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 10),
                          Text(
                            'Fetching your current location...',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Show loading while fetching location
              ],
            ),
          ),
          if (_isLoading)
            CircularProgressIndicator()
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
