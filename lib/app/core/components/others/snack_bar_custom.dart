import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class SnackBarCustom extends StatelessWidget {
  final String title;
  final String message;
  final Gradient? gradient; // Optional gradient parameter

  SnackBarCustom({
    required this.title,
    required this.message,
    this.gradient, // Allow overriding the gradient
  });

  void _showCustomTopSnackbar() {
    Get.rawSnackbar(
      duration: Duration(milliseconds: 1300),
      title: title,
      message: message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Color.fromARGB(190, 232, 95, 95),
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      borderRadius: 10,
      isDismissible: true,
      snackStyle: SnackStyle.FLOATING,
      overlayBlur: 2,
      titleText: Row(
        children: [
          Icon(Icons.error, color: Colors.white),
          SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.extraBold,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
      messageText: Text(
        message,
        style: TextStyle(
          fontFamily: FontsFamilyAssetsConstants.bold,
          color: Colors.white,
          fontSize: 14,
        ),
      ),
      backgroundGradient: gradient ??
          LinearGradient(
            colors: Get.locale?.languageCode == 'ar'
                ? [
                    Color.fromARGB(255, 244, 102, 92),
                    Color.fromARGB(255, 255, 27, 27),
                  ]
                : [
                    Color.fromARGB(255, 255, 27, 27),
                    Color.fromARGB(255, 244, 102, 92),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(); // This widget does not display itself, just provides the function
  }

  void show() {
    _showCustomTopSnackbar();
  }
}
