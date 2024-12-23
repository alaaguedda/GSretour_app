import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class DatePickerWidget extends StatefulWidget {
  final String initialDateText;
  final Function(DateTime?)? onDatePicked;
  final double? height;
  final double? width;
  final Color? borderColor;
  final Color? iconColor;

  const DatePickerWidget({
    Key? key,
    this.initialDateText = 'Select a date',
    this.onDatePicked,
    this.height,
    this.width,
    this.borderColor,
    this.iconColor,
  }) : super(key: key);

  @override
  _DatePickerWidgetState createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  DateTime? _selectedDate;

  void _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });

      if (widget.onDatePicked != null) {
        widget.onDatePicked!(pickedDate);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        height: widget.height ?? 50.h,
        width: widget.width ?? 180.w,
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 12.h),
        decoration: BoxDecoration(
          border: Border.all(
            color: widget.borderColor ?? Colors.orange,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today,
                    color: widget.iconColor ?? Colors.orange),
                SizedBox(width: 10.w),
                Text(
                  _selectedDate != null
                      ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
                      : widget.initialDateText,
                  style: TextStyle(fontSize: 18.sp, color: Colors.black,fontFamily: FontsFamilyAssetsConstants.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
