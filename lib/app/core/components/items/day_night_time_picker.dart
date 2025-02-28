import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class CustomTimePicker extends StatefulWidget {
  final DateTime? initialTime; // Now accepts DateTime
  final ValueChanged<DateTime> onTimeSelected;
  final String initialText;

  const CustomTimePicker({
    Key? key,
    this.initialTime,
    required this.onTimeSelected,
    this.initialText = 'Select Time',
  }) : super(key: key);

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  DateTime? _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialTime;
  }

  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime != null
          ? TimeOfDay(hour: _selectedTime!.hour, minute: _selectedTime!.minute)
          : TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      final selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        pickedTime.hour,
        pickedTime.minute,
        0, // Seconds set to 00
      );

      setState(() {
        _selectedTime = selectedDateTime;
      });

      widget.onTimeSelected(selectedDateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickTime(context),
      child: Container(
        width: 180.w,
        height: 50.h,
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
        decoration: BoxDecoration(
          border: Border.all(color: MainColors.primaryColor),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.access_time, color: MainColors.primaryColor),
            SizedBox(width: 5.w),
            Text(
              _selectedTime != null
                  ? DateFormat.jm().format(_selectedTime!)
                  : widget.initialText,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontFamily: FontsFamilyAssetsConstants.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
