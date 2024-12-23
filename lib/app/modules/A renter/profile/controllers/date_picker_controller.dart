import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class DatePickerController extends GetxController {
  // Holds the selected date
  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);

  // Holds the formatted date as a string
  RxString formattedDate = ''.obs;

  // Method to show the date picker and update selected date
  Future<void> selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            // Customize the primary color (e.g., header, selection)
            colorScheme: ColorScheme.light(
              primary: MainColors.primaryColor, // Header and selection color
              onPrimary: Colors.white,          // Text color on selected date
              surface: MainColors.whiteColor,   // Background color of calendar
              onSurface: Colors.black,          // Text color of unselected dates
            ),
            // Customize the dialog's background color
            dialogBackgroundColor: MainColors.whiteColor, // Dialog background
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      selectedDate.value = pickedDate;
      updateFormattedDate();
    }
  }

  // Method to update the formatted date string
  void updateFormattedDate() {
    if (selectedDate.value != null) {
      formattedDate.value =
          '${selectedDate.value!.year}-${selectedDate.value!.month}-${selectedDate.value!.day}';
    } else {
      formattedDate.value = '';
    }
  }

  // Get formatted date as a string
  String getFormattedDate() => formattedDate.value;
}
