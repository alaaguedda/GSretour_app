import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:raynaa_app/app/core/components/others/shipment_end_marker.dart';
import 'package:raynaa_app/app/core/components/others/shipment_start_marker.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/map_marker_converter_funtion.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/end_marker_widget.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/start_marker_widget.dart';

class shipmentRoadController extends GetxController {
  late GoogleMapController mapController;

  final LatLng initialPosition = LatLng(33.3675, 6.8675); // El Oued for example

  final isLoading = false.obs;
  final Set<Marker> markers = <Marker>{}.obs;
  final Set<Polyline> polylines = <Polyline>{}.obs;

  final startMarkerIcon = Rxn<BitmapDescriptor>();
  final endMarkerIcon = Rxn<BitmapDescriptor>();

  @override
  void onInit() {
    super.onInit();
    createStartMarker();
    createEndMarker();
  }

  void setMapController(GoogleMapController controller) {
    mapController = controller;
  }

  void setMarkers(LatLng from, LatLng to) {
    markers.clear();

    final startIcon = startMarkerIcon.value;
    final endIcon = endMarkerIcon.value;

    markers.add(Marker(
      anchor: Offset(0.5, 0.5), // <--- HERE

      markerId: const MarkerId('from'),
      position: from,
      icon: startIcon ??
          BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
    ));

    markers.add(Marker(
      anchor: Offset(0.5, 0.5), // <--- HERE

      markerId: const MarkerId('to'),
      position: to,
      icon: endIcon ??
          BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
    ));

    drawPolyline(from, to);
  }

  Future<void> drawPolyline(LatLng from, LatLng to) async {
    isLoading.value = true;

    final url = Uri.parse(
        'https://router.project-osrm.org/route/v1/driving/${from.longitude},${from.latitude};${to.longitude},${to.latitude}?overview=full&geometries=geojson');

    try {
      final response = await http.get(url);
      final data = json.decode(response.body);
      final coords = data['routes'][0]['geometry']['coordinates'] as List;

      final List<LatLng> points =
          coords.map((c) => LatLng(c[1] as double, c[0] as double)).toList();

      polylines.clear();
      polylines.add(Polyline(
        polylineId: const PolylineId('route'),
        color: MainColors.primaryColor,
        width: 5,
        points: points,
      ));
    } catch (e) {
      print('Polyline error: $e');
    }

    isLoading.value = false;
  }

  void createStartMarker() async {
    final markerGenerator = MarkerGenerator();
    startMarkerIcon.value = await markerGenerator.widgetToIcon(
      const ShipmentStartMarker(),
    );
  }

  void createEndMarker() async {
    final markerGenerator = MarkerGenerator();
    endMarkerIcon.value = await markerGenerator.widgetToIcon(
      const ShipmentEndMarker(),
    );
  }
}
