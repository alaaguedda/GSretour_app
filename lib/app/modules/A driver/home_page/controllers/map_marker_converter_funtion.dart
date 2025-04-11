import 'package:flutter/material.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/start_marker_widget.dart';
import 'package:screenshot/screenshot.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'; // Assuming you're using Google Maps
import 'dart:ui' as ui;

class MarkerGenerator {
  final ScreenshotController screenshotController = ScreenshotController();
  
  Future<BitmapDescriptor> widgetToIcon(Widget widget) async {
    // Capture the widget as a Uint8List
    final bytes = await screenshotController.captureFromWidget(
      widget,
      delay: const Duration(milliseconds: 100),
      pixelRatio: 3.0, // Higher for better quality
    );
    
    // Convert the bytes to a BitmapDescriptor
    return BitmapDescriptor.fromBytes(bytes);
  }
}

// Usage example
